unit uBM210;

interface

uses
  GUnit, CPort, System.IniFiles, System.Math,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar, Vcl.StdCtrls, LMDControl,
  LMDCustomControl, LMDCustomPanel, Data.DB, LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.Grids, AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frmctrllink;

type
  TBM210 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnBuyList: TLMDButton;
    btnGoodsFind: TLMDButton;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    edtFindRegDate: TEdit;
    edtFindBizName: TEdit;
    Label52: TLabel;
    edtFindChitNo1: TEdit;
    btnFind: TLMDButton;
    PopupMenu1: TPopupMenu;
    mnuOrderAppend1: TMenuItem;
    Label4: TLabel;
    btnCall3: TLMDButton;
    btnBizChange: TLMDButton;
    edtFindBizCode: TEdit;
    edtFindChitNo2: TEdit;
    Label8: TLabel;
    edtFindPhone: TEdit;
    Label9: TLabel;
    edtFindFaxNo: TEdit;
    Label10: TLabel;
    edtFindMemo: TEdit;
    lblCateName: TLabel;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    grdOrder: TAdvStringGrid;
    Label54: TLabel;
    Splitter1: TSplitter;
    grdFind: TAdvStringGrid;
    Label6: TLabel;
    edtCallPerson: TEdit;
    Label12: TLabel;
    edtCallMemo: TEdit;
    edtSummaryEa: TEdit;
    edtSummaryMoney: TEdit;
    edtSummaryVat: TEdit;
    edtTotalEa: TEdit;
    edtTotalMoney: TEdit;
    edtTotalVat: TEdit;
    SearchPanel: TLMDSimplePanel;
    Label11: TLabel;
    edtFindGoods: TEdit;
    btnCancel: TLMDButton;
    mnuOrderAppend2: TMenuItem;
    N2: TMenuItem;
    mnuExcelAppend1: TMenuItem;
    Label1: TLabel;
    Label14: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label13: TLabel;
    OpenDialog1: TOpenDialog;
    grdExcel: TAdvStringGrid;
    Label15: TLabel;
    lblBuyRate: TLabel;
    LMDButton1: TLMDButton;
    btnAllChange: TLMDButton;
    DataChangePanel: TLMDSimplePanel;
    Label43: TLabel;
    lblCaption: TLabel;
    Label45: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Panel1: TPanel;
    btnDataChange: TButton;
    btnDataChangeCancel: TButton;
    edtRateChange: TEdit;
    chkbxRateChange: TCheckBox;
    chkbxBuyDivChange: TCheckBox;
    Label20: TLabel;
    chkbxQutyChange: TCheckBox;
    Label21: TLabel;
    edtQutyChange: TEdit;
    gbBuyDivKind: TGroupBox;
    rbBuyDivKind1: TRadioButton;
    rbBuyDivKind3: TRadioButton;
    BarCodePrintPanel: TLMDSimplePanel;
    Label19: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Panel2: TPanel;
    btnBarCodePrint: TButton;
    btnBarCodePrintCancel: TButton;
    grdBarCodeList: TAdvStringGrid;
    Image4: TImage;
    btnCall1: TLMDButton;
    btnCall2: TLMDButton;
    lblBuyList: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    mnuOrderAppend3: TMenuItem;
    ComPort1: TComPort;
    btnGoodsAppend: TLMDButton;
    mnuOrderAppend4: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnRegistClick(Sender: TObject);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOrderBranchStockGetAlignment(Sender: TObject; ARow,
      ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindChitNo1KeyPress(Sender: TObject; var Key: Char);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure edtFindChitNo2Exit(Sender: TObject);
    procedure edtFindChitNo2KeyPress(Sender: TObject; var Key: Char);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOrderKeyPress(Sender: TObject; var Key: Char);
    procedure grdOrderDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainCellChanging(Sender: TObject; OldRow, OldCol, NewRow,
      NewCol: Integer; var Allow: Boolean);
    procedure grdMainComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: string);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelClick(Sender: TObject);
    procedure btnBizChangeClick(Sender: TObject);
    procedure mnuOrderAppend1Click(Sender: TObject);
    procedure mnuOrderAppend2Click(Sender: TObject);
    procedure mnuExcelAppend1Click(Sender: TObject);
    procedure btnBuyListClick(Sender: TObject);
    procedure btnGoodsFindClick(Sender: TObject);
    procedure btnAllChangeClick(Sender: TObject);
    procedure btnDataChangeCancelClick(Sender: TObject);
    procedure chkbxQutyChangeClick(Sender: TObject);
    procedure chkbxRateChangeClick(Sender: TObject);
    procedure chkbxBuyDivChangeClick(Sender: TObject);
    procedure btnDataChangeClick(Sender: TObject);
    procedure LMDButton1Click(Sender: TObject);
    procedure grdBarCodeListCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdBarCodeListGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdBarCodeListClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnBarCodePrintCancelClick(Sender: TObject);
    procedure btnBarCodePrintClick(Sender: TObject);
    procedure btnCall1Click(Sender: TObject);
    procedure btnCall2Click(Sender: TObject);
    procedure edtFindBizCodeEnter(Sender: TObject);
    procedure edtFindChitNo1Enter(Sender: TObject);
    procedure edtFindChitNo2Enter(Sender: TObject);
    procedure mnuOrderAppend3Click(Sender: TObject);
    procedure btnCall3Click(Sender: TObject);
    procedure mnuOrderAppend4Click(Sender: TObject);
  private
    { Private declarations }
    BarPrint : TiniFile;
    xBizFindCheck, xOrderCheck, xCheckInput : string;
    iRegDate, xBuyNo, xCancelFlag, xBizChangeFlag : string;
    SumRow : integer;
    iBuyRate, iiBuyRate : Extended;
    iValue7, iValue8, iValue9, iValue10, iValue11 : Currency;
    BarCodeAllCheck : Boolean;
    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure ExistBuyDispaly;
    procedure GoodsAppend(xGoodsCode : string);
    procedure PublicDataAppend(xKind : integer);
    procedure PublicGoodsAppend(xGoodsCode : string; xKind, iRow : integer);
    procedure UpdateSum;
  public
    { Public declarations }
  end;

var
  BM210: TBM210;
  SQLText : string;
  
implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM210_3,
  uBM142, uBM210_1, uBM210_2, uBM210_4, uBM210_5, uBM143_0, uBM210_6;

procedure TBM210.btnBarCodePrintCancelClick(Sender: TObject);
begin
  BarCodePrintPanel.Visible := False;

  TopPanel.Enabled := True;
  SearchPanel.Enabled := True;
  FindPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;
end;

procedure TBM210.btnBarCodePrintClick(Sender: TObject);
var
  Send, Str, Str1, Str2 : string;
  n, i, iRow : integer;
  Allow : Boolean;

  xString : AnsiString;
  xPrinterPort, xPrinterBaud : string;
  sGoodsName, sPubName, sBarcode, sBarcodeText, sBizName, sPrice, sPubDate, sQuty : Ansistring;
begin
  BarPrint := TiniFile.Create(ExtractFilePath(ParamStr(0))+'BarScanner.ini');
  xPrinterPort := BarPrint.ReadString('GT800_SECURE','Port','');
  xPrinterBaud := BarPrint.ReadString('GT800_SECURE','Rate','');
  BarPrint.Free;

  try
    if ComPort1.Connected then ComPort1.Close;
    ComPort1.Port := 'COM' + xPrinterPort;
    ComPort1.BaudRate := brCustom;
    Comport1.CustomBaudRate := StrToInt(xPrinterBaud);
    Comport1.DataBits := dbEight;
    Comport1.FlowControl.ControlDTR := dtrEnable;
    Comport1.FlowControl.ControlRTS := rtsEnable;
    Comport1.Parity.Bits := prNone;
    ComPort1.Open;
  except
    ComPort1.Close;
  end;

  with grdBarCodeList do begin
    if not ComPort1.Connected then ComPort1.Open;
    for i := 1 to RowCount-1 do begin
      sGoodsName := Copy(Cells[1, i],1,50);
      sPubName := Cells[2, i];
      sBarcode := Cells[7, i];
      sBarcodeText := '* ' + Cells[7, i] + ' *';
      sPrice := Cells[4, i] + '원';
      sQuty := IntToStr(Ints[5, i]);

      xString := '^XA'
               + '^BY2,2.0^FS'
               + '^SEE:UHANGUL.DAT^FS'
               + '^CW1,E:KFONT3.FNT^CI26^FS'
               + '^FO080,025^A1N,30,30^FD' + sGoodsName + '^FS'
               + '^FO080,065^A1N,26,26^FD' + sPubName + '^FS'
               + '^FO110,100^B3N,N,50,N^FD' + sBarcode + '^FS'
               + '^FO175,160^A0N,30,30^FD' + sBarcodeText + '^FS'
               + '^FO350,200^A1N,35,35^FD' + sPrice + '^FS'
               + '^PQ' + sQuty + ',1,1,Y'
               + '^XZ';
      ComPort1.WriteAnsiStr(xString);
      Sleep(1000);
    end;
    if ComPort1.Connected then ComPort1.Close;
  end;

  btnBarCodePrintCancel.OnClick(Self);
end;

procedure TBM210.btnBizChangeClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, 1]) <> 0 then begin
    for i := 1 to grdMain.RowCount-1 do begin
      if grdMain.Cells[14, i] = '2' then begin
        Application.MessageBox('추가등록에서는 매입처를 변경할 수 없습니다.', '확인', MB_OK);
        edtFindGoods.SetFocus;
        Exit;
      end;
      if grdMain.Cells[14, i] = '3' then begin
        Application.MessageBox('불러오기 전표는 매입처를 변경할 수 없습니다.', '확인', MB_OK);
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

procedure TBM210.btnBuyListClick(Sender: TObject);
begin
  BM210_4 := TBM210_4.Create(Self);
  try
    BM210_4.edtBranchCode.Text := MainForm.UserBranchCode;
    BM210_4.ShowModal;
  finally
    BM210_4.Free;
  end;
end;

procedure TBM210.btnCall1Click(Sender: TObject);
begin
  mnuOrderAppend4.OnClick(Self);
  {
  if MainForm.UserBranchCode = '404' then begin
    mnuOrderAppend4.OnClick(Self);
  end else begin
    mnuExcelAppend1.OnClick(Self);
  end
  }
end;

procedure TBM210.btnCall2Click(Sender: TObject);
begin
  mnuOrderAppend2.OnClick(Self);
end;

procedure TBM210.btnCall3Click(Sender: TObject);
begin
  mnuOrderAppend3.OnClick(Self);
end;

procedure TBM210.btnCancelClick(Sender: TObject);
begin
  if xCancelFlag = 'N' then begin
    if Application.MessageBox('취소하시겠습니까?', '확인', MB_YESNO)= IDNO then begin
      xCancelFlag := 'N';
      Exit;
    end;
  end;

  GridClear(grdFind);
  grdFind.RowCount := 2;
  GridClear(grdOrder);
  grdOrder.RowCount := 2;
  GridClear(grdMain);
  grdMain.RowCount := 2;

  edtFindRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
  edtFindBizName.ReadOnly := False;
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  edtFindChitNo1.ReadOnly := False;
  edtFindChitNo1.Clear;
  edtFindBizCode.ReadOnly := False;
  edtFindChitNo2.Clear;
  edtFindPhone.Clear;
  edtFindFaxNo.Clear;
  edtFindMemo.Clear;
  edtFindGoods.Clear;

  edtSummaryEa.Clear;
  edtSummaryMoney.Clear;
  edtSummaryVat.Clear;
  edtTotalEa.Clear;
  edtTotalMoney.Clear;
  edtTotalVat.Clear;

  edtCallPerson.Clear;
  edtCallMemo.Clear;

  lblBuyList.Caption := '';
  lblBuyRate.Caption := '';
  lblCateName.Caption := '';

  edtFindBizName.SetFocus;
  xCancelFlag := 'N';
end;

procedure TBM210.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM210.btnDataChangeCancelClick(Sender: TObject);
begin
  DataChangePanel.Visible := False;

  TopPanel.Enabled := True;
  SearchPanel.Enabled := True;
  FindPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;
end;

procedure TBM210.btnDataChangeClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  MainPanel.Enabled := True;
  with grdMain do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if chkbxQutyChange.Checked then Floats[9, i] := StrToFloat(edtQutyChange.Text);
      if chkbxRateChange.Checked then Floats[7, i] := StrToFloat(edtRateChange.Text);
      if chkbxBuyDivChange.Checked then begin
        if rbBuyDivKind1.Checked then Cells[6, i] := '위탁';
        if rbBuyDivKind3.Checked then Cells[6, i] := '현매';
      end;
      Floats[8, i] := Floats[7, i] * Floats[5, i] * 0.01;
      Floats[10,i] := Floats[8, i] * Floats[9, i];
    end;
    EndUpdate;
    UpdateSum;
    if Cells[29, RowCount-1] = '0' then begin
      SelectRange(7, 7, 0, 0);
      Row := RowCount-1;
      OnCellChanging(grdMain, Row, 7, Row, 7, Allow);
    end else begin
      SelectRange(8, 8, 0, 0);
      Row := RowCount-1;
      OnCellChanging(grdMain, Row, 8, Row, 8, Allow);
    end;
    SetFocus;
  end;
  btnDataChangeCancel.OnClick(Self);
end;

procedure TBM210.btnFindClick(Sender: TObject);
begin
  BM210_3 := TBM210_3.Create(Self);
  try
    BM210_3.edtBizName.Text := Self.edtFindBizName.Text;
    BM210_3.edtBizCode.Text := Self.edtFindBizCode.Text;
    BM210_3.edtRegDate.Text := Copy(Self.edtFindRegDate.Text,1,4)
                             + Copy(Self.edtFindRegDate.Text,6,2)
                             + Copy(Self.edtFindRegDate.Text,9,2);
    BM210_3.edtBranchCode.Text := MainForm.UserBranchCode;
    BM210_3.ShowModal;
  finally
    if BM210_3.ModalResult = mrOk then begin
      SQLText := 'select chit_date from buy '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and buy_no = ''' + BM210_3.grdBuyList.Cells[0, BM210_3.grdBuyList.Row] + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          Self.edtFindChitNo1.Text := Copy(fieldbyname('chit_date').AsString,1,6);
          Self.edtFindChitNo2.Text := Copy(fieldbyname('chit_date').AsString,8,2);
          ExistBuyDispaly;
        end;
      end;
    end;
    BM210_3.Free;
  end;
end;

procedure TBM210.btnGoodsAppendClick(Sender: TObject);
var
  findExistFlag : string;
  barcode, trans_name : string;
  i : integer;
  codeflag :Tcodeflag;
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
  end else begin
    if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (check_figure(edtFindChitNo1.text)) then begin
      Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
      edtFindChitNo1.SetFocus;
    end;
  end;
  if Length(Trim(edtFindGoods.Text)) = 0 then begin
    Application.MessageBox('검색할 상품을 입력하세요.', '확인', MB_OK);
    edtFindGoods.SetFocus;
  end;

  //--grdMain.RowSelect[grdMain.Row] := False;

  SQLText := 'select g.reg_date, g.goodscode, g.name as goodsname, g.barcode, '
           + '  p.name as pubname, p.pubcode, g.barcode, g.writer, g.price, '
           + '  g.book_or_not, g.oncate1_code, g.oncate2_code '
           + 'from goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and g.use_flag <> ''N'' ';
  //--if Length(edtFindGoods.Text) > 13 then edtFindGoods.Text := copy(edtFindGoods.Text, 1, 13);
  barcode := code_divergence(edtFindGoods.Text, codeflag);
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
  SQLText := SQLText + ' order by g.reg_date desc ';

  try
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1, grdFind do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdFind);
      RowCount := 2;
      if RecordCount = 0 then begin
        Application.MessageBox('검색된 상품이 없습니다.', ddinformation, mb_ok);
        if Application.MessageBox('신간 상품 등록을 하시겠습니까?', '확인', MB_YESNO) = IDYES then begin
          xCheckInput := 'i';
          btnGoodsFind.OnClick(Self);
        end else begin
          edtFindGoods.Clear;
          edtFindGoods.SetFocus;
        end;
        Screen.Cursor := crDefault;
        Exit;
      end;

      xOrderCheck := '0';

      if RecordCount = 1 then begin
        with grdOrder do begin
          for i := 1 to RowCount-1 do begin
            if Cells[6, i] = fieldbyname('goodscode').AsString then begin
              xOrderCheck := '1';
              GoodsAppend(Cells[6, i]);
              SelectRows(i, 1);
              if Trim(SelectedText()) <> '' then begin
                ClearRows(i, 1);
                if RowCount > 2 then begin
                  RemoveSelectedRows;
                  AutoNumberCol(0);
                end;
              end;
            end;
          end;
        end;
        if xOrderCheck = '0' then GoodsAppend(fieldbyname('goodscode').asstring);
      end else if RecordCount > 1 then begin
        findExistFlag := 'N';
        {
        while not EOF do begin

          SQLText := 'select * from buyde '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
          with dm1.OraQuery7 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount > 0  then begin

              with grdOrder do begin
                for i := 1 to RowCount-1 do begin
                  if Cells[6, i] = fieldbyname('goodscode').AsString then begin
                    xOrderCheck := '1';
                    GoodsAppend(Cells[6, i]);
                    SelectRows(i, 1);
                    if Trim(SelectedText()) <> '' then begin
                      ClearRows(i, 1);
                      if RowCount > 2 then begin
                        RemoveSelectedRows;
                        AutoNumberCol(0);
                      end;
                    end;
                  end;
                end;
              end;
              if xOrderCheck = '0' then GoodsAppend(fieldbyname('goodscode').asstring);

              findExistFlag := 'Y';
              Break;
            end;
          end;
          Next;
        end;
        }
        if findExistFlag = 'N' then begin
          GridClear(grdFind);
          First;
          RowCount := RecordCount+1;
          BeginUpdate;
          for i := 1 to RecordCount do begin
            Cells[0, i] := inttostr(i);
            cells[1, i] := fieldbyname('barcode').asstring;
            Cells[2, i] := fieldbyname('goodsname').asstring;
            Cells[3, i] := fieldbyname('pubname').asstring;
            cells[4, i] := fieldbyname('writer').asstring;
            Floats[5,i] := fieldbyname('price').AsCurrency;

            //--stock
            SQLText := 'select sum(commit_ea+sellout_ea+cashbuy_ea) as quty '
                     + 'from stock '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
            with dm1.OraQuery5 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                cells[6, i] := fieldbyname('quty').asstring;
              end else begin
                cells[6, i] := '';
              end;
            end;

            //--last buy date
            SQLText := 'select max(buy_no) as last_reg_date '
                     + 'from buyde '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
            with dm1.OraQuery5 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                cells[7, i] := Copy(fieldbyname('last_reg_date').asstring,1,4) + '-'
                             + Copy(fieldbyname('last_reg_date').asstring,5,2) + '-'
                             + Copy(fieldbyname('last_reg_date').asstring,7,2);
              end else begin
                cells[7, i] := '';
              end;
            end;

            //--Oncate
            SQLText := 'select * from onlinecategory1 '
                     + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                     + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' ';
            with dm1.OraQuery5 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                cells[8, i] := fieldbyname('oncate1_name').asstring;
              end else begin
                cells[8, i] := '';
              end;
            end;
            SQLText := 'select * from onlinecategory2 '
                     + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                     + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                     + '   and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
            with dm1.OraQuery5 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                cells[9, i] := fieldbyname('oncate2_name').asstring;
              end else begin
                cells[9, i] := '';
              end;
            end;

            cells[10,i] := fieldbyname('goodscode').Asstring;
            cells[11,i] := fieldbyname('pubcode').asstring;
            cells[12,i] := fieldbyname('oncate1_code').asstring;
            cells[13,i] := fieldbyname('oncate2_code').asstring;
            cells[14,i] := fieldbyname('book_or_not').asstring;
            Next;
          end;
          EndUpdate;
          SetFocus;
        end;
      end;
    end;
    Screen.Cursor := crDefault;
  except
    Screen.Cursor := crDefault;
    Application.MessageBox('도서 검색을 하던중에 오류가 발생했습니다.' + chr(13) + '시스템 관리자에게 문의 하세요.', dderror, mb_ok);
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM210.btnGoodsFindClick(Sender: TObject);
var
  xFindGoodsCode : string;
begin
  if xCheckInput = 'i' then begin
    xFindGoodsCode := edtFindGoods.Text;
    BM143_0 := TBM143_0.Create(self);
    try
      BM143_0.FormStyle := fsNormal;
      BM143_0.Visible := False;
      BM143_0.InputKind := 'BuyNew';
      BM143_0.CopyGoodsCode := xFindGoodsCode;
      BM143_0.ShowModal;
    finally
      xFindGoodsCode := BM143_0.edtBarcode.Text;
      BM143_0.free;
    end;
    if xFindGoodsCode <> '' then begin
      xCheckInput := '';
      edtFindGoods.Text := xFindGoodsCode;
      btnGoodsAppend.OnClick(Self);
      Exit;
    end;
  end else begin
    BM142 := TBM142.Create(self);
    try
      BM142.FormStyle := fsNormal;
      BM142.Visible := False;
      BM142.showmodal;
    finally
      BM142.free;
    end;
  end;
  xCheckInput := '';
  edtFindGoods.Clear;
  edtFindGoods.SetFocus;
end;

procedure TBM210.btnRegistClick(Sender: TObject);
var
  i : integer;
  xChitNo, NewBuyNo, xBuyDiv_Flag : string;
  commit_tea, commit_tmoney, commit_ttax : Extended;
  sellout_tea, sellout_tmoney, sellout_ttax : Extended;
  cashbuy_tea, cashbuy_tmoney, cashbuy_ttax : Extended;
begin
  if (Length(Trim(edtFindBizCode.Text)) = 0) or (Length(Trim(edtFindBizName.Text)) = 0) then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end;
  if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (Check_Figure(edtFindChitNo1.Text)) then begin
    Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end;

  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 매입내역이 없습니다.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;
  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      if Cells[6, i] = '' then begin
        Application.MessageBox(PChar(''''+IntToStr(i)+'''번째 매입구분을 선택하세요.'), '확인', MB_OK);
        SelectRange(6, 6, i, i);
        Exit;
      end;
      if Cells[7, i] = '' then begin
        Application.MessageBox(PChar(''''+IntToStr(i)+'''번째 매입률을 입력하세요.'), '확인', MB_OK);
        SelectRange(7, 7, i, i);
        Exit;
      end;
      if Cells[8, i] = '' then begin
        Application.MessageBox(PChar(''''+IntToStr(i)+'''번째 매입단가를 입력하세요.'), '확인', MB_OK);
        SelectRange(8, 8, i, i);
        Exit;
      end;
      if Cells[9, i] = '' then begin
        Application.MessageBox(PChar(''''+IntToStr(i)+'''번째 수량을 입력하세요.'), '확인', MB_OK);
        SelectRange(9, 9, i, i);
        Exit;
      end;
    end;
  end;

  Screen.Cursor := crSQLWait;

  //--buy_no check
  //--오픈 전 매입중심으로 전표번호 자동증가
  SQLText := 'select count(buy_no) as buy_cnt '
           + 'from buy '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and reg_date = ''' + iRegDate + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if fieldbyname('buy_cnt').asInteger = 0 then begin
      edtFindChitNo2.Text := '001';
    end else begin
      SQLText := 'select max(substr(chit_date,8,3)) as max_cnt '
               + 'from buy '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and reg_date = ''' + iRegDate + ''' '
               + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        edtFindChitNo2.Text := Format('%3.3d',[fieldbyname('max_cnt').asInteger+1]);
      end;
      //==edtFindChitNo2.Text := Format('%3.3d',[fieldbyname('buy_cnt').asInteger+1]);
    end;
  end;

  if Length(Trim(edtFindChitNo1.Text)) <> 0 then begin
    xChitNo := Trim(edtFindChitNo1.Text) + '-' + Trim(edtFindChitNo2.Text);
  end else begin
    xChitNo := Trim(edtFindChitNo1.Text);
  end;

  SQLText := 'select buy_no from buy '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and reg_date = ''' + iRegDate + ''' '
           + '   and chit_date = ''' + xChitNo + ''' '
           + '   and bizcode = ''' + edtFindBizCode.Text + ''' ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  if dm1.OraQuery1.RecordCount > 0 then begin
    xBuyNo := dm1.OraQuery1.FieldByName('buy_no').AsString;
  end else begin
    xBuyNo := '';
  end;

  if xBuyNo <> '' then begin
    if Application.MessageBox('이미 등록된 자료가 존재합니다'+#13+#13+
                              '수정(추가)등록이면 ''확인''를 선택하고,'+#13+#13+
                              '신규등록이면 ''취소''를 선택한 후 전표일자를 변경하세요.',
                              '확인', MB_OKCANCEL)= IDCANCEL then begin
      Screen.Cursor := crDefault;
      xBizChangeFlag := 'Y';
      edtFindChitNo2.ReadOnly := False;
      edtFindChitNo2.SetFocus;
      Exit;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    if xBuyNo <> '' then begin
      SQLText := 'delete from buyde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and buy_no = ''' + xBuyNo + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'delete from buy '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and buy_no = ''' + xBuyNo + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;

    commit_tea := 0;  commit_tmoney := 0;  commit_ttax := 0;
    sellout_tea := 0; sellout_tmoney := 0; sellout_ttax := 0;
    cashbuy_tea := 0; cashbuy_tmoney := 0; cashbuy_ttax := 0;

    with grdMain, dm1.OraQuery1 do begin
      for i := 1 to RowCount-1 do begin
        if Cells[6, i] = '위탁' then begin
          commit_tea := commit_tea + StrToFloat(Remove_Comma(Cells[9, i]));
          commit_tmoney := commit_tmoney + StrToFloat(Remove_Comma(Cells[10, i]));
          commit_ttax := commit_ttax + StrToFloat(Remove_Comma(Cells[11, i]));
        end else if Cells[6, i] = '매절' then begin
          sellout_tea := sellout_tea + StrToFloat(Remove_Comma(Cells[9, i]));
          sellout_tmoney := sellout_tmoney + StrToFloat(Remove_Comma(Cells[10, i]));
          sellout_ttax := sellout_ttax + StrToFloat(Remove_Comma(Cells[11, i]));
        end else if Cells[6,i] = '현매' then begin
          cashbuy_tea := cashbuy_tea + StrToFloat(Remove_Comma(Cells[9, i]));
          cashbuy_tmoney := cashbuy_tmoney + StrToFloat(Remove_Comma(Cells[10, i]));
          cashbuy_ttax := cashbuy_ttax + StrToFloat(Remove_Comma(Cells[11, i]));
        end;
      end;

      if xBuyNo = '' then begin
        NewBuyNo := iRegDate;
        SQLText := 'select max(buy_no) as max_no from buy '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and buy_no like ''' + NewBuyNo + '%''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if (dm1.OraQuery8.RecordCount = 0) or
           (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
          NewBuyNo := NewBuyNo + '0001';
        end else begin
          NewBuyNo := Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 1, 8);
          NewBuyNo := NewBuyNo + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
        end;
      end else begin
        NewBuyNo := xBuyNo;
      end;

      //--Buy Insert
      SQLText := 'insert into buy (branchcode, buy_no, reg_date, chit_date, '
               + '  bizcode, commit_tea, commit_tmoney, commit_ttax, sellout_tea, '
               + '  sellout_tmoney, sellout_ttax, cashbuy_tea, cashbuy_tmoney, '
               + '  cashbuy_ttax, call_person, call_memo, emp_no) '
               + ' values ('
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + NewBuyNo + ''', '
               + ' ''' + iRegDate + ''', '
               + ' ''' + xChitNo + ''', '
               + ' ''' + edtFindBizCode.Text + ''', '
               + '   ' + FloatToStr(commit_tea) + ', '
               + '   ' + FloatToStr(commit_tmoney) + ', '
               + '   ' + FloatToStr(commit_ttax) + ', '
               + '   ' + FloatToStr(sellout_tea) + ', '
               + '   ' + FloatToStr(sellout_tmoney) + ', '
               + '   ' + FloatToStr(sellout_ttax) + ', '
               + '   ' + FloatToStr(cashbuy_tea) + ', '
               + '   ' + FloatToStr(cashbuy_tmoney) + ', '
               + '   ' + FloatToStr(cashbuy_ttax) + ', '
               + ' ''' + edtCallPerson.Text + ''', '
               + ' ''' + edtCallMemo.Text + ''', '
               + ' ''' + MainForm.UserCode + ''')';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-1 do begin
        xBuyDiv_Flag := '1';
        if (Cells[6, i] = '현매') then xBuyDiv_Flag := '3';

        //--BuyDe Insert
        SQLText := 'insert into buyde (branchcode, buy_no, goods_index, '
                 + '  goodscode, goods_price, buy_rate, buy_cost, '
                 + '  buy_ea, buy_money, buydiv_flag, buy_tax) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + NewBuyNo + ''', '
                 + '   ' + IntToStr(i) + ', '
                 + ' ''' + Cells[12, i] + ''', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + '   ' + IntToStr(Round(Floats[7, i])) + ', '
                 + '   ' + FloatToStr(Floats[8, i]) + ', '
                 + '   ' + FloatToStr(Floats[9, i]) + ', '
                 + '   ' + FloatToStr(Floats[10, i]) + ', '
                 + ' ''' + xBuyDiv_Flag + ''', '
                 + '   ' + FloatToStr(Floats[11, i]) + ')';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--ClientOrder Update
        {
        SQLText := 'select * from client_orderde '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and (goodscode = ''' + Cells[12, i] + ''' '
                 + '   or  barcode = ''' + Cells[24, i] + ''') '
                 + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
                 + '  and buy_date is null ';
        with dm1.OraQuery5 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if dm1.OraQuery5.recordcount > 0 then begin
          SQLText:= 'update client_orderde set '
                   + '  buy_date = ''' + iRegDate + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and (goodscode = ''' + Cells[12, i] + ''' '
                   + '   or  barcode = ''' + Cells[24, i] + ''') '
                   + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
                   + '  and buy_date is null ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
        }
      end;
    end;
    dm1.OraSession1.Commit;
    //--Application.MessageBox('매입이 정상적으로 저장되었습니다.', '확인', MB_OK);
    Application.MessageBox(
      PChar('매입처명 : ' + edtFindBizName.Text + #13 + #13 +
            '매입일자 : ' + edtFindRegDate.Text + #13 + #13 +
            '전표번호 : ' + Copy(NewBuyNo, 1, 8) + ' - ' + Copy(NewBuyNo, 9, 4) + #13 + #13 +
            '매입금액 : ( ' + edtTotalEa.Text + ' 권) ' + edtTotalMoney.Text + ' 원 '#13 + #13 +
            '매입이 정상등록 되었습니다.'), '확인', MB_OK);
    xCancelFlag := 'Y';
    btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('매입 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM210.chkbxBuyDivChangeClick(Sender: TObject);
begin
  if chkbxBuyDivChange.Checked then begin
    gbBuyDivKind.Enabled := True;
  end else begin
    gbBuyDivKind.Enabled := False;
    rbBuyDivKind1.Checked := False;
    rbBuyDivKind3.Checked := False;
  end;
end;

procedure TBM210.chkbxQutyChangeClick(Sender: TObject);
begin
  if chkbxQutyChange.Checked then begin
    edtQutyChange.ReadOnly := False;
    edtQutyChange.SetFocus;
  end else begin
    edtQutyChange.ReadOnly := True;
    edtQutyChange.Clear;
  end;
end;

procedure TBM210.chkbxRateChangeClick(Sender: TObject);
begin
  if chkbxRateChange.Checked then begin
    edtRateChange.ReadOnly := False;
    edtRateChange.SetFocus;
  end else begin
    edtRateChange.ReadOnly := True;
    edtRateChange.Clear;
  end;
end;

procedure TBM210.edtFindBizCodeEnter(Sender: TObject);
begin
  if edtFindBizName.ReadOnly = False then begin
    edtFindBizName.SetFocus;
  end else begin
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM210.edtFindBizNameEnter(Sender: TObject);
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    edtFindBizName.Modified := True;
    edtFindBizName.ReadOnly := False;
    edtFindBizName.Clear;
    edtFindBizCode.Clear;
    edtFindChitNo1.ReadOnly := False;
    edtFindChitNo1.Clear;
    edtFindChitNo2.ReadOnly := False;
    edtFindChitNo2.Clear;
    edtFindBizName.SetFocus;
    xBizChangeFlag := 'N';
  end else begin
    if edtFindBizName.ReadOnly = False then begin
      edtFindBizName.Modified := True;
      edtFindBizName.ReadOnly := False;
      edtFindBizName.Clear;
      edtFindBizCode.Clear;
      edtFindChitNo1.ReadOnly := False;
      edtFindChitNo1.Clear;
      edtFindChitNo2.ReadOnly := False;
      edtFindChitNo2.Clear;
      edtFindBizName.SetFocus;
    end else begin
      edtFindGoods.SetFocus;
    end;
    xBizChangeFlag := 'Y';
  end;
end;

procedure TBM210.edtFindBizNameExit(Sender: TObject);
var
  OrderDate : string;
  i : integer;
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;

  SQLText := 'select * from biz where bizcode = ''' + Trim(edtFindBizCode.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      SQLText := 'select * from bizde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
      with dm1.OraQuery9 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtFindPhone.Text := Trim(FieldByName('tel1').AsString);
          if FieldByName('tel2').AsString <> '' then begin
            edtFindPhone.Text := edtFindPhone.Text + ',' + Trim(FieldByName('tel2').AsString);
          end;
          edtFindFaxNo.Text := Trim(FieldByName('fax').AsString);
          edtFindMemo.Clear;
          if FieldByName('direct_flag').AsString = '1' then edtFindMemo.Text := edtFindMemo.Text + '직거래';
          if FieldByName('limit_money').AsInteger > 0 then begin
            if Length(edtFindMemo.Text) > 0 then edtFindMemo.Text := edtFindMemo.Text + ' , ';
            edtFindMemo.Text := edtFindMemo.Text + '한도';
          end;
          if FieldByName('purchase_flag').AsString = '1' then begin
            if Length(edtFindMemo.Text) > 0 then edtFindMemo.Text := edtFindMemo.Text + ' , ';
            edtFindMemo.Text := edtFindMemo.Text + '현매';
          end;
          if Length(edtFindMemo.Text) > 0 then edtFindMemo.Text := edtFindMemo.Text + ' 매입처';
          iBuyRate := fieldbyname('buy_rate').AsCurrency;
        end else begin
          iBuyRate := 70;
          Application.MessageBox('거래처의 기본정보는 있으나 지점정보가 없습니다.' + #13 + #13 + '거래처관리에서 지점정보를 등록하세요.', '확인', MB_OK);
        end;
      end;
      lblBuyRate.Caption := '대표매입율 : ' + CurrToStr(iBuyRate) + '%';

      //--Order Search
      SQLText := 'select Max(Order_date) order_date '
               + 'from orders '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and orderstate_flag = ''4'' '
               + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery3.fieldbyname('order_date').asstring <> '' then begin
        OrderDate := dm1.OraQuery3.fieldbyname('order_date').asstring;
        SQLText := 'select p.name as pubname, p.pubcode, g.name as goodsname, o.goodscode, '
                 + '  o.buydiv_flag, o.buy_rate, o.special_flag, o.goods_ea, o.instock_ea '
                 + 'from orders o, goods g, pub p '
                 + 'where g.pubcode = p.pubcode '
                 + '  and o.goodscode = g.goodscode '
                 + '  and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and o.order_date = ''' + OrderDate + ''' '
                 + '  and o.bizcode = ''' + edtFindBizCode.Text + ''' '
                 + '  and o.orderstate_flag = ''4'' '
                 + 'order by goodsname ';
        with grdOrder, dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount > 0 then begin
            GridClear(grdOrder);
            RowCount := RecordCount+1;
            BeginUpdate;
            for i:=1 to RecordCount do begin
              Cells[0, i] := inttostr(i);
              Cells[1, i] := fieldbyname('goodsname').asstring;
              Cells[2, i] := fieldbyname('pubname').asstring;
              floats[3,i] := fieldbyname('goods_ea').AsCurrency - fieldbyname('instock_ea').ascurrency;
              Cells[6, i] := fieldbyname('goodscode').asstring;
              Cells[7, i] := fieldbyname('buydiv_flag').asstring;
              Cells[8, i] := fieldbyname('special_flag').asstring;
              Cells[9, i] := fieldbyname('instock_ea').asstring;
              cells[10,i] := fieldbyname('buy_rate').asstring;
              Next;
            end;
            EndUpdate;
          end;
        end;
      end else begin
        GridClear(grdOrder);
        grdOrder.RowCount := 2;
      end;
    end;
  end;
end;

procedure TBM210.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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
            Self.edtFindBizName.Text := BizFind1.txtSelectName;
            Self.edtFindBizCode.Text := BizFind1.txtSelectCode;
            Self.edtFindBizName.Modified := True;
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

procedure TBM210.edtFindChitNo1Enter(Sender: TObject);
begin
  if edtFindChitNo1.ReadOnly = False then begin
    edtFindChitNo1.SetFocus;
  end else begin
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM210.edtFindChitNo1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
      edtFindChitNo1.Text := FormatDateTime('yymmdd', now());
    end;
    SQLText := 'select count(buy_no) as buy_cnt '
             + 'from buy '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and reg_date = ''' + iRegDate + ''' '
             + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if fieldbyname('buy_cnt').asInteger = 0 then begin
        edtFindChitNo2.Text := '001';
      end else begin
        SQLText := 'select max(substr(chit_date,8,3)) as max_cnt '
                 + 'from buy '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and reg_date = ''' + iRegDate + ''' '
                 + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          edtFindChitNo2.Text := Format('%3.3d',[fieldbyname('max_cnt').asInteger+1]);
        end;
        //==edtFindChitNo2.Text := Format('%3.3d',[fieldbyname('buy_cnt').asInteger+1]);
      end;
    end;
    edtFindChitNo2.SetFocus;
  end;
end;

procedure TBM210.edtFindChitNo2Enter(Sender: TObject);
begin
  if edtFindChitNo2.ReadOnly = False then begin
    edtFindChitNo2.SetFocus;
  end else begin
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM210.edtFindChitNo2Exit(Sender: TObject);
begin
  if xBizChangeFlag = 'N' then begin
    ExistBuyDispaly;
  end;
  edtFindBizName.ReadOnly := True;
  edtFindChitNo1.ReadOnly := True;
  edtFindChitNo2.ReadOnly := True;
  xBizChangeFlag := 'N';
end;

procedure TBM210.edtFindChitNo2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM210.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM210.ExistBuyDispaly;
var
  i : integer;
  xChitNo, xTempString : string;
begin
  if (edtFindChitNo2.Text <> '') then
    xChitNo := trim(edtFindChitNo1.Text) + '-' + trim(edtFindChitNo2.Text)
  else begin
    xChitNo := trim(edtFindChitNo1.Text);
  end;
  xBuyNo := '';

  //--BuyDe Exists Display
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  SQLText := 'select g.name as goodsname, g.writer, p.name as pubname, '
           + '  g.book_or_not, g.oncate1_code, g.oncate2_code, '
           + '  bd.goods_price as price, bd.buydiv_flag, bd.buy_rate, bd.goods_index, '
           + '  bd.buy_cost, bd.buy_ea, bd.buy_money, bd.buy_tax, bd.goodscode, '
           + '  p.pubcode, b.bizcode, g.barcode, b.call_person, b.call_memo, b.buy_no, '
           + '  o1.oncate1_name, o2.oncate2_name '
           + 'from buy b, buyde bd, goods g, pub p, onlinecategory1 o1, onlinecategory2 o2 '
           + 'where b.branchcode = bd.branchcode '
           + '  and bd.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and b.buy_no = bd.buy_no '
           + '  and g.book_or_not = o1.oncate_kind '
           + '  and g.oncate1_code = o1.oncate1_code '
           + '  and g.book_or_not = o2.oncate_kind '
           + '  and g.oncate1_code = o2.oncate1_code '
           + '  and g.oncate2_code = o2.oncate2_code '
           //+ '  and g.book_or_not = o3.book_or_not '
           //+ '  and g.oncate1_code = o3.oncate1_code '
           //+ '  and g.oncate2_code = o3.oncate2_code '
           //+ '  and g.oncate3_code = o3.oncate3_code '
           + '  and b.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and b.bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and b.reg_date = ''' + iRegDate + ''' '
           + '  and b.chit_date = ''' + xChitNo + ''' ';
  with dm1.OraQuery8, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    SumRow := 0;
    if RecordCount > 0 then  begin
      xBuyNo := fieldbyname('buy_no').AsString;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        AddButton(0, i, 32, 19, '삭제', haCenter, vaCenter);
        Cells[1, i] := IntToStr(i);
        Cells[2, i] := fieldbyname('goodsname').asstring;
        Cells[3, i] := fieldbyname('pubname').asstring;
        Cells[4, i] := fieldbyname('writer').asstring;
        Floats[5,i] := fieldbyname('price').AsCurrency;
        case StrToInt(fieldbyname('buydiv_flag').asstring) of
          1 : Cells[6, i] := '위탁';
          2 : Cells[6, i] := '매절';
          3 : Cells[6, i] := '현매';
        end;
        Floats[7, i] := fieldbyname('buy_rate').AsCurrency;
        Floats[8, i] := fieldbyname('buy_cost').AsCurrency;
        Floats[9, i] := fieldbyname('buy_ea').AsCurrency;
        Floats[10,i] := fieldbyname('buy_money').AsCurrency;
        Floats[11,i] := fieldbyname('buy_tax').AsCurrency;

        Cells[12, i] := fieldbyname('goodscode').asstring;
        Cells[13, i] := fieldbyname('pubcode').asstring;
        Cells[14, i] := '2';
        Cells[21, i] := fieldbyname('oncate1_name').asstring;
        Cells[22, i] := fieldbyname('oncate2_name').asstring;
        Cells[23, i] := fieldbyname('bizcode').asstring;
        Cells[24, i] := fieldbyname('barcode').asstring;
        //Cells[25, i] := fieldbyname('oncate3_name').asstring;
        //Cells[26, i] := fieldbyname('oncate1_code').asstring;
        //Cells[27, i] := fieldbyname('oncate2_code').asstring;
        //Cells[28, i] := fieldbyname('oncate3_code').asstring;
        Cells[29, i] := fieldbyname('book_or_not').asstring;

        xTempString := '';
        SQLText := 'select z.name as bizname, to_date(b.reg_date,''yyyy-mm-dd'') as reg_date, '
                 + '  decode(bd.buydiv_flag, ''1'', ''위탁'', ''현매'') as buydiv_text, bd.buy_rate '
                 + 'from buy b, buyde bd, biz z '
                 + 'where b.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and b.branchcode = bd.branchcode '
                 + '  and b.buy_no = bd.buy_no '
                 + '  and b.bizcode = z.bizcode '
                 + '  and bd.goodscode = ''' + fieldbyname('goodscode').asstring + ''' '
                 + '  and b.bizcode <> ''' + edtFindBizCode.Text + ''' '
                 + '  and b.reg_date <> ''' + iRegDate + ''' '
                 + '  and b.chit_date <> ''' + xChitNo + ''' '
                 + 'order by bd.buy_no desc, bd.goods_index ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          First;
          if RecordCount <> 0 then begin
            xTempString := '최종매입 : '
                         + FieldByName('bizname').AsString + '  '
                         + FieldByName('reg_date').AsString + '  '
                         + FieldByName('buydiv_text').AsString + '  '
                         + FieldByName('buy_rate').AsString + '(%) ';
          end;
        end;
        Cells[30, i] := xTempString;

        SumRow := i;
        Next;
      end;
      EndUpdate;
      edtCallPerson.Text := fieldbyname('call_person').asstring;
      edtCallMemo.Text := StringReplace(fieldbyname('call_memo').asstring, #10#10, #13, [rfReplaceAll]);

      UpdateSum;
      SelectRange(7, 7, SumRow, SumRow);
    end else begin
      GridClear(grdFind);
      grdFind.RowCount := 2;
      GridClear(grdMain);
      grdMain.RowCount := 2;

      edtSummaryEa.Clear;
      edtSummaryMoney.Clear;
      edtSummaryVat.Clear;
      edtTotalEa.Clear;
      edtTotalMoney.Clear;
      edtTotalVat.Clear;
      edtCallPerson.Clear;

      edtCallMemo.Clear;
      edtFindGoods.Clear;
      edtFindGoods.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM210.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM210.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      if Application.MessageBox('자료가 남아있습니다.'+#13+#13+'닫기를 원하시면  확인 버튼을 누르십시요.', '확인', MB_OKCANCEL) = IDOK then begin
        CanClose := True;
      end else begin
        CanClose := False;
        edtFindGoods.SetFocus;
      end;
    end;
  end;
end;

procedure TBM210.FormCreate(Sender: TObject);
begin
  edtFindRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());

  grdMain.HideColumns(12, 30);
  grdFind.HideColumns(10, 15);
  grdOrder.HideColumns(4, 10);

  DataChangePanel.Visible := False;
end;

procedure TBM210.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
    VK_F12 : mnuOrderAppend3.OnClick(Self);
    VK_F11 : mnuOrderAppend2.OnClick(Self);
    VK_F10 : mnuOrderAppend4.OnClick(Self);  //--mnuExcelAppend1.OnClick(Self);
  end;
end;

procedure TBM210.FormShow(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  edtFindChitNo1.Clear;
  edtFindChitNo2.Clear;

  iRegDate := Copy(edtFindRegDate.Text,1,4) + Copy(edtFindRegDate.Text,6,2) + Copy(edtFindRegDate.Text,9,2);

  lblBuyList.Caption := '';
  lblBuyRate.Caption := '';
  lblCateName.Caption := '';
  xBizFindCheck := 'N';
  xCancelFlag := 'N';
  xBizChangeFlag := 'N';

  edtFindBizName.SetFocus;
end;

procedure TBM210.GoodsAppend(xGoodsCode: string);
var
  i : integer;
  iiBuyRate : Currency;
  Allow : Boolean;
  tmpCost : Extended;
const
  MathRoundMode: Word = $1B32;
begin
  screen.Cursor := crSQLWait;
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.pubcode, '
           + '  p.name as pubname, g.writer, g.price, g.book_or_not, '
           + '  o1.oncate1_code, o1.oncate1_name, o2.oncate2_code, o2.oncate2_name '
           + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2 '
           + 'where g.goodscode = ''' + xGoodsCode + ''' '
           + '  and p.pubcode = g.pubcode '
           + '  and g.book_or_not = o1.oncate_kind(+) '
           + '  and g.oncate1_code = o1.oncate1_code(+) '
           + '  and g.book_or_not = o2.oncate_kind(+) '
           + '  and g.oncate1_code = o2.oncate1_code(+) '
           + '  and g.oncate2_code = o2.oncate2_code(+) ';
  with dm1.OraQuery6, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      for i := 1 to RowCount-1 do begin
        if (FieldByName('goodscode').asstring = Cells[12, i]) then begin
          {
          if (Application.MessageBox(PChar('''' + FieldByName('goodsname').AsString
             + '''와 같은 상품이 매입목록에 있습니다.'+#13+#13
             +'그래도 추가 하시겠습니까?'), '확인', MB_YESNO) = ID_NO) then begin
            Row := i;
            SetFocus;
            Screen.Cursor := crdefault;
            Exit;
          end;
          }

          BeginUpdate;
          Floats[9, i] := Floats[9, i] + 1;
          Floats[10,i] := floats[8, i] * Floats[9, i];
          EndUpdate;

          UpdateSum;

          SelectRange(9, 9, 1, 1);
          Row := i;
          //--RowSelect[Row] := True;

          edtFindGoods.Clear;
          edtFindGoods.SetFocus;
          Exit;
        end;
      end;

      lblBuyList.Caption := '';
      SQLText := 'select z.name as bizname, to_date(b.reg_date,''yyyy-mm-dd'') as reg_date, '
               + '  decode(bd.buydiv_flag, ''1'', ''위탁'', ''2'', ''현매'', ''3'', ''매절'') as buydiv_text, bd.buy_rate '
               + 'from buy b, buyde bd, biz z '
               + 'where b.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and b.branchcode = bd.branchcode '
               + '  and b.buy_no = bd.buy_no '
               + '  and b.bizcode = z.bizcode '
               + '  and bd.goodscode = ''' + xGoodsCode + ''' '
               + 'order by bd.buy_no desc, bd.goods_index ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        First;
        if RecordCount <> 0 then begin
          lblBuyList.Caption := '최종매입 : '
                              + FieldByName('bizname').AsString + '  '
                              + FieldByName('reg_date').AsString + '  '
                              + FieldByName('buydiv_text').AsString + '  '
                              + FieldByName('buy_rate').AsString + '(%) ';
        end;
      end;

      lblCateName.Caption := FieldByName('oncate1_name').asstring + ' -> '
                           + FieldByName('oncate2_name').asstring;

      SQLText := 'select bd.buy_no, bd.goodscode, bd.buy_rate '
               + 'from buy b, buyde bd '
               + 'where b.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and b.bizcode = ''' + edtFindBizCode.Text + ''' '
               + '  and bd.branchcode = b.branchcode '
               + '  and bd.buy_no = b.buy_no '
               + '  and bd.goodscode = ''' + xGoodsCode + ''' '
               + 'order by buy_no desc ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery7.RecordCount <> 0 then begin
        iiBuyRate := dm1.OraQuery7.fieldbyname('buy_rate').AsCurrency;
      end else begin
        SQLText := 'select bd.buy_rate '
                 + 'from biz b, bizde bd '
                 + 'where b.bizcode = bd.bizcode '
                 + '  and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and b.bizcode = ''' + edtFindBizCode.Text + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if dm1.OraQuery8.RecordCount <> 0 then begin
          iiBuyRate := dm1.OraQuery8.fieldbyname('buy_rate').AsCurrency;
        end else begin
          iiBuyRate := iBuyRate;
        end;
      end;

      if (Cells[1, 1] = '') then begin
        RowCount := RowCount;
      end else begin
        Rowcount := RowCount+1;
      end;

      BeginUpdate;
      AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
      Cells[1, RowCount-1] := IntToStr(RowCount-1);
      Cells[2, RowCount-1] := dm1.OraQuery6.fieldbyname('goodsname').asstring;
      Cells[3, RowCount-1] := dm1.OraQuery6.fieldbyname('pubname').asstring;
      Cells[4, RowCount-1] := dm1.OraQuery6.fieldbyname('writer').asstring;
      Floats[5,RowCount-1] := dm1.OraQuery6.fieldbyname('price').AsCurrency;
      if (RowCount-1) = 1 then begin
        Cells[6, RowCount-1] := '위탁';
      end else begin
        Cells[6, RowCount-1] := Cells[6, RowCount-2];
      end;
      Floats[7, RowCount-1] := iiBuyRate;
      Floats[8, RowCount-1] := Floats[5, RowCount-1] * Floats[7, RowCount-1] * 0.01;

      if (edtFindBizCode.Text = '16467') or (edtFindBizCode.Text = '16989') or (edtFindBizCode.Text = '17025') or
         (edtFindBizCode.Text = '17119') or (edtFindBizCode.Text = '17330') or (edtFindBizCode.Text = '17362') or
         (edtFindBizCode.Text = '17371') or (edtFindBizCode.Text = '17391') or (edtFindBizCode.Text = '17393') or
         (edtFindBizCode.Text = '17827') or (edtFindBizCode.Text = '17830') or (edtFindBizCode.Text = '17864') or
         (edtFindBizCode.Text = '17409') or (edtFindBizCode.Text = '17710') then begin
        //--20240112까지 (올림)}
        {
        Set8087CW(MathRoundMode);
        tmpCost := Floats[8, RowCount-1];
        Floats[8, RowCount-1] := Round(tmpCost / 10) * 10;
        Set8087CW(Default8087CW);
        }
        //--2024.01.13부터 . 버림
        Floats[8, RowCount-1] := Trunc(Floats[8, RowCount-1] / 10) * 10;
      end;

      Floats[9, RowCount-1] := 1;
      Floats[10,RowCount-1] := Floats[8, RowCount-1] * Floats[9, RowCount-1];
      Floats[11,RowCount-1] := 0;

      Cells[12, RowCount-1] := dm1.OraQuery6.fieldbyname('goodscode').asstring;
      Cells[13, RowCount-1] := dm1.OraQuery6.fieldbyname('pubcode').asstring;
      Cells[14, RowCount-1] := '0';
      Cells[21, RowCount-1] := FieldByName('oncate1_name').asstring;
      Cells[22, RowCount-1] := FieldByName('oncate2_name').asstring;
      Cells[23, RowCount-1] := edtFindBizCode.Text;  //--dm1.OraQuery7.fieldbyname('bizcode').asstring;
      Cells[24, RowCount-1] := dm1.OraQuery6.fieldbyname('barcode').asstring;
      Cells[29, RowCount-1] := FieldByName('book_or_not').asstring;
      Cells[30, RowCount-1] := lblBuyList.Caption;

      RowSelect[Row] := True;

      EndUpdate;

      UpdateSum;

      if Cells[29, RowCount-1] = '1' then begin
        SelectRange(9, 9, 0, 0);
        Row := RowCount-1;
        OnCellChanging(grdMain, Row, 9, Row, 8, Allow);
        edtFindGoods.Clear;
        edtFindGoods.SetFocus;
      end else begin
        SelectRange(7, 7, 0, 0);
        Row := RowCount-1;
        OnCellChanging(grdMain, Row, 7, Row, 7, Allow);
        SetFocus;
      end;
    end;
  end;
  screen.Cursor := crDefault;
end;

procedure TBM210.grdBarCodeListCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [5, 6]) and ((ARow > 0) and (ARow <= grdBarCodeList.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM210.grdBarCodeListClickCell(Sender: TObject; ARow, ACol: Integer);
var
  i : integer;
  Allow : Boolean;
begin
  if (ARow = 0) and (ACol = 6) then begin

  if BarCodeAllCheck = True then begin
    with grdBarCodeList do begin
      BeginUpdate;
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(6, i, Allow);
        if Allow then SetCheckBoxState(6, i, False);
      end;
      EndUpdate;
    end;
    BarCodeAllCheck := False;
  end else begin
    with grdBarCodeList do begin
      BeginUpdate;
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(6, i, Allow);
        if not Allow then SetCheckBoxState(6, i, True);
      end;
      EndUpdate;
    end;
    BarCodeAllCheck := True;
  end;
  end;
end;

procedure TBM210.grdBarCodeListGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ACol in [0, 6]) and (ARow > 0) then HAlign := taCenter;
  if (Acol in [4, 5]) and (ARow > 0) then HAlign := taRightjustify;
end;

procedure TBM210.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM210.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM210.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taCenter;
end;

procedure TBM210.grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
var
  i : integer;
begin
  if Trim(grdFind.SelectedText()) <> '' then begin
    xOrderCheck := '0';
    for i := 1 to grdOrder.RowCount-1 do begin
      if grdOrder.Cells[6, i] = grdFind.Cells[10, ARow] then begin
        xOrderCheck := '1';
        GoodsAppend(grdOrder.Cells[6, i]);
        grdOrder.SelectRows(i, 1);
        if Trim(grdOrder.SelectedText()) <> '' then begin
          grdOrder.ClearRows(i, 1);
          if grdOrder.RowCount > 2 then begin
            grdOrder.RemoveSelectedRows;
            grdOrder.AutoNumberCol(0);
          end;
        end;
      end;
    end;
    if xOrderCheck = '0' then GoodsAppend(grdFind.Cells[10, ARow]);
    grdFind.ClearRows(ARow, 1);
    if grdFind.RowCount > 2 then begin
      grdFind.RemoveSelectedRows;
      grdFind.AutoNumberCol(0);
    end;
  end;
end;

procedure TBM210.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 6, 7]) then hAlign := taCenter;
  if (ARow > 0) and (ACol = 5) then hAlign := taRightJustify;
end;

procedure TBM210.grdFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdFind.OnDblClickCell(Self, grdFind.Row, grdFind.Col);
  end;
end;

procedure TBM210.grdOrderBranchStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM210.grdOrderDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  with grdOrder do begin
    if Trim(SelectedText()) <> '' then begin
      xOrderCheck := '1';
      GoodsAppend(Cells[6, aRow]);
      ClearRows(aRow, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(0);
      end;
    end;
  end;
end;

procedure TBM210.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then hAlign := taRightJustify;
end;

procedure TBM210.grdOrderKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key:=#0;
    grdOrder.OnDblClickCell(Self, grdOrder.Row, grdOrder.Col);
  end;
end;

procedure TBM210.LMDButton1Click(Sender: TObject);
var
  i : integer;
begin
  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('바코드를 발행할 매입내역이 없습니다.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;

  TopPanel.Enabled := False;
  SearchPanel.Enabled := False;
  FindPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  BarCodeAllCheck := False;

  BarCodePrintPanel.Top := 132;
  BarCodePrintPanel.Left := 107;
  BarCodePrintPanel.Visible := True;

  GridClear(grdBarCodeList);
  with grdBarCodeList do begin
    RowCount := grdMain.RowCount;
    BeginUpdate;
    for i := 1 to grdMain.RowCount-1 do begin
      Cells[0, i] := grdMain.Cells[1, i];
      Cells[1, i] := grdMain.Cells[2, i];
      Cells[2, i] := grdMain.Cells[3, i];
      Cells[3, i] := grdMain.Cells[4, i];
      Cells[4, i] := grdMain.Cells[5, i];
      Floats[5,i] := grdMain.Floats[9,i];
      AddCheckBox(6, i, False, False);
      Cells[7, i] := grdMain.Cells[12,i];
    end;
    EndUpdate;
    SetFocus;
  end;
end;

procedure TBM210.btnAllChangeClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('변경할 매입내역이 없습니다.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;

  TopPanel.Enabled := False;
  SearchPanel.Enabled := False;
  FindPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  DataChangePanel.Top := 205;
  DataChangePanel.Left := 310;
  DataChangePanel.Visible := True;

  chkbxQutyChange.Checked := False;
  chkbxRateChange.Checked := False;
  chkbxBuyDivChange.Checked := False;
end;

procedure TBM210.mnuExcelAppend1Click(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end else begin
    if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (check_figure(edtFindChitNo1.text)) then begin
      Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
      edtFindChitNo1.SetFocus;
      Exit;
    end;
  end;

  if OpenDialog1.Execute then grdExcel.LoadFromXLS(OpenDialog1.FileName);
  PublicDataAppend(3);
  edtFindGoods.SetFocus;
end;

procedure TBM210.mnuOrderAppend1Click(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end else begin
    if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (check_figure(edtFindChitNo1.text)) then begin
      Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
      edtFindChitNo1.SetFocus;
      Exit;
    end;
  end;

  BM210_1 := TBM210_1.Create(Self);
  try
    BM210_1.edtBranchCode.Text := MainForm.UserBranchCode;
    BM210_1.ShowModal;
  finally
    if BM210_1.ModalResult = mrOk then begin
      PublicDataAppend(1);
    end;
    BM210_1.Free;
  end;
  edtFindGoods.SetFocus;
end;

procedure TBM210.mnuOrderAppend2Click(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end else begin
    if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (check_figure(edtFindChitNo1.text)) then begin
      Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
      edtFindChitNo1.SetFocus;
      Exit;
    end;
  end;

  BM210_2 := TBM210_2.Create(Self);
  try
    BM210_2.edtBranchCode.Text := MainForm.UserBranchCode;
    BM210_2.ShowModal;
  finally
    if BM210_2.ModalResult = mrOk then begin
      PublicDataAppend(2);
    end;
    BM210_2.Free;
  end;
  edtFindGoods.SetFocus;
end;

procedure TBM210.mnuOrderAppend3Click(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end else begin
    if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (check_figure(edtFindChitNo1.text)) then begin
      Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
      edtFindChitNo1.SetFocus;
      Exit;
    end;
  end;

  BM210_5 := TBM210_5.Create(Self);
  try
    BM210_5.edtBranchCode.Text := MainForm.UserBranchCode;
    BM210_5.ShowModal;
  finally
    if BM210_5.ModalResult = mrOk then begin
      PublicDataAppend(4);
    end;
    BM210_5.Free;
  end;
  edtFindGoods.SetFocus;
end;

procedure TBM210.mnuOrderAppend4Click(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindChitNo1.Text)) = 0 then begin
    Application.MessageBox('전표일자를 입력하세요.', '확인', MB_OK);
    edtFindChitNo1.SetFocus;
    Exit;
  end else begin
    if (Length(Trim(edtFindChitNo1.Text)) <> 6) or not (check_figure(edtFindChitNo1.text)) then begin
      Application.MessageBox('전표일자를 잘못 입력하셨습니다.', '확인', MB_OK);
      edtFindChitNo1.SetFocus;
      Exit;
    end;
  end;

  BM210_6 := TBM210_6.Create(Self);
  try
    BM210_6.edtBranchCode.Text := MainForm.UserBranchCode;
    BM210_6.ShowModal;
  finally
    if BM210_6.ModalResult = mrOk then begin
      PublicDataAppend(5);
    end;
    BM210_6.Free;
  end;
  edtFindGoods.SetFocus;
end;

procedure TBM210.PublicDataAppend(xKind: integer);
var
  findExistFlag : string;
  ValidNum : string;
  i, k : integer;
begin
  GridClear(grdMain);
  grdMain.RowCount := 2;
  GridClear(grdFind);
  grdFind.RowCount := 2;

  edtSummaryEa.Clear;
  edtSummaryMoney.Clear;
  edtSummaryVat.Clear;
  edtTotalEa.Clear;
  edtTotalMoney.Clear;
  edtTotalVat.Clear;

  //--출협
  if xKind = 1 then begin
    with BM210_1 do begin
      for i := 1 to grdDetail2.RowCount-2 do begin
        ValidNum := 'F';
        for k := 1 to Length(grdDetail2.Cells[4, i]) do begin
          if (Copy(grdDetail2.Cells[4, i],k,1) >= '0') and (Copy(grdDetail2.Cells[4, i],k,1) <= '9') then begin
            ValidNum := 'T';
          end else begin
            ValidNum := 'F';
            Break;
          end;
        end;
        if ValidNum = 'F' then Continue;

        if Length(Trim(grdDetail2.Cells[4, i])) = 13 then begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.barcode = ''' + grdDetail2.Cells[4, i] + ''' '
                   + '   and a.price = ' + FloatToStr(grdDetail2.Floats[5, i]) + ' '
                   + ' order by a.reg_date desc ';
        end else begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.name = ''' + StringReplace(grdDetail2.Cells[3, i],'''','''''',[rfReplaceAll]) + ''' '
                   + ' order by a.reg_date desc ';
        end;
        if dm1.OraQuery1.RecordCount > 1 then begin
          if Length(Trim(grdDetail2.Cells[4, i])) = 13 then begin
            SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                     + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                     + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                     + ' from goods a, pub b, (select distinct goodscode from buyde where branchcode = ''' + MainForm.UserBranchCode + ''' ) c '
                     + ' where a.pubcode = b.pubcode '
                     + '   and a.goodscode = c.goodscode '
                     + '   and a.barcode = ''' + grdDetail2.Cells[4, i] + ''' '
                     + '   and a.price = ' + FloatToStr(grdDetail2.Floats[5, i]) + ' '
                     + ' order by a.reg_date desc ';
          end else begin
            SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                     + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                     + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                     + ' from goods a, pub b, (select distinct goodscode from buyde where branchcode = ''' + MainForm.UserBranchCode + ''' ) c '
                     + ' where a.pubcode = b.pubcode '
                     + '   and a.goodscode = c.goodscode '
                     + '   and a.name = ''' + StringReplace(grdDetail2.Cells[3, i],'''','''''',[rfReplaceAll]) + ''' '
                     + ' order by a.reg_date desc ';
          end;
        end;
        with dm1.OraQuery1 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            PublicGoodsAppend(fieldbyname('goodscode').asstring, 1, i);
          end else if RecordCount = 0 then begin
            Application.MessageBox(PChar(grdDetail2.Cells[2, i] + #13#13
                                       + grdDetail2.Cells[3, i] + #13#13
                                       + grdDetail2.Cells[5, i] + ' 원' + #13#13
                                       + '검색된 상품이 없습니다.'), ddinformation, mb_ok);
            if Application.MessageBox('신간 상품 등록을 하시겠습니까?', '확인', MB_YESNO) = idyes then begin
              xCheckInput := 'i';
              btnGoodsFind.OnClick(Self);
            end;

            with grdMain do begin
              if (Cells[1, 1] = '') then begin
                RowCount := RowCount;
              end else begin
                RowCount := RowCount+1;
              end;
              BeginUpdate;
              AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
              Cells[1,  RowCount-1] := IntToStr(RowCount-1);
              Cells[2,  RowCount-1] := grdDetail2.Cells[3, i];
              Cells[3,  RowCount-1] := '';
              Cells[4,  RowCount-1] := grdDetail2.Cells[2, i];
              Floats[5, RowCount-1] := grdDetail2.Floats[5, i];
              Cells[6,  RowCount-1] := '위탁';
              Floats[7, RowCount-1] := grdDetail2.Floats[6, i];
              Floats[8, RowCount-1] := grdDetail2.Floats[7, i];
              Floats[9, RowCount-1] := grdDetail2.Floats[8, i];
              Floats[10,RowCount-1] := grdDetail2.Floats[9, i];;
              Floats[11,RowCount-1] := 0;
              Cells[12, RowCount-1] := '';
              Cells[13, RowCount-1] := '';
              Cells[14, RowCount-1] := '3';
              Cells[21, RowCount-1] := '';
              Cells[22, RowCount-1] := '';
              Cells[23, RowCount-1] := edtFindBizCode.Text;
              Cells[24, RowCount-1] := grdDetail2.Cells[0, i];
              EndUpdate;
              Row := RowCount-1;
            end;
            Application.ProcessMessages;
          end else begin
            with grdFind do begin
              BeginUpdate;
              for k := 1 to RecordCount do begin

                if (Cells[1, 1] = '') then begin
                  RowCount := RowCount;
                end else begin
                  Rowcount := RowCount+1;
                end;

                Cells[0, RowCount-1] := IntToStr(RowCount-1);
                Cells[1, RowCount-1] := fieldbyname('barcode').AsString;
                Cells[2, RowCount-1] := fieldbyname('goodsname').AsString;
                Cells[3, RowCount-1] := fieldbyname('pubname').AsString;
                Cells[4, RowCount-1] := fieldbyname('writer').AsString;
                Floats[5,RowCount-1] := fieldbyname('price').AsCurrency;

                //--stock
                SQLText := 'select sum(commit_ea+sellout_ea+cashbuy_ea) as quty '
                         + 'from stock '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    Cells[6, RowCount-1] := fieldbyname('quty').asstring;
                  end else begin
                    Cells[6, RowCount-1] := '';
                  end;
                end;

                //--last buy date
                SQLText := 'select max(buy_no) as last_reg_date '
                         + 'from buyde '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[7, RowCount-1] := Copy(fieldbyname('last_reg_date').asstring,1,4) + '-'
                                          + Copy(fieldbyname('last_reg_date').asstring,5,2) + '-'
                                          + Copy(fieldbyname('last_reg_date').asstring,7,2);
                  end else begin
                    cells[7, RowCount-1] := '';
                  end;
                end;

                //--Oncate
                SQLText := 'select * from onlinecategory1 '
                         + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                         + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[8, RowCount-1] := fieldbyname('oncate1_name').asstring;
                  end else begin
                    cells[8, RowCount-1] := '';
                  end;
                end;
                SQLText := 'select * from onlinecategory2 '
                         + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                         + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                         + '   and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[9, RowCount-1] := fieldbyname('oncate2_name').asstring;
                  end else begin
                    cells[9, RowCount-1] := '';
                  end;
                end;

                cells[10,RowCount-1] := fieldbyname('goodscode').Asstring;
                cells[11,RowCount-1] := fieldbyname('pubcode').asstring;
                cells[12,RowCount-1] := fieldbyname('oncate1_code').asstring;
                cells[13,RowCount-1] := fieldbyname('oncate2_code').asstring;
                cells[14,RowCount-1] := fieldbyname('book_or_not').asstring;
                Next;
              end;
              EndUpdate;
              SetFocus;
            end;
          end;
        end;
      end;
    end;
  end;

  //--BOOXEN
  if xKind = 2 then begin
    with BM210_2 do begin
      for i := 1 to grdDetail2.RowCount-2 do begin
        ValidNum := 'F';
        for k := 1 to Length(grdDetail2.Cells[4, i]) do begin
          if (Copy(grdDetail2.Cells[4, i],k,1) >= '0') and (Copy(grdDetail2.Cells[4, i],k,1) <= '9') then begin
            ValidNum := 'T';
          end else begin
            ValidNum := 'F';
            Break;
          end;
        end;
        if ValidNum = 'F' then Continue;

        if Length(Trim(grdDetail2.Cells[4, i])) = 13 then begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.barcode = ''' + grdDetail2.Cells[4, i] + ''' '
                   + '   and a.price = ' + FloatToStr(grdDetail2.Floats[5, i]) + ' '
                   + ' order by a.reg_date desc ';
        end else begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.name = ''' + StringReplace(grdDetail2.Cells[3, i],'''','''''',[rfReplaceAll]) + ''' '
                   + ' order by a.reg_date desc ';
        end;
        with dm1.OraQuery1 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            PublicGoodsAppend(fieldbyname('goodscode').asstring, 2, i);
          end else if RecordCount = 0 then begin
            Application.MessageBox(PChar(grdDetail2.Cells[2, i] + #13#13
                                       + grdDetail2.Cells[3, i] + #13#13
                                       + grdDetail2.Cells[5, i] + ' 원' + #13#13
                                       + '검색된 상품이 없습니다.'), ddinformation, mb_ok);
            if Application.MessageBox('신간 상품 등록을 하시겠습니까?', '확인', MB_YESNO) = idyes then begin
              xCheckInput := 'i';
              btnGoodsFind.OnClick(Self);
            end;

            with grdMain do begin
              if (Cells[1, 1] = '') then begin
                RowCount := RowCount;
              end else begin
                RowCount := RowCount+1;
              end;
              BeginUpdate;
              AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
              Cells[1,  RowCount-1] := IntToStr(RowCount-1);
              Cells[2,  RowCount-1] := grdDetail2.Cells[3, i];
              Cells[3,  RowCount-1] := '';
              Cells[4,  RowCount-1] := grdDetail2.Cells[2, i];
              Floats[5, RowCount-1] := grdDetail2.Floats[5, i];
              Cells[6,  RowCount-1] := '위탁';
              Floats[7, RowCount-1] := grdDetail2.Floats[6, i];
              Floats[8, RowCount-1] := grdDetail2.Floats[7, i];
              Floats[9, RowCount-1] := grdDetail2.Floats[8, i];
              Floats[10,RowCount-1] := grdDetail2.Floats[9, i];;
              Floats[11,RowCount-1] := 0;
              Cells[12, RowCount-1] := '';
              Cells[13, RowCount-1] := '';
              Cells[14, RowCount-1] := '3';
              Cells[21, RowCount-1] := '';
              Cells[22, RowCount-1] := '';
              Cells[23, RowCount-1] := edtFindBizCode.Text;
              Cells[24, RowCount-1] := grdDetail2.Cells[10, i];
              EndUpdate;
              Row := RowCount-1;
            end;
            Application.ProcessMessages;
          end else begin
            findExistFlag := 'N';
            SQLText := 'select distinct a.goodscode '
                     + ' from goods a, buyde bd '
                     + ' where bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '   and bd.goodscode = a.goodscode '
                     + '   and a.barcode = ''' + grdDetail2.Cells[4, i] + ''' '
                     + '   and a.price = ' + FloatToStr(grdDetail2.Floats[5, i]) + ' ';
            with dm1.OraQuery7 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                findExistFlag := 'Y';
                PublicGoodsAppend(fieldbyname('goodscode').asstring, 2, i);
              end;
            end;

            if findExistFlag = 'N' then begin
              First;
              with grdFind do begin
                BeginUpdate;
                for k := 1 to RecordCount do begin

                  if (Cells[1, 1] = '') then begin
                    RowCount := RowCount;
                  end else begin
                    Rowcount := RowCount+1;
                  end;

                  Cells[0, RowCount-1] := inttostr(RowCount-1);
                  Cells[1, RowCount-1] := fieldbyname('barcode').AsString;
                  Cells[2, RowCount-1] := fieldbyname('goodsname').AsString;
                  Cells[3, RowCount-1] := fieldbyname('pubname').AsString;
                  Cells[4, RowCount-1] := fieldbyname('writer').AsString;
                  Floats[5,RowCount-1] := fieldbyname('price').AsCurrency;

                  //--stock
                  SQLText := 'select sum(commit_ea+sellout_ea+cashbuy_ea) as quty '
                           + 'from stock '
                           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                  with dm1.OraQuery5 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    Open;
                    if RecordCount = 1 then begin
                      Cells[6, RowCount-1] := fieldbyname('quty').asstring;
                    end else begin
                      Cells[6, RowCount-1] := '';
                    end;
                  end;

                  //--last buy date
                  SQLText := 'select max(buy_no) as last_reg_date '
                           + 'from buyde '
                           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                  with dm1.OraQuery5 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    Open;
                    if RecordCount = 1 then begin
                      cells[7, RowCount-1] := Copy(fieldbyname('last_reg_date').asstring,1,4) + '-'
                                            + Copy(fieldbyname('last_reg_date').asstring,5,2) + '-'
                                            + Copy(fieldbyname('last_reg_date').asstring,7,2);
                    end else begin
                      cells[7, RowCount-1] := '';
                    end;
                  end;

                  //--Oncate
                  SQLText := 'select * from onlinecategory1 '
                           + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                           + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' ';
                  with dm1.OraQuery5 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    Open;
                    if RecordCount = 1 then begin
                      cells[8, RowCount-1] := fieldbyname('oncate1_name').asstring;
                    end else begin
                      cells[8, RowCount-1] := '';
                    end;
                  end;
                  SQLText := 'select * from onlinecategory2 '
                           + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                           + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                           + '   and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
                  with dm1.OraQuery5 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    Open;
                    if RecordCount = 1 then begin
                      cells[9, RowCount-1] := fieldbyname('oncate2_name').asstring;
                    end else begin
                      cells[9, RowCount-1] := '';
                    end;
                  end;

                  cells[10, RowCount-1] := fieldbyname('goodscode').Asstring;
                  cells[11, RowCount-1] := fieldbyname('pubcode').asstring;
                  cells[12, RowCount-1] := fieldbyname('oncate1_code').asstring;
                  cells[13, RowCount-1] := fieldbyname('oncate2_code').asstring;
                  cells[14, RowCount-1] := fieldbyname('book_or_not').asstring;
                  Next;
                end;
                EndUpdate;
                SetFocus;
              end;
            end;
          end;
        end;
      end;
    end;
  end;

  //--교보도매 (엑셀)
  if xKind = 3 then begin
    for i := 1 to grdExcel.RowCount-1 do begin
      ValidNum := 'F';
      if Length(Trim(grdExcel.Cells[4, i])) < 10 then Continue;

      for k := 1 to Length(grdExcel.Cells[4, i]) do begin
        if (Copy(grdExcel.Cells[4, i],k,1) >= '0') and (Copy(grdExcel.Cells[4, i],k,1) <= '9') then begin
          ValidNum := 'T';
        end else begin
          ValidNum := 'F';
          Break;
        end;
      end;
      if ValidNum = 'F' then Continue;

      if Length(Trim(grdExcel.Cells[4, i])) >= 10 then begin
        SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                 + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                 + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                 + ' from goods a, pub b '
                 + ' where a.pubcode = b.pubcode '
                 + '   and a.barcode = ''' + grdExcel.Cells[4, i] + ''' '
                 + '   and a.price = ' + Remove_Comma(grdExcel.Cells[9, i]) + ' '
                 + ' order by a.reg_date desc ';
      end else begin
        SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                 + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                 + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                 + ' from goods a, pub b '
                 + ' where a.pubcode = b.pubcode '
                 + '   and a.name = ''' + StringReplace(grdExcel.Cells[5, i],'''','''''',[rfReplaceAll]) + ''' '
                 + ' order by a.reg_date desc ';
      end;
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          PublicGoodsAppend(fieldbyname('goodscode').asstring, 3, i);
        end else if RecordCount = 0 then begin
          Application.MessageBox(PChar(grdExcel.Cells[4, i] + #13#13
                                     + grdExcel.Cells[5, i] + #13#13
                                     + grdExcel.Cells[9, i] + ' 원' + #13#13
                                     + '검색된 상품이 없습니다.'), ddinformation, mb_ok);
          if Application.MessageBox('신간 상품 등록을 하시겠습니까?', '확인', MB_YESNO)=idyes then begin
            xCheckInput := 'i';
            btnGoodsFind.OnClick(Self);
          end else begin
            Continue;
          end;

          with grdMain do begin
            if (Cells[1, 1] = '') then begin
              RowCount := RowCount;
            end else begin
              RowCount := RowCount+1;
            end;

            BeginUpdate;
            AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
            Cells[1,  RowCount-1] := inttostr(RowCount-1);
            Cells[2,  RowCount-1] := grdExcel.Cells[4, i];
            Cells[3,  RowCount-1] := grdExcel.Cells[5, i];
            Cells[4,  RowCount-1] := grdExcel.Cells[6, i];
            Floats[5, RowCount-1] := grdExcel.Floats[9, i];
            Cells[6,  RowCount-1] := '위탁';
            Floats[7, RowCount-1] := grdExcel.Floats[11, i];
            Floats[8, RowCount-1] := grdExcel.Floats[13, i] / grdExcel.Floats[10, i];
            Floats[9, RowCount-1] := grdExcel.Floats[10, i];
            Floats[10,RowCount-1] := grdExcel.Floats[13, i];
            Floats[11,RowCount-1] := 0;
            Cells[12, RowCount-1] := '';
            Cells[13, RowCount-1] := '';
            Cells[14, RowCount-1] := '3';
            Cells[21, RowCount-1] := '';
            Cells[22, RowCount-1] := '';
            Cells[23, RowCount-1] := edtFindBizCode.Text;
            Cells[24, RowCount-1] := grdExcel.Cells[3, i];
            EndUpdate;
            Row := RowCount-1;
          end;
          Application.ProcessMessages;
        end else begin
          with grdFind do begin
            BeginUpdate;
            for k := 1 to RecordCount do begin

              if (Cells[1, 1] = '') then begin
                RowCount := RowCount;
              end else begin
                Rowcount := RowCount+1;
              end;

              Cells[0, RowCount-1] := inttostr(RowCount-1);
              Cells[1, RowCount-1] := fieldbyname('barcode').AsString;
              Cells[2, RowCount-1] := fieldbyname('goodsname').AsString;
              Cells[3, RowCount-1] := fieldbyname('pubname').AsString;
              Cells[4, RowCount-1] := fieldbyname('writer').AsString;
              Floats[5,RowCount-1] := fieldbyname('price').AsCurrency;

              //--stock
              SQLText := 'select sum(commit_ea+sellout_ea+cashbuy_ea) as quty '
                       + 'from stock '
                       + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
              with dm1.OraQuery5 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 1 then begin
                  Cells[6, RowCount-1] := fieldbyname('quty').asstring;
                end else begin
                  Cells[6, RowCount-1] := '';
                end;
              end;

              //--last buy date
              SQLText := 'select max(buy_no) as last_reg_date '
                       + 'from buyde '
                       + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
              with dm1.OraQuery5 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 1 then begin
                  cells[7, RowCount-1] := Copy(fieldbyname('last_reg_date').asstring,1,4) + '-'
                                        + Copy(fieldbyname('last_reg_date').asstring,5,2) + '-'
                                        + Copy(fieldbyname('last_reg_date').asstring,7,2);
                end else begin
                  cells[7, RowCount-1] := '';
                end;
              end;

              //--Oncate
              SQLText := 'select * from onlinecategory1 '
                       + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                       + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' ';
              with dm1.OraQuery5 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 1 then begin
                  cells[8, i] := fieldbyname('oncate1_name').asstring;
                end else begin
                  cells[8, i] := '';
                end;
              end;
              SQLText := 'select * from onlinecategory2 '
                       + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                       + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                       + '   and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
              with dm1.OraQuery5 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 1 then begin
                  cells[9, RowCount-1] := fieldbyname('oncate2_name').asstring;
                end else begin
                  cells[9, RowCount-1] := '';
                end;
              end;

              cells[10, RowCount-1] := fieldbyname('goodscode').Asstring;
              cells[11, RowCount-1] := fieldbyname('pubcode').asstring;
              cells[12, RowCount-1] := fieldbyname('oncate1_code').asstring;
              cells[13, RowCount-1] := fieldbyname('oncate2_code').asstring;
              cells[14, RowCount-1] := fieldbyname('book_or_not').asstring;
              Next;
            end;
            EndUpdate;
            SetFocus;
          end;
        end;
      end;
    end;
  end;

  //--북플러스
  if xKind = 4 then begin
    with BM210_5 do begin
      for i := 1 to grdDetail2.RowCount-2 do begin
        ValidNum := 'F';
        for k := 1 to Length(grdDetail2.Cells[2, i]) do begin
          if (Copy(grdDetail2.Cells[2, i],k,1) >= '0') and (Copy(grdDetail2.Cells[2, i],k,1) <= '9') then begin
            ValidNum := 'T';
          end else begin
            ValidNum := 'F';
            Break;
          end;
        end;
        if ValidNum = 'F' then Continue;

        if Length(Trim(grdDetail2.Cells[2, i])) = 13 then begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.barcode = ''' + grdDetail2.Cells[2, i] + ''' '
                   + '   and a.price = ' + FloatToStr(grdDetail2.Floats[6, i]) + ' '
                   + ' order by a.reg_date desc ';
        end else begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.name = ''' + StringReplace(grdDetail2.Cells[3, i],'''','''''',[rfReplaceAll]) + ''' '
                   + ' order by a.reg_date desc ';
        end;
        with dm1.OraQuery1 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            PublicGoodsAppend(fieldbyname('goodscode').asstring, 4, i);
          end else if RecordCount = 0 then begin
            Application.MessageBox(PChar(grdDetail2.Cells[4, i] + #13#13
                                       + grdDetail2.Cells[3, i] + #13#13
                                       + grdDetail2.Cells[6, i] + ' 원' + #13#13
                                       + '검색된 상품이 없습니다.'), ddinformation, mb_ok);
            if Application.MessageBox('신간 상품 등록을 하시겠습니까?', '확인', MB_YESNO) = idyes then begin
              xCheckInput := 'i';
              btnGoodsFind.OnClick(Self);
            end;

            with grdMain do begin
              if (Cells[1, 1] = '') then begin
                RowCount := RowCount;
              end else begin
                RowCount := RowCount+1;
              end;
              BeginUpdate;
              AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
              Cells[1,  RowCount-1] := IntToStr(RowCount-1);
              Cells[2,  RowCount-1] := grdDetail2.Cells[3, i];
              Cells[3,  RowCount-1] := grdDetail2.Cells[4, i];
              Cells[4,  RowCount-1] := grdDetail2.Cells[5, i];
              Floats[5, RowCount-1] := grdDetail2.Floats[6, i];
              Cells[6,  RowCount-1] := '위탁';
              Floats[7, RowCount-1] := grdDetail2.Floats[7, i];
              Floats[8, RowCount-1] := grdDetail2.Floats[8, i];
              Floats[9, RowCount-1] := grdDetail2.Floats[9, i];
              Floats[10,RowCount-1] := grdDetail2.Floats[10, i];;
              Floats[11,RowCount-1] := 0;
              Cells[12, RowCount-1] := '';
              Cells[13, RowCount-1] := '';
              Cells[14, RowCount-1] := '3';
              Cells[21, RowCount-1] := '';
              Cells[22, RowCount-1] := '';
              Cells[23, RowCount-1] := edtFindBizCode.Text;
              Cells[24, RowCount-1] := grdDetail2.Cells[0, i];
              EndUpdate;
              Row := RowCount-1;
            end;
            Application.ProcessMessages;
          end else begin
            with grdFind do begin
              BeginUpdate;
              for k := 1 to RecordCount do begin

                if (Cells[1, 1] = '') then begin
                  RowCount := RowCount;
                end else begin
                  Rowcount := RowCount+1;
                end;

                Cells[0, RowCount-1] := inttostr(RowCount-1);
                Cells[1, RowCount-1] := fieldbyname('barcode').AsString;
                Cells[2, RowCount-1] := fieldbyname('goodsname').AsString;
                Cells[3, RowCount-1] := fieldbyname('pubname').AsString;
                Cells[4, RowCount-1] := fieldbyname('writer').AsString;
                Floats[5,RowCount-1] := fieldbyname('price').AsCurrency;

                //--stock
                SQLText := 'select sum(commit_ea+sellout_ea+cashbuy_ea) as quty '
                         + 'from stock '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    Cells[6, RowCount-1] := fieldbyname('quty').asstring;
                  end else begin
                    Cells[6, RowCount-1] := '';
                  end;
                end;

                //--last buy date
                SQLText := 'select max(buy_no) as last_reg_date '
                         + 'from buyde '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[7, RowCount-1] := Copy(fieldbyname('last_reg_date').asstring,1,4) + '-'
                                          + Copy(fieldbyname('last_reg_date').asstring,5,2) + '-'
                                          + Copy(fieldbyname('last_reg_date').asstring,7,2);
                  end else begin
                    cells[7, RowCount-1] := '';
                  end;
                end;

                //--Oncate
                SQLText := 'select * from onlinecategory1 '
                         + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                         + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[8, RowCount-1] := fieldbyname('oncate1_name').asstring;
                  end else begin
                    cells[8, RowCount-1] := '';
                  end;
                end;
                SQLText := 'select * from onlinecategory2 '
                         + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                         + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                         + '   and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[9, RowCount-1] := fieldbyname('oncate2_name').asstring;
                  end else begin
                    cells[9, RowCount-1] := '';
                  end;
                end;

                cells[10, RowCount-1] := fieldbyname('goodscode').Asstring;
                cells[11, RowCount-1] := fieldbyname('pubcode').asstring;
                cells[12, RowCount-1] := fieldbyname('oncate1_code').asstring;
                cells[13, RowCount-1] := fieldbyname('oncate2_code').asstring;
                cells[14, RowCount-1] := fieldbyname('book_or_not').asstring;

                Next;
              end;
              EndUpdate;
              SetFocus;
            end;
          end;
        end;
      end;
    end;
  end;

  //--교보도매 전표
  if xKind = 5 then begin
    with BM210_6 do begin
      for i := 1 to grdDetail2.RowCount-2 do begin
        ValidNum := 'F';
        for k := 1 to Length(grdDetail2.Cells[2, i]) do begin
          if (Copy(grdDetail2.Cells[2, i],k,1) >= '0') and (Copy(grdDetail2.Cells[2, i],k,1) <= '9') then begin
            ValidNum := 'T';
          end else begin
            ValidNum := 'F';
            Break;
          end;
        end;
        if ValidNum = 'F' then Continue;

        if Length(Trim(grdDetail2.Cells[2, i])) = 13 then begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.barcode = ''' + grdDetail2.Cells[2, i] + ''' '
                   + '   and a.price = ' + FloatToStr(grdDetail2.Floats[6, i]) + ' '
                   + ' order by a.reg_date desc ';
        end else begin
          SQLText := 'select a.reg_date, a.goodscode, a.name as goodsname, a.barcode, '
                   + '  b.name as pubname, b.pubcode, a.barcode, a.writer, a.price, a.book_or_not, '
                   + '  a.oncate1_code, a.oncate2_code, a.soldout_flag '
                   + ' from goods a, pub b '
                   + ' where a.pubcode = b.pubcode '
                   + '   and a.name = ''' + StringReplace(grdDetail2.Cells[3, i],'''','''''',[rfReplaceAll]) + ''' '
                   + ' order by a.reg_date desc ';
        end;
        with dm1.OraQuery1 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            PublicGoodsAppend(fieldbyname('goodscode').asstring, 5, i);
          end else if RecordCount = 0 then begin
            Application.MessageBox(PChar(grdDetail2.Cells[4, i] + #13#13
                                       + grdDetail2.Cells[3, i] + #13#13
                                       + grdDetail2.Cells[6, i] + ' 원' + #13#13
                                       + '검색된 상품이 없습니다.'), ddinformation, mb_ok);
            if Application.MessageBox('신간 상품 등록을 하시겠습니까?', '확인', MB_YESNO) = idyes then begin
              xCheckInput := 'i';
              btnGoodsFind.OnClick(Self);
            end;

            with grdMain do begin
              if (Cells[1, 1] = '') then begin
                RowCount := RowCount;
              end else begin
                RowCount := RowCount+1;
              end;
              BeginUpdate;
              AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
              Cells[1,  RowCount-1] := IntToStr(RowCount-1);
              Cells[2,  RowCount-1] := grdDetail2.Cells[3, i];
              Cells[3,  RowCount-1] := grdDetail2.Cells[4, i];
              Cells[4,  RowCount-1] := grdDetail2.Cells[5, i];
              Floats[5, RowCount-1] := grdDetail2.Floats[6, i];
              Cells[6,  RowCount-1] := '위탁';
              Floats[7, RowCount-1] := grdDetail2.Floats[7, i];
              Floats[8, RowCount-1] := grdDetail2.Floats[8, i];
              Floats[9, RowCount-1] := grdDetail2.Floats[9, i];
              Floats[10,RowCount-1] := grdDetail2.Floats[10, i];;
              Floats[11,RowCount-1] := 0;
              Cells[12, RowCount-1] := '';
              Cells[13, RowCount-1] := '';
              Cells[14, RowCount-1] := '3';
              Cells[21, RowCount-1] := '';
              Cells[22, RowCount-1] := '';
              Cells[23, RowCount-1] := edtFindBizCode.Text;
              Cells[24, RowCount-1] := grdDetail2.Cells[0, i];
              EndUpdate;
              Row := RowCount-1;
            end;
            Application.ProcessMessages;
          end else begin
            with grdFind do begin
              BeginUpdate;
              for k := 1 to RecordCount do begin

                if (Cells[1, 1] = '') then begin
                  RowCount := RowCount;
                end else begin
                  Rowcount := RowCount+1;
                end;

                Cells[0, RowCount-1] := inttostr(RowCount-1);
                Cells[1, RowCount-1] := fieldbyname('barcode').AsString;
                Cells[2, RowCount-1] := fieldbyname('goodsname').AsString;
                Cells[3, RowCount-1] := fieldbyname('pubname').AsString;
                Cells[4, RowCount-1] := fieldbyname('writer').AsString;
                Floats[5,RowCount-1] := fieldbyname('price').AsCurrency;

                //--stock
                SQLText := 'select sum(commit_ea+sellout_ea+cashbuy_ea) as quty '
                         + 'from stock '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    Cells[6, RowCount-1] := fieldbyname('quty').asstring;
                  end else begin
                    Cells[6, RowCount-1] := '';
                  end;
                end;

                //--last buy date
                SQLText := 'select max(buy_no) as last_reg_date '
                         + 'from buyde '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode  = ''' + fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[7, RowCount-1] := Copy(fieldbyname('last_reg_date').asstring,1,4) + '-'
                                          + Copy(fieldbyname('last_reg_date').asstring,5,2) + '-'
                                          + Copy(fieldbyname('last_reg_date').asstring,7,2);
                  end else begin
                    cells[7, RowCount-1] := '';
                  end;
                end;

                //--Oncate
                SQLText := 'select * from onlinecategory1 '
                         + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                         + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[8, RowCount-1] := fieldbyname('oncate1_name').asstring;
                  end else begin
                    cells[8, RowCount-1] := '';
                  end;
                end;
                SQLText := 'select * from onlinecategory2 '
                         + ' where oncate_kind = ''' + fieldbyname('book_or_not').asstring + ''' '
                         + '   and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                         + '   and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    cells[9, RowCount-1] := fieldbyname('oncate2_name').asstring;
                  end else begin
                    cells[9, RowCount-1] := '';
                  end;
                end;

                cells[10, RowCount-1] := fieldbyname('goodscode').Asstring;
                cells[11, RowCount-1] := fieldbyname('pubcode').asstring;
                cells[12, RowCount-1] := fieldbyname('oncate1_code').asstring;
                cells[13, RowCount-1] := fieldbyname('oncate2_code').asstring;
                cells[14, RowCount-1] := fieldbyname('book_or_not').asstring;

                Next;
              end;
              EndUpdate;
              SetFocus;
            end;
          end;
        end;
      end;
    end;
  end;
  UpdateSum;
end;

procedure TBM210.PublicGoodsAppend(xGoodsCode: string; xKind, iRow : integer);
var
  Allow : Boolean;
begin
  screen.Cursor := crsqlwait;
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.pubcode, '
           + '  p.name as pubname, g.writer, g.price, g.book_or_not, o1.oncate1_code, o1.oncate1_name, '
           + '  o2.oncate2_code, o2.oncate2_name '
           + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2 '
           + 'where g.goodscode = ''' + xGoodsCode + ''' '
           + '  and p.pubcode = g.pubcode '
           + '  and g.book_or_not = o1.oncate_kind(+) '
           + '  and g.oncate1_code = o1.oncate1_code(+) '
           + '  and g.book_or_not = o2.oncate_kind(+) '
           + '  and g.oncate1_code = o2.oncate1_code(+) '
           + '  and g.oncate2_code = o2.oncate2_code(+) ';
  with dm1.OraQuery6, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin

      if (Cells[1, 1] = '') then begin
        RowCount := RowCount;
      end else begin
        Rowcount := RowCount+1;
      end;

      BeginUpdate;
      AddButton(0, RowCount-1, 32, 19, '삭제', haCenter, vaCenter);
      Cells[1, RowCount-1] := IntToStr(RowCount-1);
      Cells[2, RowCount-1] := dm1.OraQuery6.fieldbyname('goodsname').asstring;
      Cells[3, RowCount-1] := dm1.OraQuery6.fieldbyname('pubname').asstring;
      Cells[4, RowCount-1] := dm1.OraQuery6.fieldbyname('writer').asstring;
      Floats[5,RowCount-1] := dm1.OraQuery6.fieldbyname('price').AsCurrency;
      if (RowCount-1) = 1 then begin
        Cells[6, RowCount-1] := '위탁';
      end else begin
        Cells[6, RowCount-1] := Cells[6, RowCount-2];
      end;

      if xKind = 1 then begin
        Floats[7, RowCount-1] := BM210_1.grdDetail2.Floats[6, iRow];
        Floats[8, RowCount-1] := BM210_1.grdDetail2.Floats[7, iRow];
        Floats[9, RowCount-1] := BM210_1.grdDetail2.Floats[8, iRow];
        Floats[10,RowCount-1] := BM210_1.grdDetail2.Floats[9, iRow];
        Floats[11,RowCount-1] := 0;
      end else if xKind = 2 then begin
        Floats[7, RowCount-1] := BM210_2.grdDetail2.Floats[6, iRow];
        Floats[8, RowCount-1] := BM210_2.grdDetail2.Floats[7, iRow];
        Floats[9, RowCount-1] := BM210_2.grdDetail2.Floats[8, iRow];
        Floats[10,RowCount-1] := BM210_2.grdDetail2.Floats[9, iRow];
        Floats[11,RowCount-1] := 0;
      end else if xKind = 3 then begin
        Floats[7, RowCount-1] := grdExcel.Floats[11, iRow];
        if grdExcel.Floats[11, iRow] < 1 then Floats[7, RowCount-1] := grdExcel.Floats[11, iRow] * 100;
        //--Floats[8, RowCount-1] := Floats[5, RowCount-1] * (Floats[7, RowCount-1] * 0.01);
        Floats[8, RowCount-1] := grdExcel.Floats[13, iRow] / grdExcel.Floats[10, iRow];
        Floats[9, RowCount-1] := grdExcel.Floats[10, iRow];
        Floats[10,RowCount-1] := grdExcel.Floats[13, iRow];
        Floats[11,RowCount-1] := 0;
      end else if xKind = 4 then begin
        Floats[7, RowCount-1] := BM210_5.grdDetail2.Floats[7, iRow];
        Floats[8, RowCount-1] := BM210_5.grdDetail2.Floats[8, iRow];
        Floats[9, RowCount-1] := BM210_5.grdDetail2.Floats[9, iRow];
        Floats[10,RowCount-1] := BM210_5.grdDetail2.Floats[10, iRow];
        Floats[11,RowCount-1] := 0;
      end else if xKind = 5 then begin
        Floats[7, RowCount-1] := BM210_6.grdDetail2.Floats[7, iRow];
        Floats[8, RowCount-1] := BM210_6.grdDetail2.Floats[8, iRow];
        Floats[9, RowCount-1] := BM210_6.grdDetail2.Floats[9, iRow];
        Floats[10,RowCount-1] := BM210_6.grdDetail2.Floats[10, iRow];
        Floats[11,RowCount-1] := 0;
      end else if xKind = 8 then begin  //--Excel
        Floats[7, RowCount-1] := grdExcel.Floats[7, iRow];
        Floats[8, RowCount-1] := Floats[7, RowCount-1] * (Floats[5, RowCount-1] / 100);
        Floats[9, RowCount-1] := grdExcel.Floats[5, iRow];
        Floats[10,RowCount-1] := Floats[8, RowCount-1] * Floats[9, RowCount-1];
        Floats[11,RowCount-1] := 0;
      end;

      Cells[12, RowCount-1] := dm1.OraQuery6.fieldbyname('goodscode').asstring;
      Cells[13, RowCount-1] := dm1.OraQuery6.fieldbyname('pubcode').asstring;
      Cells[14, RowCount-1] := '0';
      Cells[21, RowCount-1] := FieldByName('oncate1_name').asstring;
      Cells[22, RowCount-1] := FieldByName('oncate2_name').asstring;
      Cells[23, RowCount-1] := edtFindBizCode.Text;  //--dm1.OraQuery7.fieldbyname('bizcode').asstring;
      Cells[24, RowCount-1] := dm1.OraQuery6.fieldbyname('barcode').asstring;
      Cells[29, RowCount-1] := FieldByName('book_or_not').asstring;
      EndUpdate;
      Row := RowCount-1;
      if Cells[29, RowCount-1] = '0' then begin
        SelectRange(7, 7, 0, 0);
        Row := RowCount-1;
        OnCellChanging(grdMain, Row, 7, Row, 7, Allow);
      end else begin
        SelectRange(8, 8, 0, 0);
        Row := RowCount-1;
        OnCellChanging(grdMain, Row, 8, Row, 8, Allow);
      end;
      Application.ProcessMessages;
    end;
  end;
  screen.Cursor := crdefault;
end;

procedure TBM210.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i : integer;
begin
  for i := 1 to grdMain.RowCount-1 do grdMain.RowSelect[i] := False;

  grdMain.SelectRows(ARow, 1);
  with grdMain do begin
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(1);
      end;
    end;

    UpdateSum;
  end;
end;

procedure TBM210.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [6..9, 11]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM210.grdMainCellChanging(Sender: TObject; OldRow, OldCol, NewRow,
  NewCol: Integer; var Allow: Boolean);
begin
  with grdMain do begin
    iValue7 := Floats[7, NewRow];
    iValue8 := Floats[8, NewRow];
    iValue9 := Floats[9, NewRow];
    iValue10 := Floats[10, NewRow];
    iValue11 := Floats[11, NewRow];
    lblCateName.Caption := Trim(Cells[21, NewRow]) + ' -> ' + Trim(Cells[22, NewRow]);
    lblBuyList.Caption := Trim(Cells[30, NewRow]);
  end;
end;

procedure TBM210.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [2..10] then begin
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

procedure TBM210.grdMainComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: string);
begin
  with grdMain do begin
    if ACol = 6 then begin
      BeginUpdate;
      if ComboBox.ItemIndex = 0 then begin
        Cells[ACol, ARow] := '위탁'
      end else if ComboBox.ItemIndex = 1 then begin
        Cells[ACol, ARow] := '현매'
      end;
      EndUpdate;
      Keybd_Event(VK_Return, 0, 0, 0);
    end;
  end;
end;

procedure TBM210.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 6]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7..11]) then hAlign := taRightJustify;
end;

procedure TBM210.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ACol in [6..9, 11]) then ABrush.Color := $00F4F4FF;
  if (grdMain.Cells[24, ARow] = '') then begin
    if (ARow > 0) and (ACol = 2) then aFont.Color := clBlue;
  end;
  if grdMain.Cells[14, ARow] = '3' then AFont.Color := clRed;
end;

procedure TBM210.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  with grdMain do begin
    //--if (ACol = 0) and ((ARow > 0) and (ARow <= grdMain.RowCount-1))then begin
      //--AEditor := edButton;
      //--AddButton(acol, arow, 35, 21, '삭제', hacenter, vacenter);
    //--end;
    if (ACol = 6) and ((ARow > 0) and (ARow <= RowCount-1))then begin
      AEditor := edComboList;
      ClearComboString();
      Combobox.Items.Add('위탁');
      Combobox.Items.Add('현매');
    end;
    if (ARow > 0) and (ACol in [7..9, 11]) then begin
      AEditor := edFloat;
      //--grdMain.EditLink := FormControlEditLink1;
    end;
  end;
end;

procedure TBM210.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
        0 : AStyle := ssAlphabetic;
        1 : AStyle := ssAlphaNumeric;
     2..4 : AStyle := ssAlphabetic;
        5 : AStyle := ssFinancial;
        6 : AStyle := ssAlphabetic;
    7..11 : AStyle := ssFinancial;
  end;
end;

procedure TBM210.grdMainKeyPress(Sender: TObject; var Key: Char);
var
  iRow : integer;
begin
  if Key = #13 then begin
    Key := #0;
    with grdMain do begin
      if ((Col = 7) and (Floats[Col, Row] > 9999)) or
         ((Col = 8) and (Floats[Col, Row] > 9999)) or
         ((Col = 9) and (Floats[Col, Row] > 9999)) then begin
          edtFindGoods.Text := Cells[Col, Row];
          BeginUpdate;
          Floats[7, Row] := iValue7;
          Floats[8, Row] := iValue8;
          Floats[9, Row] := iValue9;
          Floats[10,Row] := iValue10;
          Floats[11,Row] := iValue11;
          EndUpdate;
          btnGoodsAppend.OnClick(Self);
      end else begin
        if (Col = 7) or (Col = 8) then begin
          iRow := Row;
          SelectRange(9, 9, 0, 0);
          Row := iRow;
          SetFocus;
        end else if Col = 9 then begin
          edtFindGoods.Clear;
          edtFindGoods.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM210.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  tmpCost : Extended;
const
  MathRoundMode: Word = $1B32;
begin
  //--ShowMessage(grdMain.Cells[9, grdMain.Row]);
  with grdMain do begin
    BeginUpdate;
    if Col = 7 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[8, Row] := Floats[7, Row] * (Floats[5, Row] / 100);
        if (edtFindBizCode.Text = '16467') or (edtFindBizCode.Text = '16989') or (edtFindBizCode.Text = '17025') or
           (edtFindBizCode.Text = '17119') or (edtFindBizCode.Text = '17330') or (edtFindBizCode.Text = '17362') or
           (edtFindBizCode.Text = '17371') or (edtFindBizCode.Text = '17391') or (edtFindBizCode.Text = '17393') or
           (edtFindBizCode.Text = '17409') or (edtFindBizCode.Text = '17710') then begin
          Floats[8, Row] := Trunc(Floats[8, Row] / 10) * 10;
        end;

        Floats[10, Row] := Floats[8, Row] * Floats[9, Row];
      end else begin
        Floats[7, Row] := iValue7;
        Floats[8, Row] := Floats[7, Row] * (Floats[5, Row] / 100);
        Floats[10, Row] := Floats[8, Row] * Floats[9, Row];
      end;
    end else if Col = 8 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[7, Row] := (Floats[8, Row] * 100) / Floats[5, Row];
        Floats[10, Row] := Floats[8, Row] * Floats[9, Row];
      end else begin
        Floats[8, Row] := iValue8;
        Floats[7, Row] := (Floats[8, Row] * 100) / Floats[5, Row];
        Floats[10, Row] := Floats[8, Row] * Floats[9, Row];
      end;
    end else if Col = 9 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[10, Row] := Floats[8, Row] * Floats[9, Row];
      end else begin
        Floats[9, Row] := iValue9;
        Floats[10, Row] := Floats[8, Row] * Floats[9, Row];
      end;
    end else if Col = 11 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[11, Row] := Floats[11, Row] * 1;
      end else begin
        Floats[11, Row] := iValue11;
      end;
    end;
    EndUpdate;
    UpdateSum;
  end;
end;

procedure TBM210.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM210.UpdateSum;
begin
  with grdMain do begin
    edtSummaryEa.Text := Add_Comma(FloatToStr(ColumnSum(9, SumRow+1, RowCount-1)));
    edtSummaryMoney.Text := Add_Comma(FloatToStr(ColumnSum(10, SumRow+1, RowCount-1)));
    edtSummaryVat.Text := Add_Comma(FloatToStr(ColumnSum(11, SumRow+1, RowCount-1)));
    edtTotalEa.Text := Add_Comma(FloatToStr(ColumnSum(9, 1, RowCount-1)));
    edtTotalMoney.Text := Add_Comma(FloatToStr(ColumnSum(10, 1, RowCount-1)));
    edtTotalVat.Text := Add_Comma(FloatToStr(Columnsum(11, 1, RowCount-1)));
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM210.WMSCANCODE(var message: TMessage);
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
