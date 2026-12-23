unit uBM145;

interface

uses
  GUnit, CPort,
  System.IniFiles, Vcl.Printers, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton,
  LMDButton, Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass;

type
  TBM145 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnCall: TLMDButton;
    btnPrint: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    edtFindGoodsName: TEdit;
    Label3: TLabel;
    btnFind: TLMDButton;
    LabelPanel: TLMDSimplePanel;
    Label4: TLabel;
    Label6: TLabel;
    grdLabel: TAdvStringGrid;
    Label7: TLabel;
    PrintDialog1: TPrintDialog;
    Memo1: TMemo;
    btnSerialPrint: TButton;
    btnUsbPrint: TButton;
    ComPort1: TComPort;
    Memo2: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure btnCallClick(Sender: TObject);
    procedure grdLabelCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdLabelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdLabelButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnPrintClick(Sender: TObject);
    procedure edtFindGoodsNameEnter(Sender: TObject);
    procedure btnSerialPrintClick(Sender: TObject);
    procedure btnUsbPrintClick(Sender: TObject);
  private
    { Private declarations }
    BarPrint : TiniFile;
    procedure BarcodePrint(nRow : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM145: TBM145;
  SQLText : string;

  {
  //--TSC TTP-243 Plus
  Procedure openport(PrinterName:PChar);stdcall;far;external 'c:\program files\alphasoft\tsclib.dll';
  Procedure closeport;external 'c:\program files\alphasoft\tsclib.dll';
  procedure sendcommand(Command:PChar);stdcall;far;external 'c:\program files\alphasoft\tsclib.dll';
  procedure setup(LabelWidth,LabelHeight,Speed,Density,Sensor,Vertical,Offset:PChar);stdcall;far;external 'c:\program files\alphasoft\tsclib.dll';
  procedure downloadpcx(Filename,ImageName:pchar);stdcall;far;external 'c:\program files\alphasoft\tsclib.dll';
  procedure barcode(X,Y,CodeType,Height,Readable,Rotation,Narrow,Wide,Code:string); stdcall; far; external 'c:\program files\alphasoft\tsclib.dll';
  procedure printerfont(X, Y, FontName, Rotation, Xmul, Ymul, Content:string);stdcall;far; external 'c:\program files\alphasoft\tsclib.dll';
  procedure clearbuffer; external 'c:\program files\alphasoft\tsclib.dll';
  procedure printlabel(NumberOfSet, NumberOfCopoy:pchar);stdcall; far; external 'c:\program files\alphasoft\tsclib.dll';
  procedure formfeed;external 'c:\program files\alphasoft\tsclib.dll';
  procedure nobackfeed;external 'c:\program files\alphasoft\tsclib.dll';
  procedure windowsfont(X, Y, FontHeight, Rotation, FontStyle,FontUnderline : integer; FaceName,TextContect:pchar);stdcall;far;external 'c:\program files\alphasoft\tsclib.dll';
  }

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3;

procedure TBM145.BarcodePrint(nRow: integer);
var
  sFontName, sTemp : string;
  sPrint : PString;
  Color : TColor;
  Style : TFontStyles;
  bFilePrint : boolean;

  Send, Str, Str1, Str2 : string;
  i : integer;
  BF : TextFile;
  sGoodsName, sPubName, sBarcode, sBarcodeText, sBizName, sPrice, sPubDate, sQuty : string;
  nPrintIndex : integer;
  xDeviceName : string;
begin
    sGoodsName := '이상한 수학책';
    sPubName := '출판사명';
    sBarcode := '1234567890123';
    sBarcodeText := '* ' + sBarcode + ' *';
    sBizName := '매입처명';
    sPrice := '25,000 원';
    sPubDate := '2020-04-04';
    sQuty := '2';
    try
      {
      str := '^XA'
           + '^ADN,20,7'
           + '^SEE:UHANGUL.DAT^FS'
           + '^CW1,E:KFONT3.FNT^CI26^FS'
           + '^FO200,25^A1N,30,30^FD' + sGoodsName + '^FS'
           + '^FO200,55^A1N,25,25^FD' + sPubName + '^FS'
           + '^FO280,85^B2N,50,N,N,N^BY2,3,50^FD' + sBarcode + '^FS'
           + '^FO320,140^A0N,25,25^FD' + sBarcodeText + '^FS'
           + '^FO200,170^A1N,30,25^FD' + sBizName + '^FS'
           + '^FO200,200^A0N,30,30^FD' + sPubDate + '^FS'
           + '^FO450,180^A1N,45,30^FD' + sPrice + '^FS'
           + '^PQ' + sQuty + ',1,1,Y'
           + '^XZ';
      }
      //--Printer.Printers

      WriteLn(BF, str);
    finally
      CloseFile(BF);
      //--Printer.EndDoc;
    end;

  {
  if MainForm.UserBranchCode = '201' then begin //--TSC TTP-243 Plus
    //--GoodsName
    str := copy(grdLabel.Cells[2, nRow],1,39);
    windowsfont(10, 16, 20, 0, 2, 0, '굴림체', PChar(Str));

    //-- Pub $ Biz
    str1 := grdLabel.Cells[3, nRow];
    str2 := grdLabel.Cells[4, nRow];
    str := str1;
    for i := 1 to 30 - Length(str1+str2) do str1 := str1 + ' ';
    Str := Str1 + Str2;
    windowsfont(10, 38, 20, 0, 2, 0, '굴림체', PChar(Str));

    //-- Barcode data
    if copy(grdLabel.Cells[1, nRow],1,1) = 'B' then str := '9' + Copy(grdLabel.Cells[1, nRow],2,11);
    if copy(grdLabel.Cells[1, nRow],1,1) = 'G' then str := '8' + Copy(grdLabel.Cells[1, nRow],2,11);
    barcode('64', '64', '25', '48', '0', '0', '2', '4', PChar(Str));
    str := grdLabel.Cells[1, nRow];
    printerfont('73', '112', '2', '0', '1', '1', PChar(Str));

    //-- OnCategory & Price
    str1 := Copy(grdLabel.Cells[6, nRow],1,12);
    str2 := Copy(grdLabel.Cells[7, nRow],1,8) + '원';
    str := str1;
    for i := 1 to 28-Length(Str1+Str2) do Str1 := Str1 + ' ';
    Str := Str1 + Str2;
    windowsfont(10, 136, 20, 0, 2, 0, '굴림체', PChar(Str));

    str := format('%4.4d',[grdLabel.Ints[8, nRow]]);
    printlabel('1', PChar(Str));

    nobackfeed;
    clearbuffer;
  end else if MainForm.UserBranchCode = '203' then begin //--TSC TTP-243
    //--GoodsName
    str := copy(grdLabel.Cells[2, nRow],1,39);
    windowsfont(10, 16, 20, 0, 2, 0, '굴림체', PChar(Str));

    //-- Pub $ Biz
    str1 := grdLabel.Cells[3, nRow];
    str2 := grdLabel.Cells[4, nRow];
    str := str1;
    for i := 1 to 30 - length(str1+str2) do str1 := str1 + ' ';
    Str := Str1 + Str2;
    windowsfont(10, 38, 20, 0, 2, 0, '굴림체', PChar(Str));

    //-- Barcode data
    if copy(grdLabel.cells[1, nRow],1,1) = 'B' then str := '9' + copy(grdLabel.cells[1, nRow],2,11);
    if copy(grdLabel.cells[1, nRow],1,1) = 'G' then str := '8' + copy(grdLabel.cells[1, nRow],2,11);
    barcode('64', '64', '25', '48', '0', '0', '2', '4', PChar(Str));
    str := grdLabel.cells[1, nRow];
    printerfont('73', '112', '2', '0', '1', '1', PChar(Str));
    //-- OnCategory & Price
    str1 := copy(grdLabel.cells[6, nRow],1,12);
    str2 := copy(grdLabel.cells[7, nRow],1,8) + '원';
    str := str1;
    for i := 1 to 28-Length(Str1+Str2) do Str1 := Str1 + ' ';
    Str := Str1 + Str2;
    windowsfont(10, 136, 20, 0, 2, 0, '굴림체', PChar(Str));

    str := format('%4.4d',[grdLabel.ints[8, nRow]]);
    printlabel('1', PChar(Str));

    nobackfeed;
    clearbuffer;
  end else begin
    Send := #27 + '@f01' + #27 + 'a01' + '0185' + '0215' + #13;
    iComPort1.WriteString(Send);

    //--Format No 1
    Send := #27 + 'f01' + #13;
    iComPort1.WriteString(Send);

    //-- Barcode data
    str := '12' + '0070' + '02';
    Send := #27 + 'bs' + '01' + '02' + '0f' + '0170' + '0010' + str
            + '1' + '0' + '00' + '0' + #13;
    iComPort1.WriteString(Send);

    if copy(grdLabel.cells[1, nRow],1,1) = 'B' then str := '9' + copy(grdLabel.cells[1, nRow],2,11);
    if copy(grdLabel.cells[1, nRow],1,1) = 'G' then str := '8' + copy(grdLabel.cells[1, nRow],2,11);
    Send := #27 + 'bw' + '01' + '02' + str + #13;
    iComPort1.WriteString(Send);

    //-- Goods
    Send := #27 + 'ds' + '01' + '03' + '02' + '0130' + '0110' + '40' + '11'
          + '00' + '0' + '01' + #13;
    iComPort1.WriteString(Send);

    str := copy(grdLabel.cells[2, nRow],1,39);
    for i := 1 to 39-length(str) do str := str + ' ';
    str := str + '.';
    Send := #27 + 'dw' + '01' + '03' + str + #13;
    iComPort1.WriteString(Send);

    //-- Pub $ Biz
    str1 := copy(grdLabel.cells[3, nRow],1,20);
    str2 := copy(grdLabel.cells[4, nRow],1,20);
    str := str1;
    for i := 1 to 40 - length(str1+str2) do str := str + ' ';
    str := str + str2;
    Send := #27 + 'ds' + '01' + '04' + '02' + '0130' + '0130' + '40' + '11'
          + '00' + '0' + '01' + #13;
    iComPort1.WriteString(Send);

    Send := #27 + 'dw' + '01' + '04' + str + #13;
    iComPort1.WriteString(Send);

    //-- OnCategory & Price
    str1 := copy(grdLabel.cells[6, nRow],1,12);
    str2 := copy(grdLabel.cells[7, nRow],1,8);
    str := str1;
    for i := 1 to 20 - length(str1+str2) do str := str + ' ';
    str := str + str2;
    Send := #27 + 'ds' + '01' + '05' + '02' + '0130' + '0150' + '20' + '21'
          + '00' + '0' + '01' + #13;
    iComPort1.WriteString(Send);

    Send := #27 + 'dw' + '01' + '05' + str + #13;
    iComPort1.WriteString(Send);

    str := format('%4.4d',[grdLabel.ints[8, nRow]]);
    Send := #27 + 'q' + str + #13;
    iComPort1.WriteString(Send);
  end;
  }
end;

procedure TBM145.btnCallClick(Sender: TObject);
var
  i, nRow, Count: integer;
begin
  nRow := grdMain.Row;
  if grdMain.Cells[1, nRow] = '' then Exit;

  with grdLabel do begin

    for i := 1 to RowCount do begin
      if Cells[1, i] = grdMain.Cells[9, nRow] then begin
        if Cells[4, i] = grdMain.Cells[4, nRow] then begin
          Application.MessageBox('이미 목록에 있는 도서입니다.!' +#13+#13 +'수량만 추가해주세요.!' , '확인', MB_OK);
          Exit;
        end;
      end;
    end;

    if Length(Trim(Cells[1, 1])) <> 0 then AddRow;

    BeginUpdate;
    Cells[0, RowCount-1] := IntToStr(RowCount-1) ;
    Cells[1, RowCount-1] := grdMain.Cells[9, nRow];
    Cells[2, RowCount-1] := grdMain.Cells[1, nRow];
    Cells[3, RowCount-1] := grdMain.Cells[2, nRow];
    Cells[4, RowCount-1] := grdMain.Cells[4, nRow];
    Cells[5, RowCount-1] := grdMain.Cells[5, nRow];
    Cells[6, RowCount-1] := grdMain.Cells[6, nRow];
    Floats[7,RowCount-1] := grdMain.Floats[7,nRow];
    Floats[8,RowCount-1] := 1;
    AddButton(9, RowCount-1, 32, 19, '취소', AdvGrid.haCenter, AdvGrid.vaCenter);
    EndUpdate;

    Row := RowCount-1;
    SetFocus;
  end;
end;

procedure TBM145.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM145.btnFindClick(Sender: TObject);
var
  i : integer;
  CodeFlag : TCodeFlag;
  BarcodeString, GoodsString : string;
begin
  if Length(Trim(edtFindGoodsName.Text)) = 0 then begin
    Application.MessageBox('검색조건을 지정해주세요!', '확인', MB_OK);
    edtFindGoodsName.SetFocus();
    Exit;
  end;

  GoodsString := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select distinct g.goodscode, g.name as gname, g.writer, p.name as pname, '
             + '  nvl(s.name,''.'') as bname, o1.oncate1_name oname1, o2.oncate2_name oname2, g.price '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             + '  (select s.goodscode, b.name from stock s, biz b '
             + '   where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '     and s.bizcode = b.bizcode) s '
             + 'where g.use_flag = ''Y'' '
             + '  and g.goodscode = s.goodscode(+) '
             + '  and g.pubcode = p.pubcode '
             + '  and g.book_or_not = o1.oncate_kind '
             + '  and g.oncate1_code = o1.oncate1_code '
             + '  and g.book_or_not = o2.oncate_kind '
             + '  and g.oncate1_code = o2.oncate1_code '
             + '  and g.oncate2_code = o2.oncate2_code ';
    BarcodeString := Code_Divergence(edtFindGoodsName.Text, CodeFlag);
    if CodeFlag = cd_ERROR then begin
      Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
      Exit;
    end;
    case CodeFlag of
      cd_OLD, cd_INBOOK, cd_INGOODS :
        SQLText := SQLText + '  and g.goodscode = ''' + BarcodeString + ''' ';
      cd_Name : SQLText := SQLText + '  and g.name like ''' + edtFindGoodsName.Text + '%'' ';
      cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
        SQLText := SQLText + '  and g.barcode = ''' + BarcodeString + ''' ';
      cd_MBOOKS :
        SQLText := SQLText + '  and g.barcode = ''' + BarcodeString + ''' ';
    end;
    SQLText := SQLText + ' order by gname ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;

    if dm1.OraQuery3.RecordCount = 0 then begin
      Application.MessageBox('조건에 맞는 상품이 없습니다.!', '확인', MB_OK);
      edtFindGoodsName.SetFocus;
      grdMain.RowCount := 2;
      Exit;
    end;

    with grdMain, dm1.OraQuery3 do begin
      BeginUpdate;
      RowCount := RecordCount+1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := FieldByName('gname').asstring;
        Cells[2, i] := FieldByName('pname').asstring;
        Cells[3, i] := FieldByName('writer').asstring;
        Cells[4, i] := FieldByName('bname').asstring;
        Cells[5, i] := FieldByName('oname1').asstring;
        Cells[6, i] := FieldByName('oname2').asstring;
        Floats[7,i] := FieldByName('price').AsCurrency;
        Cells[9, i] := FieldByName('GoodsCode').asstring;
        Next;
      end;
      EndUpdate;
      Row := 1;
      grdMain.SetFocus;
    end;
  finally
    screen.Cursor := crdefault;
  end;
end;

procedure TBM145.btnPrintClick(Sender: TObject);
var
  i: integer;
  xString : AnsiString;
  xPrinterPort, xPrinterBaud : string;
  sGoodsName, sPubName, sBarcode, sBarcodeText, sBizName, sPrice, sPubDate, sQuty : Ansistring;
begin
  btnSerialPrint.OnClick(Self);
  ShowMessage('슬립지를 발행하였습니다');
  GridClear(grdLabel);
  edtFindGoodsName.SetFocus;
end;

procedure TBM145.btnSerialPrintClick(Sender: TObject);
var
  i: integer;
  xString : AnsiString;
  xPrinterPort, xPrinterBaud : string;
  sGoodsName, sPubName, sBarcode, sBarcodeText, sBizName, sPrice, sPubDate, sQuty : Ansistring;
begin
  if grdLabel.Cells[1, 1] = '' then begin
    Application.MessageBox('슬립지 발행할 도서를 선택해 주세요!', '확인', IDOK);
    Exit;
  end else if Application.MessageBox('발행하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then begin
    Exit;
  end;

  with grdLabel do begin
    for i := 1 to RowCount-1 do begin
      if (Cells[8, i] = '') or (Cells[8, i] = '0') then begin
        Application.MessageBox('발행할 슬립지 수량을 지정해 주세요!', '확인', IDOK);
        Exit;
      end;
    end;
  end;

  BarPrint := TiniFile.Create(ExtractFilePath(ParamStr(0))+'BarScanner.ini');
  xPrinterPort := BarPrint.ReadString('GT800_SECURE','Port','');
  xPrinterBaud := BarPrint.ReadString('GT800_SECURE','Rate','');
  BarPrint.Free;

  try
    if ComPort1.Connected then ComPort1.Close;
    ComPort1.Close;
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

  if not ComPort1.Connected then ComPort1.Open;

  with grdLabel do begin
    for i := 1 to RowCount-1 do begin
      sGoodsName := Copy(Cells[2, i],1,50);
      sPubName := Cells[3, i];
      sBarcode := Cells[1, i];
      sBarcodeText := '* ' + Cells[1, i] + ' *';
      sPrice := Cells[7, i] + '원';
      sQuty := IntToStr(Ints[8, i]);

      if MainForm.UserBranchCode = '401' then begin
        xString := '^XA'
                 + '^BY2,2.0^FS'
                 + '^SEE:UHANGUL.DAT^FS'
                 + '^CW1,E:KFONT3.FNT^CI26^FS'
                 + '^FO090,025^A1N,30,30^FD' + sGoodsName + '^FS'
                 + '^FO090,065^A1N,26,26^FD' + sPubName + '^FS'
                 + '^FO120,100^B3N,N,50,N^FD' + sBarcode + '^FS'
                 + '^FO185,160^A0N,30,30^FD' + sBarcodeText + '^FS'
                 + '^FO360,200^A1N,35,35^FD' + sPrice + '^FS'
                 + '^PQ' + sQuty + ',1,1,Y'
                 + '^XZ';
      end else if MainForm.UserBranchCode = '402' then begin
        xString := '^XA'
                 + '^BY2,2.0^FS'
                 + '^SEE:UHANGUL.DAT^FS'
                 + '^CW1,E:KFONT3.FNT^CI26^FS'
                 + '^FO190,025^A1N,30,30^FD' + sGoodsName + '^FS'
                 + '^FO190,065^A1N,26,26^FD' + sPubName + '^FS'
                 + '^FO220,100^B3N,N,50,N^FD' + sBarcode + '^FS'
                 + '^FO285,160^A0N,30,30^FD' + sBarcodeText + '^FS'
                 + '^FO360,200^A1N,35,35^FD' + sPrice + '^FS'
                 + '^PQ' + sQuty + ',1,1,Y'
                 + '^XZ';
      end else if MainForm.UserBranchCode = '405' then begin
        xString := '^XA'
                 + '^BY2,2.0^FS'
                 + '^SEE:UHANGUL.DAT^FS'
                 + '^CW1,E:KFONT3.FNT^CI26^FS'
                 + '^FO190,025^A1N,30,30^FD' + sGoodsName + '^FS'
                 + '^FO190,065^A1N,26,26^FD' + sPubName + '^FS'
                 + '^FO220,100^B3N,N,50,N^FD' + sBarcode + '^FS'
                 + '^FO285,160^A0N,30,30^FD' + sBarcodeText + '^FS'
                 + '^FO360,200^A1N,35,35^FD' + sPrice + '^FS'
                 + '^PQ' + sQuty + ',1,1,Y'
                 + '^XZ';

      end else if MainForm.UserBranchCode = '201' then begin
      {--sac
        xString := '^Q50,0,2' + #13
                 + '^W50' + #13
                 + '^S6' + #13
                 + '^H10' + #13
                 + '^R10' + #13
                 + '~D8,27,00,8,39,36' + #13
                 + '^L' + #13
                 + 'AC,100,10,1,1,1,0,PRINTER' + #13
                 + 'AC,100,50,1,1,1,0,^D' + #13
                 + 'AC,100,100,1,1,1,0,^T' + #13
                 + 'BB,100,150,3,3,100,0,1,1234567' + #13
                 + 'E' + #13;
        }
        {
        ^Q100,3
        ^W102
        ^H10
        ^P1
        ^S6
        ^AD
        ^C1
        ^R0
        ~Q+0
        ^O0
        ^D0
        ^E12
        ~R255
        ^XSET,ROTATION,0
        ^L
        Dy2-me-dd
        Th:m:s
        BA3,138,100,2,6,80,0,1,1234
        W168,300,5,2,M,8,5,11,0
        01234566789
        E
        }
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
      end else begin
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
      end;
      ComPort1.WriteAnsiStr(xString);
      Sleep(1000);
    end;
    if ComPort1.Connected then ComPort1.Close;

    {
    if MainForm.UserBranchCode = '201' then begin  //--TSC TTP-243 Plus
      closeport;
      openport('TSC TTP-243 Plus');
      clearbuffer;
      setup('40', '22', '2', '10', '3', '3', '0');
      for i := 1 to RowCount-1 do BarCodePrint(i);
      formfeed;
      closeport;
    end else if MainForm.UserBranchCode = '203' then begin  //--TSC TTP-243
      closeport;
      openport('TSC TTP/TDP-243(E)');
      setup('40', '22', '2', '10', '3', '3', '0');
      clearbuffer;
      for i := 1 to RowCount-1 do BarCodePrint(i);
      formfeed;
      closeport;
    end;
    }
  end;
end;

procedure TBM145.btnUsbPrintClick(Sender: TObject);
var
 PrinterList : TStringList;
 LPrinter : TPrinter;
 PrintFile : TextFile;

 str : AnsiString;
 i: integer;
 DataLine : array[1..11] of AnsiString;
 sGoodsName, sPubName, sBarcode, sBarcodeText, sBizName, sPrice, sPubDate, sQuty : Ansistring;
begin
  try
    PrinterList := TStringList.Create;
    PrinterList.Assign(Printer.Printers);
    Printer.PrinterIndex := 0;  //--PrinterList.IndexOf(xDeviceName1);
    Printer.Orientation := poPortrait;
  finally
    Showmessage(printerlist[0]);
    PrinterList.Free;
  end;

  sGoodsName := '이상한 수학책';
  sPubName := '출판사명';
  sBarcode := '1234567890123';
  sBarcodeText := '* ' + sBarcode + ' *';
  sBizName := '매입처명';
  sPrice := '25,000원';
  sPubDate := '2020-04-04';
  sQuty := '1';

  try
    //--AssignFile(PrintFile, 'LPT1');
    AssignPrn(PrintFile);
    Rewrite(PrintFile);
    try
      str := '^XA'
           + '^BY2,2.0^FS'
           + '^SEE:UHANGUL.DAT^FS'
           + '^CW1,E:KFONT3.FNT^CI26^FS'
           + '^FO080,025^A1N,35,35^FD' + sGoodsName + '^FS'
           + '^FO080,065^A1N,30,30^FD' + sPubName + '^FS'
           + '^FO110,100^B3N,N,50,N^FD' + sBarCode + '^FS'
           + '^FO165,160^A0N,30,30^FD' + sBarcodeText + '^FS'
           + '^FO350,190^A1N,35,35^FD' + sPrice + '^FS'
           + '^PQ' + sQuty + ',1,1,Y'
           + '^XZ';
      WriteLn(PrintFile, str);
      //--Sleep(1000);
    except
      CloseFile(PrintFile);
    end;
  finally
    //--Printer.EndDoc;
    CloseFile(PrintFile);
  end;

  DataLine[1] := '^XA';
  DataLine[2] := '^BY2,2.0^FS';
  DataLine[3] := '^SEE:UHANGUL.DAT^FS';
  DataLine[4] := '^CW1,E:KFONT3.FNT^CI26^FS';
  DataLine[5] := '^FO080,025^A1N,35,35^FD' + sGoodsName + '^FS';
  DataLine[6] := '^FO080,065^A1N,30,30^FD' + sPubName + '^FS';
  DataLine[7] := '^FO110,100^B3N,N,50,N^FD' + sBarCode + '^FS';
  DataLine[8] := '^FO165,160^A0N,30,30^FD' + sBarcodeText + '^FS';
  DataLine[9] := '^FO350,190^A1N,35,35^FD' + sPrice + '^FS';
  DataLine[10] := '^PQ' + sQuty + ',1,1,Y';
  DataLine[11] := '^XZ';

  //--Printers.Printer.PrinterIndex := 0;
  AssignPrn(PrintFile);
  ReWrite(PrintFile);
  for i := 1 to 11 do begin
    WriteLn(PrintFile, DataLine[i]);
  end;
  CloseFile(PrintFile);
end;

procedure TBM145.edtFindGoodsNameEnter(Sender: TObject);
begin
  edtFindGoodsName.Clear;
end;

procedure TBM145.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM145.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM145.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(8, 20);
end;

procedure TBM145.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then btnFindClick(Self);
end;

procedure TBM145.FormShow(Sender: TObject);
begin
  edtFindGoodsName.SetFocus;
end;

procedure TBM145.grdLabelButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdLabel.SelectRows(ARow, 1);
  with grdLabel do begin
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(0);
      end;
    end;
  end;
end;

procedure TBM145.grdLabelCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol in [8, 9] then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM145.grdLabelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [7, 8]) then HAlign := taRightJustify;
end;

procedure TBM145.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnCall.OnClick(Self);
end;

procedure TBM145.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 7) then HAlign := taRightJustify;
end;

procedure TBM145.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  Enter_Key(Sender, Key);
end;

procedure TBM145.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
