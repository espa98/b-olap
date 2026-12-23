unit uBM143;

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
  TBM143 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Detail1Panel: TPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtBarcode: TEdit;
    edtGoodsName: TEdit;
    edtWriter: TEdit;
    edtTranslator: TEdit;
    Label23: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    edtPrice: TEdit;
    edtRegDate: TEdit;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label35: TLabel;
    edtRealPrice: TEdit;
    Label33: TLabel;
    edtPubDate: TEdit;
    edtPage: TEdit;
    Label11: TLabel;
    edtEdition: TEdit;
    Label7: TLabel;
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    Label2: TLabel;
    edtMainBizName: TEdit;
    edtPubName: TEdit;
    edtOncate1Name: TEdit;
    edtOncate2Name: TEdit;
    edtObjectCode: TEdit;
    edtSize: TEdit;
    edtCategory1: TEdit;
    edtCategory2: TEdit;
    edtPubCode: TEdit;
    edtMainBizCode: TEdit;
    lstbxPubName: TListBox;
    Shape1: TShape;
    edtOncate1Code: TEdit;
    edtOncate2Code: TEdit;
    lstbxOncate1Name: TListBox;
    lstbxOncate2Name: TListBox;
    Label3: TLabel;
    edtLocateName: TEdit;
    edtLocateCode: TEdit;
    lstbxLocateName: TListBox;
    Label9: TLabel;
    edtSoldOut_Flag: TEdit;
    cmbbxSoldOut_Flag: TComboBox;
    btnPubManage: TLMDButton;
    rbKind3: TRadioButton;
    rbKind4: TRadioButton;
    rbKind5: TRadioButton;
    chkbxOnlyPubName: TCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtBarcodeExit(Sender: TObject);
    procedure rbKind1KeyPress(Sender: TObject; var Key: Char);
    procedure lstbxPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtPubNameExit(Sender: TObject);
    procedure edtPubNameChange(Sender: TObject);
    procedure lstbxOncate1NameKeyPress(Sender: TObject; var Key: Char);
    procedure edtOncate1NameExit(Sender: TObject);
    procedure edtOncate1NameChange(Sender: TObject);
    procedure lstbxOncate2NameKeyPress(Sender: TObject; var Key: Char);
    procedure edtOncate2NameChange(Sender: TObject);
    procedure edtOncate2NameExit(Sender: TObject);
    procedure edtPriceExit(Sender: TObject);
    procedure edtRealPriceExit(Sender: TObject);
    procedure edtPubDateEnter(Sender: TObject);
    procedure edtPubDateExit(Sender: TObject);
    procedure lstbxLocateNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtLocateNameChange(Sender: TObject);
    procedure edtLocateNameExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtOncate1NameEnter(Sender: TObject);
    procedure edtOncate2NameEnter(Sender: TObject);
    procedure edtPubNameEnter(Sender: TObject);
    procedure lstbxPubNameDblClick(Sender: TObject);
    procedure edtLocateNameEnter(Sender: TObject);
    procedure lstbxLocateNameDblClick(Sender: TObject);
    procedure cmbbxSoldOut_FlagChange(Sender: TObject);
    procedure lstbxOncate1NameDblClick(Sender: TObject);
    procedure lstbxOncate2NameDblClick(Sender: TObject);
    procedure cmbbxSoldOut_FlagKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure btnPubManageClick(Sender: TObject);
    procedure edtBarcodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtBarcodeEnter(Sender: TObject);
    procedure edtGoodsNameEnter(Sender: TObject);
    procedure edtWriterEnter(Sender: TObject);
    procedure edtTranslatorEnter(Sender: TObject);
    procedure edtPriceEnter(Sender: TObject);
    procedure edtRealPriceEnter(Sender: TObject);
    procedure edtEditionEnter(Sender: TObject);
    procedure cmbbxSoldOut_FlagEnter(Sender: TObject);
  private
    { Private declarations }
    MBarcode : string;
    OnKind : string;
    xPubSearchFlag, xLocateSearchFlag, xOnCate1SearchFlag : string;
    procedure DataCopyCall(GoodsCode: string);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    InputKind, CopyGoodsCode : string;
  end;

var
  BM143: TBM143;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM143_1, uPubFind1, uLocateFind1,
  uOncateFind1, uBM131;

procedure TBM143.btnCancelClick(Sender: TObject);
begin
  if (MainForm.UserBranchCode <> '200') then begin
    rbKind1.Checked := True;
    rbKind2.Checked := False;
    rbKind3.Checked := False;
    rbKind4.Checked := False;
    rbKind5.Checked := False;
  end else begin
    rbKind1.Checked := False;
    rbKind2.Checked := False;
    rbKind3.Checked := False;
    rbKind4.Checked := True;
    rbKind5.Checked := False;
  end;

  edtBarcode.Clear;
  edtPubName.Clear;
  edtPubCode.Clear;
  edtMainBizName.Clear;
  edtMainBizCode.Clear;
  edtGoodsName.Clear;
  edtCategory1.Clear;
  edtCategory2.Clear;
  edtObjectCode.Clear;
  edtOncate1Name.Clear;
  edtOncate1Code.Clear;
  edtOncate2Name.Clear;
  edtOncate2Code.Clear;
  edtWriter.Clear;
  edtTranslator.Clear;
  edtPrice.Clear;
  edtRealPrice.Clear;
  edtPubDate.Clear;
  edtRegDate.Clear;
  edtLocateName.Clear;
  edtLocateCode.Clear;
  edtSize.Clear;
  edtEdition.Clear;
  edtPage.Clear;
  cmbbxSoldOut_Flag.ItemIndex := 0;
  edtSoldOut_Flag.Text := IntToStr(cmbbxSoldOut_Flag.ItemIndex);

  edtBarcode.SetFocus;
end;

procedure TBM143.btnRegistClick(Sender: TObject);
var
  CodeFlag : Tcodeflag;
  xBarCodeCheck, xKindCheck, xSlipKind : string;
  NewGoodsCode, xPubCode, xSerial: string;
  xTaxKind : string;
  i : integer;
begin
  if Length(Trim(edtBarcode.Text)) = 0 then begin
    if (Application.Messagebox('바코드가 없는 상품입니까..?', '확인', MB_YESNO) = idNo) then begin
      Application.MessageBox('바코드를 입력해야 합니다.', '경고', mb_OK);
      edtBarcode.SetFocus;
      Exit;
    end;
  end;
  if Length(Trim(edtPubCode.Text)) = 0 then begin
    Application.MessageBox('출판사명을 입력되어야 합니다.', '경고', mb_OK);
    edtPubName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtGoodsName.Text)) = 0 then begin
    Application.MessageBox('도서명은 반드시 입력되어야 합니다.', '경고', mb_OK);
    edtGoodsName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtOncate1Name.Text)) = 0 then begin
    Application.MessageBox('내용분류을 입력하셔야 합니다.', '경고', mb_OK);
    edtOncate1Name.SetFocus;
    Exit;
  end;
  if Length(Trim(edtOncate2Name.Text)) = 0 then begin
    Application.MessageBox('내용분류을 입력하셔야 합니다.', '경고', mb_OK);
    edtOncate2Name.SetFocus;
    Exit;
  end;
  if Length(Trim(edtOncate1Code.Text)) = 1 then begin
    edtOncate1Code.Text := Format('%2.2d',[StrToInt(edtOncate1Code.Text)]);
  end;
  if Length(Trim(edtOncate2Code.Text)) = 1 then begin
    edtOncate2Code.Text := Format('%2.2d',[StrToInt(edtOncate2Code.Text)]);
  end;
  if Length(Trim(edtPrice.Text)) = 0 then begin
    Application.MessageBox('정가를 입력하셔야 합니다.', '경고', mb_OK);
    edtPrice.SetFocus;
    Exit;
  end;
  if Length(Trim(edtRealPrice.Text)) = 0 then begin
    Application.MessageBox('실제판매가를 입력하셔야 합니다.', '경고', mb_OK);
    edtRealPrice.SetFocus;
    Exit;
  end;
  if Length(Trim(edtBarcode.Text)) <> 0 then begin
    xbarCodeCheck := Code_Divergence(edtBarcode.Text, codeflag);
    if codeflag = cd_ERROR then begin
      Application.MessageBox('바코드 입력을 잘못하셨습니다. 재입력하세요.', '확인', mb_OK);
      edtBarcode.SetFocus;
      Exit;
    end;
  end;

  if Length(Trim(edtBarcode.Text)) <> 0 then begin
    SQLText := 'select goodscode, name from goods '
             + 'where barcode = ''' + edtBarcode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      if RecordCount <> 0 then begin
        if Application.MessageBox('이미 등록된 바코드입니다.'+#13+#13+'등록을 하시겠습니까?', '확인', MB_YESNO) = idNo then begin
          Exit;
        end;
      end;
    end;
  end;

  if (rbKind1.Checked) then NewGoodsCode := '1';
  if (rbKind2.Checked) then NewGoodsCode := '2';
  if (rbKind3.Checked) then NewGoodsCode := '3';
  if (rbKind4.Checked) then NewGoodsCode := '4';
  if (rbKind5.Checked) then NewGoodsCode := '5';

  SQLText := 'select max(goodscode) from goods where goodscode like ''' + NewGoodsCode + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  if (dm1.oraQuery8.RecordCount <= 0) or (dm1.OraQuery8.FieldByName('max(goodscode)').asString = '') then begin
    NewGoodsCode := NewGoodsCode + '00000000001';
  end else begin
    NewGoodsCode := FloatToStr(dm1.OraQuery8.FieldByName('max(goodscode)').asFLoat + 1);
  end;

  xKindCheck := '1';
  if rbKind2.Checked then xKindCheck := '2';
  if rbKind3.Checked then xKindCheck := '3';
  if rbKind4.Checked then xKindCheck := '4';
  if rbKind5.Checked then xKindCheck := '5';

  if Length(Trim(edtCategory1.Text)) = 0 then edtCategory1.Text := '00';
  if Length(Trim(edtCategory2.Text)) = 0 then edtCategory2.Text := '00';
  if Length(Trim(edtObjectCode.Text)) = 0 then edtObjectCode.Text := '0';
  xSlipKind := '1';
  if Length(Trim(edtBarcode.Text)) = 0 then xSlipKind := '0';
  if Length(Trim(edtPage.Text)) = 0 then edtPage.Text := '0';
  if Length(Trim(edtSize.Text)) = 0 then edtSize.Text := '0';

  xTaxKind := '1';
  if (Copy(edtBarCode.Text,1,3) = '978') or (Copy(edtBarCode.Text,1,3) = '979') or
     (Copy(edtBarCode.Text,1,3) = '977') then xTaxKind := '0';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'insert into goods (goodscode, barcode, slip_flag, pubcode, '
             + ' name, cate1_code, cate2_code, oncate1_code, oncate2_code, obj_code, '
             + ' writer, translator, price, edition, pub_date, soldout_flag, book_or_not, use_flag, '
             + ' reg_date, emp_no, event_rate, goods_point, goods_size, page_no, tax_kind) '
             + ' values('
             + ' ''' + NewGoodsCode + ''', '
             + ' ''' + edtBarCode.Text + ''', '
             + ' ''' + xSlipKind + ''', '
             + ' ''' + edtPubCode.Text + ''', '
             + ' ''' + StringReplace(Trim(edtGoodsName.Text),'''','''''',[rfReplaceAll]) + ''', '
             + ' ''' + edtCategory1.Text + ''', '
             + ' ''' + edtCategory2.Text + ''', '
             + ' ''' + Format('%2.2d', [StrToInt(edtOnCate1Code.Text)]) + ''', '
             + ' ''' + Format('%2.2d', [StrToInt(edtOnCate2Code.Text)]) + ''', '
             + ' '   + edtObjectCode.Text + ', '
             + ' ''' + StringReplace(Trim(edtWriter.Text),'''','''''',[rfReplaceAll]) + ''', '
             + ' ''' + StringReplace(Trim(edtTranslator.Text),'''','''''',[rfReplaceAll]) + ''', '
             + ' '   + Remove_Comma(edtPrice.Text) + ', '
             + ' ''' + edtEdition.Text + ''', '
             + ' ''' + StringReplace(Trim(edtPubDate.Text),'-','',[rfReplaceAll]) + ''', '
             + ' ''' + edtSoldOut_Flag.Text + ''', '
             + ' ''' + xKindCheck +''', '
             + ' ''Y'', '
             + ' ''' + StringReplace(Trim(edtRegDate.Text),'-','',[rfReplaceAll]) + ''', '
             + ' ''' + MainForm.UserCode + ''', '
             + ' 0, '
             + ' 0, '
             + ' '   + edtSize.Text + ', '
             + ' '   + edtPage.Text + ', '
             + ' ''' + xTaxKind +''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    //--GoodsRate
    if Length(edtRealPrice.Text) = 0 then edtRealPrice.text := edtPrice.Text;
    SQLText := 'select * from goodsrate '
             + 'where goodscode = ''' + NewGoodsCode + ''' '
             + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                 + ' reg_date, emp_no, event_price) '
                 + ' values('
                 + ' ''' + NewGoodsCode + ''', '
                 + ' ''' + mainForm.UserBranchCode + ''', '
                 + ' '   + Remove_Comma(edtRealPrice.Text) + ', '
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

    //--Stock
    {
    SQLText := 'select * from stock '
             + 'where goodscode = ''' + NewGoodsCode + ''' '
             + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'select bd.bizcode, bd.buy_rate '
                 + 'from bizde bd, main_biz mb '
                 + 'where bd.bizcode = mb.bizcode '
                 + '  and bd.branchcode = mb.branchcode '
                 + '  and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and mb.pubcode = ''' + edtPubCode.Text + ''' ';
        with dm1.OraQuery9 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, '
                     + '  buy_rate, commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea) '
                     + 'values ( '
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''00000'', '
                     + ' ''' + NewGoodsCode + ''', '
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
                     + ' values ('
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + dm1.OraQuery9.fieldbyname('bizcode').asstring + ''', '
                     + ' ''' + NewGoodsCode + ''', '
                     + ' ''1'', '
                     + ' '   + dm1.OraQuery9.fieldbyname('buy_rate').asstring + ', '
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

    //--Stock_Summary
    {
    SQLText := 'select * from stock_summary '
             + 'where goodscode = ''' + NewGoodsCode + ''' '
             + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into stock_summary (branchcode, goodscode, sum1_ea, sum2_ea) '
                 + 'values ( '
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + NewGoodsCode + ''', '
                 + ' 0, '
                 + ' 0) ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    }

    //--stockmanage table
    SQLText := 'select * from stockmanage '
             + 'where goodscode = ''' + NewGoodsCode + ''' '
             + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into stockmanage (branchcode, goodscode, last_buyrate, '
                 + '  displaycode2, displaycode1) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + NewGoodsCode + ''', '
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

    //--Client_Orderde
    SQLText := 'select * from client_orderde '
             + 'where barcode = ''' + edtBarcode.Text + ''' '
             + '  and new_flag = ''1'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        SQLText := 'update client_orderde set '
                 + '  goodscode = ''' + NewGoodsCode + ''', '
                 + '  goodsname = ''' + StringReplace(Trim(edtGoodsName.Text),'''','''''',[rfReplaceAll]) + ''', '
                 + '  pubname = ''' + edtPubName.Text + ''', '
                 + '  writer = ''' + StringReplace(Trim(edtWriter.Text),'''','''''',[rfReplaceAll]) + ''', '
                 + '  price = ' + Remove_Comma(edtPrice.Text) + ', '
                 + '  new_flag = ''0'' '
                 + 'where barcode = ''' + edtBarcode.Text + ''' '
                 + '  and new_flag = ''1'' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;

    //--Locate
    if Length(Trim(edtLocateName.Text)) <> 0 then begin
      SQLText := 'select * from locate_goods '
               + 'where goodscode = ''' + NewGoodsCode + ''' '
               + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into locate_goods (goodscode, branchcode, locate_code) '
                   + ' values('
                   + ' ''' + NewGoodsCode + ''', '
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + edtLocateCode.Text + ''') ';
        end else begin
          SQLText := 'update locate_goods set '
                   + '  locate_code = ''' + edtLocateCode.Text + ''' '
                   + ' where goodscode = ''' + NewGoodsCode + ''' '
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

    //--GoodsAsdd (barcode 15 len)
    {
    if Length(MBarcode) = 15 then begin
      SQLText := 'select * from goodsasdd '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and asddcode = ''' + MBarcode + ''' '
               + '  and asddseq = ''0'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
            SQLText := 'insert into goodsasdd (branchcode, asddcode, asddseq, '
                     + ' goodscode, barcode) '
                     + ' values ( '
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + MBarcode + ''', '
                     + ' ''0'', '
                     + ' ''' + NewGoodsCode + ''', '
                     + ' ''' + edtBarcode.Text + ''') ';
        end else begin
          SQLText := 'update goodsasdd set '
                   + ' goodscode = ''' + NewGoodsCode + ''', '
                   + ' barcode = ''' + edtBarcode.Text + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and asddcode = ''' + MBarcode + ''' '
                   + '  and asddseq = ''0''';
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    }

    dm1.OraSession1.Commit;
    Application.MessageBox('상품이 등록되었습니다.', '확인', mb_OK);
    if InputKind = 'Copy' then begin
      btnClose.OnClick(Self);
    end else begin
      btnCancel.OnClick(Self);
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('상품정보 등록에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM143.cmbbxSoldOut_FlagChange(Sender: TObject);
begin
  edtSoldOut_Flag.Text := IntToStr(cmbbxSoldOut_Flag.ItemIndex);
end;

procedure TBM143.cmbbxSoldOut_FlagEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.cmbbxSoldOut_FlagKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnRegist.SetFocus;
  end;
end;

procedure TBM143.DataCopyCall(GoodsCode: string);
begin
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, g.price, g.writer, '
             + '  g.translator, g.oncate1_code, g.oncate2_code, g.cate1_code, g.cate2_code, '
             + '  g.obj_code, g.pub_date, g.reg_date, g.book_or_not, g.soldout_flag, g.goods_size, g.mod_date, '
             + '  g.edition, g.page_no, p.name as pubname, '
             + '  nvl(o1.oncate1_name, '''') as oncate1_Name, nvl(o2.oncate2_name, '''') as oncate2_Name, '
            //-- + '  nvl(l.locate_code, '''') as locate_code, nvl(l.locate_name, '''') as locate_name, '
             + '  nvl(mb.mainbiz_code, '''') as mainbiz_code, nvl(mb.mainbiz_name, '''') as mainbiz_name, '
             + '  nvl(gr.wcost_or_rprice, 0) as wcost_or_rprice '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             {
             + ' (select lg.branchcode, lg.goodscode, lg.locate1_code, lb.locate_name '
             + '  from locate_goods lg, locate_base lb '
             + '  where lg.branchcode = lb.branchcode '
             + '    and lg.locate_code = lb.locate_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + GoodsCode + ''') l, '
             }
             + ' (select mb.branchcode, mb.pubcode, mb.bizcode as mainbiz_code, b.name as mainbiz_name '
             + '  from main_biz mb, biz b, goods g '
             + '  where mb.bizcode = b.bizcode '
             + '    and mb.pubcode = g.pubcode '
             + '    and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and g.goodscode = ''' + GoodsCode + ''') mb, '
             + ' (select branchcode, goodscode, wcost_or_rprice '
             + '  from goodsrate '
             + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and goodscode = ''' + GoodsCode + ''') gr '
             + 'where g.pubcode = p.pubcode '
             + '  and g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             //--+ '  and g.goodscode = l.goodscode(+) '
             + '  and g.pubcode = mb.pubcode(+) '
             + '  and g.goodscode = gr.goodscode(+) '
             + '  and g.goodscode = ''' + GoodsCode + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        rbKind1.Checked := False;
        rbKind2.Checked := False;
        rbKind3.Checked := False;
        rbKind4.Checked := False;
        rbKind5.Checked := False;
        if FieldByName('book_or_not').AsString = '1' then rbKind1.Checked := True;
        if FieldByName('book_or_not').AsString = '2' then rbKind2.Checked := True;
        if FieldByName('book_or_not').AsString = '3' then rbKind3.Checked := True;
        if FieldByName('book_or_not').AsString = '4' then rbKind4.Checked := True;
        if FieldByName('book_or_not').AsString = '5' then rbKind5.Checked := True;

        edtBarcode.Text := FieldByName('barcode').AsString;
        edtPubName.Text := FieldByName('pubname').AsString;
        edtPubCode.Text := FieldByName('pubcode').AsString;
        edtMainBizName.Text := FieldByName('mainbiz_name').AsString;
        edtMainBizCode.Text := FieldByName('mainbiz_code').AsString;
        edtGoodsName.Text := FieldByName('goodsname').AsString;
        edtCategory1.Text := FieldByName('cate1_code').AsString;
        edtCategory2.Text := FieldByName('cate2_code').AsString;
        edtObjectCode.Text := FieldByName('obj_code').AsString;
        edtOncate1Name.Text := FieldByName('oncate1_name').AsString;
        edtOncate1Code.Text := FieldByName('oncate1_code').AsString;
        edtOncate2Name.Text := FieldByName('oncate2_name').AsString;
        edtOncate2Code.Text := FieldByName('oncate2_code').AsString;
        edtWriter.Text := FieldByName('writer').AsString;
        edtTranslator.Text := FieldByName('translator').AsString;
        edtPrice.Text := Add_Comma(FieldByName('price').AsString);
        edtRealPrice.Text := Add_Comma(FieldByName('wcost_or_rprice').AsString);
        edtPubDate.Text := Copy(FieldByName('pub_date').AsString,1,4) + '-'
                         + Copy(FieldByName('pub_date').AsString,5,2) + '-'
                         + Copy(FieldByName('pub_date').AsString,7,2);
        edtRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
        //--edtLocateName.Text := FieldByName('locate_name').AsString;
        //--edtLocateCode.Text := FieldByName('locate_code').AsString;
        edtSize.Text := FieldByName('goods_size').AsString;
        edtEdition.Text := FieldByName('edition').AsString;
        edtPage.Text := FieldByName('page_no').AsString;
        cmbbxSoldOut_Flag.ItemIndex := FieldByName('soldout_flag').AsInteger;
        edtSoldOut_Flag.Text := IntToStr(cmbbxSoldOut_Flag.ItemIndex);
      end;
    end;
  finally
    GroupBox1.Enabled := False;
    edtBarcode.Enabled := False;
    edtPubName.Enabled := False;
    edtGoodsName.Enabled := False;
    edtOncate1Name.Enabled := False;
    edtOncate2Name.Enabled := False;
    edtWriter.Enabled := False;
    edtTranslator.Enabled := False;
    edtPubDate.Enabled := False;
    edtRegDate.Enabled := False;
    edtLocateName.Enabled := False;
    edtEdition.Enabled := False;
    edtPage.Enabled := False;
    cmbbxSoldOut_Flag.Enabled := False;
    btnCancel.Enabled := False;

    edtGoodsName.Enabled := True;
    edtPrice.Enabled := True;
    edtRealPrice.Enabled := True;

    edtPrice.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM143.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM143.btnPubManageClick(Sender: TObject);
begin
  BM131 := TBM131.Create(self);
  try
    BM131.FormStyle := fsNormal;
    BM131.Visible := False;
    BM131.ShowModal;
  finally
    BM131.free;
    edtPubName.SetFocus;
  end;
end;

procedure TBM143.edtBarcodeEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtBarcodeExit(Sender: TObject);
var
  PubStart, PubLength : integer;
  ShortBarCode, PubIsbnCode : String;
begin
  if Length(Trim(edtBarcode.Text)) = 0 then Exit;

  if InputKind = 'Copy' then begin
    if not edtBarcode.Modified then Exit;
    //--중복도서 확인
    BM143_1 := TBM143_1.Create(Self);
    BM143_1.DataFatch(Copy(edtBarcode.Text,1,13));
    Exit;
  end;

  if Length(edtBarcode.Text) = 8 then edtBarcode.Text := FromIssn_ToEAN(edtBarcode.Text);
  if Length(edtBarcode.Text) = 10 then edtBarcode.Text := FromIsbn_ToEAN(edtBarcode.Text);
  MBarcode := '';
  if Length(edtBarcode.Text) = 15 then MBarcode := edtBarcode.Text;

  //--중복도서 확인
  ExistCodeCheck := 'No';
  BM143_1 := TBM143_1.Create(Self);
  BM143_1.DataFatch(Copy(edtBarcode.Text,1,13));

  if ExistCodeCheck = 'Yes' then begin
    Showmessage('이미 등록된 바코드 입니다.');
    btnCancel.OnClick(Self);
  end;

  if Length(edtBarcode.Text) >= 18 then begin
      edtObjectCode.Text := Copy(edtBarcode.Text, 14, 1);
      edtSize.Text := Copy(edtBarcode.Text, 15, 1);
      edtCategory1.Text := '0' + Copy(edtBarcode.Text,16,1);
      edtCategory2.Text := '0' + Copy(edtBarcode.Text,17,1)
  end;
  edtBarcode.Text := Copy(edtBarcode.Text, 1, 13);

  ShortBarCode := BarcodeSearch(edtBarcode.Text);
  if Copy(ShortBarCode,1,2) <> '89' then Exit;
  PubLength := 2;
  PubStart := StrToInt(Copy(ShortBarCode,3,2));
  case PubStart of
    00..24 : PubLength := 2;
    25..54 : PubLength := 3;
    55..84 : PubLength := 4;
    85..94 : PubLength := 5;
    95..99 : PubLength := 6;
  end;
  PubIsbnCode := Copy(ShortBarCode,3,PubLength);
  SQLText := 'select p.pubcode, p.name '
           + 'from pub p, pub_dup d '
           + 'where p.pubcode = d.pubcode '
           + '  and d.pubisbn = ''' + PubIsbnCode + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtPubName.Text := fieldbyname('name').asString;
      edtPubCode.Text := fieldbyname('pubcode').asString;

      SQLText := 'select b.bizcode, b.name '
               + 'from pub p, main_biz mb, biz b '
               + 'where mb.bizcode = b.bizcode '
               + '  and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and p.pubcode = mb.pubcode(+) '
               + '  and p.pubcode = ''' + edtPubCode.Text + ''' ';
      with dm1.OraQuery9 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtMainBizName.Text := fieldbyname('name').asString;
          edtMainBizCode.Text := fieldbyname('bizcode').asString;
        end else begin
          edtMainBizName.Text := '';
          edtMainBizCode.Text := '';
        end;
      end;
    end else begin
      if not edtBarcode.Modified then Exit;
      edtBarcode.Text := Copy(edtBarcode.Text, 1, 13);
    end;
  end;
end;

procedure TBM143.edtBarcodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM143.edtEditionEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtGoodsNameEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtLocateNameChange(Sender: TObject);
begin
  {
  if not edtLocateName.Modified then Exit;

  if not lstbxLocateName.Visible then begin
    lstbxLocateName.Visible := True;
    lstbxLocateName.Left := edtLocateName.Left;
    lstbxLocateName.Top := edtLocateName.Top + edtLocateName.Height;
    lstbxLocateName.Height := 100;
    lstbxLocateName.Width := edtLocateName.Width;
  end;

  SQLText := 'select locate_code, locate_name '
           + 'from locate_base '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and locate_name like ''%' + edtLocateName.Text + '%'' '
           + '  and rownum < 16 '
           + 'order by locate_name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxLocateName.Clear;
    while not EOF do begin
      lstbxLocateName.Items.Add(fieldbyname('locate_name').asstring);
      Next;
    end;
  end;
  }
end;

procedure TBM143.edtLocateNameEnter(Sender: TObject);
begin
  xLocateSearchFlag := 'Y';
  edtLocateName.Clear;
  edtLocateCode.Clear;
end;

procedure TBM143.edtLocateNameExit(Sender: TObject);
begin
  {
  if (not edtLocateName.Modified) or (xLocateSearchFlag = 'Y') then Exit;

  SQLText := 'select locate_code, locate_name '
           + 'from locate_base '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and locate_name like ''' + edtLocateName.Text + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtLocateName.Text := FieldByName('locate_name').AsString;
      edtLocateCode.Text := FieldByName('locate_code').AsString;
    end else begin
      LocateFind1 := TLocateFind1.Create(Self);
      try
        LocateFind1.txtSelectName := edtLocateName.Text;
        LocateFind1.ShowModal;
      finally
        if LocateFind1.ModalResult = mrOK then begin
          edtLocateName.Text := LocateFind1.txtSelectName;
          edtLocateCode.Text := LocateFind1.txtSelectCode;
        end else begin
          edtLocateName.Clear;
          edtLocateCode.Clear;
        end;
        LocateFind1.Free;
      end;
    end;
  end;
  }
end;

procedure TBM143.edtOncate1NameChange(Sender: TObject);
begin
  if not edtOncate1Name.Modified then Exit;

  if not lstbxOncate1Name.Visible then begin
    lstbxOncate1Name.Visible := True;
    lstbxOncate1Name.Left := edtOncate1Name.Left;
    lstbxOncate1Name.Top := edtOncate1Name.Top + edtOncate1Name.Height;
    lstbxOncate1Name.Height := 100;
    lstbxOncate1Name.Width := edtOncate1Name.Width;
  end;

  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  SQLText := 'select * '
           + 'from onlinecategory1 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           + '  and oncate1_name like ''%' + Trim(edtOncate1Name.Text) + '%'' '
           + 'order by oncate1_code ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxOncate1Name.Clear;
    while not EOF do begin
      lstbxOncate1Name.Items.Add(fieldbyname('oncate1_name').asstring);
      Next;
    end;
  end;
end;

procedure TBM143.edtOncate1NameEnter(Sender: TObject);
begin
  xOnCate1SearchFlag := 'Y';

  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  if Length(Trim(edtOncate1Name.Text)) = 0 then begin
    if not lstbxOncate1Name.Visible then begin
      lstbxOncate1Name.Visible := True;
      lstbxOncate1Name.Left := edtOncate1Name.Left;
      lstbxOncate1Name.Top := edtOncate1Name.Top + edtOncate1Name.Height;
      lstbxOncate1Name.Height := 100;
      lstbxOncate1Name.Width := edtOncate1Name.Width;
    end;

    SQLText := 'select * '
             + 'from onlinecategory1 '
             + 'where oncate_kind = ''' + OnKind + ''' '
             + '  and oncate1_name like ''%' + edtOncate1Name.Text + '%'' '
             + 'order by oncate1_code ';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      lstbxOncate1Name.Clear;
      while not EOF do begin
        lstbxOncate1Name.Items.Add(fieldbyname('oncate1_name').asstring);
        Next;
      end;
    end;
  end;
end;

procedure TBM143.edtOncate1NameExit(Sender: TObject);
begin
  if (not edtOncate1Name.Modified) or (xOnCate1SearchFlag = 'Y') then Exit;

  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           + '  and oncate1_name = ''' + edtOncate1Name.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOncate1Name.Text := FieldByName('oncate1_name').AsString;
      edtOncate1Code.Text := FieldByName('oncate1_code').AsString;
    end else begin
      OncateFind1 := TOncateFind1.Create(Self);
      try
        OncateFind1.txtSelectKind := OnKind;
        OncateFind1.txtSelectName := edtOncate1Name.Text;
        OncateFind1.ShowModal;
      finally
        if OncateFind1.ModalResult = mrOK then begin
          edtOncate1Name.Text := OncateFind1.txtSelectName;
          edtOncate1Code.Text := OncateFind1.txtSelectCode;
        end else begin
          edtOncate1Name.Clear;
          edtOncate1Code.Clear;
        end;
        OncateFind1.Free;
      end;
    end;
  end;
end;

procedure TBM143.edtOncate2NameChange(Sender: TObject);
begin
  if not edtOncate2Name.Modified then Exit;

  if not lstbxOncate2Name.Visible then begin
    lstbxOncate2Name.Visible := True;
    lstbxOncate2Name.Left := edtOncate2Name.Left;
    lstbxOncate2Name.Top := edtOncate2Name.Top + edtOncate2Name.Height;
    lstbxOncate2Name.Height := 100;
    lstbxOncate2Name.Width := edtOncate2Name.Width;
  end;

  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  //--origin : 대분류 선택 후 중분류 선택
  {
  SQLText := 'select * '
           + 'from onlinecategory2 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           + '  and oncate1_code = ''' + edtOncate1Code.Text + ''' '
           + '  and oncate2_name like ''%' + Trim(edtOncate2Name.Text) + '%'' '
           + 'order by oncate1_code, oncate2_code ';
  }
  //--중분류 선택으로 대분류까지 확인
  SQLText := 'select * '
           + 'from onlinecategory2 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           //--+ '  and oncate1_code = ''' + edtOncate1Code.Text + ''' '
           + '  and oncate2_name like ''%' + Trim(edtOncate2Name.Text) + '%'' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxOncate2Name.Clear;
    while not EOF do begin
      lstbxOncate2Name.Items.Add(fieldbyname('oncate2_name').asstring);
      Next;
    end;
  end;
end;

procedure TBM143.edtOncate2NameEnter(Sender: TObject);
begin
  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  if Length(Trim(edtOncate2Name.Text)) = 0 then begin
    if not lstbxOncate2Name.Visible then begin
      lstbxOncate2Name.Visible := True;
      lstbxOncate2Name.Left := edtOncate2Name.Left;
      lstbxOncate2Name.Top := edtOncate2Name.Top + edtOncate2Name.Height;
      lstbxOncate2Name.Height := 100;
      lstbxOncate2Name.Width := edtOncate2Name.Width;
    end;

    //--origin : 대분류 선택 후 중분류 선택
    {
    SQLText := 'select * '
             + 'from onlinecategory2 '
             + 'where oncate_kind = ''' + OnKind + ''' '
             + '  and oncate1_code = ''' + edtOncate1Code.Text + ''' '
             + '  and oncate2_name like ''%' + Trim(edtOncate2Name.Text) + '%'' '
             + 'order by oncate1_code, oncate2_code ';
    }
    //--중분류 선택으로 대분류까지 확인
    SQLText := 'select * '
             + 'from onlinecategory2 '
             + 'where oncate_kind = ''' + OnKind + ''' '
             //--+ '  and oncate1_code = ''' + edtOncate1Code.Text + ''' '
             + '  and oncate2_name like ''%' + edtOncate2Name.Text + '%'' '
             + 'order by oncate1_code, oncate2_code ';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      lstbxOncate2Name.Clear;
      while not EOF do begin
        lstbxOncate2Name.Items.Add(fieldbyname('oncate2_name').asstring);
        Next;
      end;
    end;
  end;
end;

procedure TBM143.edtOncate2NameExit(Sender: TObject);
begin
  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           + '  and oncate2_name = ''' + edtOncate2Name.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOncate2Name.Text := FieldByName('oncate2_name').AsString;
      edtOncate2Code.Text := Format('%5.5d', [FieldByName('oncate2_code').AsInteger]);

      edtOncate1Code.Text := Format('%5.5d', [FieldByName('oncate1_code').AsInteger]);
      SQLText := 'select * from onlinecategory1 '
               + 'where oncate_kind = ''' + OnKind + ''' '
               + '  and oncate1_code = ''' + edtOncate1Code.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtOncate1Name.Text := FieldByName('oncate1_name').AsString;
          edtOncate1Code.Text := FieldByName('oncate1_code').AsString;
        end else begin
          edtOncate1Name.Text := '';
          edtOncate1Code.Text := '';
        end;
      end;
    end else begin
      //--Application.MessageBox('내용분류명을 확인 바랍니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM143.edtPriceEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtPriceExit(Sender: TObject);
begin
  if not edtPrice.Modified then Exit;
  edtPrice.Text := Add_Comma(Remove_Comma(edtPrice.Text));
  edtRealPrice.Text := Add_Comma(Remove_Comma(edtPrice.Text));
end;

procedure TBM143.edtPubDateEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;

  if Length(Trim(edtPubDate.Text)) = 0 then begin
    edtPubDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
  end;
end;

procedure TBM143.edtPubDateExit(Sender: TObject);
begin
  if Length(Trim(edtPubDate.Text)) = 8 then
    edtPubDate.Text := Copy(edtPubDate.Text, 1, 4) + '-'
                     + Copy(edtPubDate.Text, 5, 2) + '-'
                     + Copy(edtPubDate.Text, 7, 2);
end;

procedure TBM143.edtPubNameChange(Sender: TObject);
begin
  if not edtPubName.Modified then Exit;

  if not lstbxPubName.Visible then begin
    lstbxPubName.Visible := True;
    lstbxPubName.Left := edtPubName.Left;
    lstbxPubName.Top := edtPubName.Top + edtPubName.Height;
    lstbxPubName.Height := 100;
    lstbxPubName.Width := edtPubName.Width+100;
  end;

  if chkbxOnlyPubName.Checked = False then begin
    SQLText := 'select pubcode, name '
             + 'from pub '
             + 'where pubcode||name like ''%' + Trim(edtPubName.Text) + '%'' '
             + '  and rownum < 16 '
             + 'order by name ';
  end else begin
    SQLText := 'select pubcode, name '
             + 'from pub '
             + 'where name like ''' + Trim(edtPubName.Text) + '%'' '
             + '  and rownum < 16 '
             + 'order by name ';
  end;
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxPubName.Clear;
    while not EOF do begin
      lstbxPubName.Items.Add('(' + fieldbyname('pubcode').asString + ') ' + fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TBM143.edtPubNameEnter(Sender: TObject);
begin
  xPubSearchFlag := 'Y';
  //--edtPubName.Clear;
  //--edtPubCode.Clear;
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtPubNameExit(Sender: TObject);
begin
  if (not edtPubName.Modified) or (xPubSearchFlag = 'Y') then Exit;

  chkbxOnlyPubName.Checked := False;

  SQLText := 'select * from pub where name like ''' + edtPubName.Text + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtPubName.Text := FieldByName('name').AsString;
      edtPubCode.Text := FieldByName('pubcode').AsString;
    end else begin
      PubFind1 := TPubFind1.Create(Self);
      try
        PubFind1.txtSelectName := edtPubName.Text;
        PubFind1.ShowModal;
      finally
        if PubFind1.ModalResult = mrOK then begin
          edtPubName.Text := PubFind1.txtSelectName;
          edtPubCode.Text := PubFind1.txtSelectCode;
        end else begin
          edtPubName.Clear;
          edtPubCode.Clear;
        end;
        PubFind1.Free;
      end;
    end;
  end;

  if edtPubCode.Text = '' then begin
    edtPubName.SetFocus;
    Exit;
  end;

  SQLText := 'select mb.pubcode, mb.bizcode, b.name as bizname '
           + 'from main_biz mb, biz b '
           + 'where mb.bizcode = b.bizcode '
           + '  and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and mb.pubcode = ''' + edtPubCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtMainBizName.Text := FieldByName('bizname').AsString;
      edtMainBizCode.Text := FieldByName('bizcode').AsString;
    end else begin
      edtMainBizName.Clear;
      edtMainBizCode.Clear;
    end;
  end;
end;

procedure TBM143.edtRealPriceEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtRealPriceExit(Sender: TObject);
begin
  if not edtRealPrice.Modified then Exit;
  edtRealPrice.Text := Add_Comma(Remove_Comma(edtRealPrice.Text));
end;

procedure TBM143.edtTranslatorEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.edtWriterEnter(Sender: TObject);
begin
  lstbxOncate2Name.Visible := False;
  lstbxOncate1Name.Visible := False;
end;

procedure TBM143.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM143.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if btnRegist.Tag = 0 then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end else if btnRegist.Tag = 2 then begin
    Application.MessageBox('수정작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM143.FormCreate(Sender: TObject);
begin
  rbKind1.Checked := True;
  rbKind2.Checked := False;
  rbKind3.Checked := False;
  rbKind4.Checked := False;
  rbKind5.Checked := False;

  cmbbxSoldOut_Flag.ItemIndex := 0;
  edtSoldOut_Flag.Text := IntToStr(cmbbxSoldOut_Flag.ItemIndex);
end;

procedure TBM143.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
    VK_DOWN : begin
                if Sender = edtPubName then begin
                  if lstbxPubName.Visible = True then begin
                    lstbxPubName.ItemIndex := 0;
                    lstbxPubName.SetFocus;
                  end;
                end;
                if Sender = edtOncate1Name then begin
                  if lstbxOncate1Name.Visible = True then begin
                    lstbxOncate1Name.ItemIndex := 0;
                    lstbxOncate1Name.SetFocus;
                  end;
                end;
                if Sender = edtOncate2Name then begin
                  if lstbxOncate2Name.Visible = True then begin
                    lstbxOncate2Name.ItemIndex := 0;
                    lstbxOncate2Name.SetFocus;
                  end;
                end;
                if Sender = edtLocateName then begin
                  if lstbxLocateName.Visible = True then begin
                    lstbxLocateName.ItemIndex := 0;
                    lstbxLocateName.SetFocus;
                  end;
                end;
              end;
  end;
end;

procedure TBM143.FormShow(Sender: TObject);
begin
  chkbxOnlyPubName.Checked := False;

  if InputKind = 'Copy' then begin
    Label26.Caption := '⊙이중정가등록';
    DataCopyCall(CopyGoodsCode);
  end else begin
    Label26.Caption := '⊙신간등록';
    edtBarcode.SetFocus;
  end;
end;

procedure TBM143.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM143.lstbxLocateNameDblClick(Sender: TObject);
begin
  {
  xLocateSearchFlag := 'N';
  edtLocateName.Text := lstbxLocateName.Items.Strings[lstbxLocateName.ItemIndex];
  SQLText := 'select locate_code, locate_name '
           + 'from locate_base '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and locate_name = ''' + edtLocateName.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtLocateName.Text := FieldByName('locate_name').AsString;
      edtLocateCode.Text := FieldByName('locate_code').AsString;
    end;
  end;
  lstbxLocateName.Visible := False;
  edtEdition.SetFocus;
  }
end;

procedure TBM143.lstbxLocateNameKeyPress(Sender: TObject; var Key: Char);
begin
  {
  if Key = #13 then begin
    Key := #0;
    lstbxLocateName.OnDblClick(Self);
  end;
  }
end;

procedure TBM143.lstbxOncate1NameDblClick(Sender: TObject);
begin
  xOnCate1SearchFlag := 'N';

  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  edtOncate1Name.Text := lstbxOncate1Name.Items.Strings[lstbxOncate1Name.ItemIndex];
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           + '  and oncate1_name = ''' + edtOncate1Name.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtOncate1Name.Text := FieldByName('oncate1_name').AsString;
        edtOncate1Code.Text := FieldByName('oncate1_code').AsString;
      end;
    end;
    lstbxOncate1Name.Visible := False;
    edtOncate2Name.SetFocus;
end;

procedure TBM143.lstbxOncate1NameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxOncate1Name.OnDblClick(Self);
  end;
end;

procedure TBM143.lstbxOncate2NameDblClick(Sender: TObject);
begin
  OnKind := '1';
  if rbKind2.Checked then OnKind := '2';
  if rbKind3.Checked then OnKind := '3';
  if rbKind4.Checked then OnKind := '4';
  if rbKind5.Checked then OnKind := '5';

  edtOncate2Name.Text := lstbxOncate2Name.Items.Strings[lstbxOncate2Name.ItemIndex];
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + OnKind + ''' '
           //--+ '  and oncate1_code = ''' + edtOncate1Code.Text + ''' '
           + '  and oncate2_name = ''' + edtOncate2Name.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOncate2Name.Text := FieldByName('oncate2_name').AsString;
      edtOncate2Code.Text := FieldByName('oncate2_code').AsString;

      edtOncate1Code.Text := FieldByName('oncate1_code').AsString;
      SQLText := 'select * from onlinecategory1 '
               + 'where oncate_kind = ''' + OnKind + ''' '
               + '  and oncate1_code = ''' + edtOncate1Code.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtOncate1Name.Text := FieldByName('oncate1_name').AsString;
          edtOncate1Code.Text := FieldByName('oncate1_code').AsString;
        end else begin
          edtOncate1Name.Text := '';
          edtOncate1Code.Text := '';
        end;
      end;
    end;
  end;
  lstbxOncate2Name.Visible := False;
  edtWriter.SetFocus;
end;

procedure TBM143.lstbxOncate2NameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxOncate2Name.OnDblClick(Self);
  end;
end;

procedure TBM143.lstbxPubNameDblClick(Sender: TObject);
begin
  xPubSearchFlag := 'N';
  edtPubCode.Text := Copy(lstbxPubName.Items.Strings[lstbxPubName.ItemIndex],2,5);
  edtPubName.Text := Copy(lstbxPubName.Items.Strings[lstbxPubName.ItemIndex],8,Length(lstbxPubName.Items.Strings[lstbxPubName.ItemIndex]));
  SQLText := 'select p.pubcode, p.name as pubname, mb.bizcode, mb.bizname '
           + 'from pub p, '
           + ' (select mb.pubcode, mb.bizcode, b.name as bizname '
           + '  from main_biz mb, biz b '
           + '  where mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and mb.bizcode = b.bizcode) mb '
           + 'where p.pubcode = mb.pubcode(+) '
           + '  and p.pubcode = ''' + edtPubCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtPubName.Text := FieldByName('pubname').AsString;
      edtMainBizName.Text := FieldByName('bizname').AsString;
      edtPubCode.Text := FieldByName('pubcode').AsString;
      edtMainBizCode.Text := FieldByName('bizcode').AsString;
    end;
  end;
  lstbxPubName.Visible := False;
  edtGoodsName.SetFocus;
end;

procedure TBM143.lstbxPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxPubName.OnDblClick(Self);
  end;
end;

procedure TBM143.rbKind1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtBarcode.SetFocus;
  end;
end;

procedure TBM143.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnCancel]);
end;

end.
