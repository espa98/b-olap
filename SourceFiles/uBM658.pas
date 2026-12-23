unit uBM658;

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
  LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM658 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    edtFindBizCode: TEdit;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    btnSelect: TLMDButton;
    btnSelectCancel: TLMDButton;
    OpenDialog1: TOpenDialog;
    AdvGridExcelIO2: TAdvGridExcelIO;
    btnExcelFileOpen: TLMDButton;
    btnDataModify: TButton;
    Label2: TLabel;
    cmbbxKind: TComboBox;
    btnBizChange: TLMDButton;
    btnPubChange: TLMDButton;
    chkbxVatKind: TLMDCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnSelectClick(Sender: TObject);
    procedure btnSelectCancelClick(Sender: TObject);
    procedure btnBizChangeClick(Sender: TObject);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnExcelFileOpenClick(Sender: TObject);
    procedure btnDataModifyClick(Sender: TObject);
    procedure btnPubChangeClick(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBranchCode, xExcelOpenFileName : string;
  public
    { Public declarations }
  end;

var
  BM658: TBM658;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind3, uBizFind1, uPubFind1;

procedure TBM658.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..16] then Format.Format := '#,##0';
end;

procedure TBM658.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0 .. 3, 5, 6, 17] then ExportCellAsString := True;
  if GridCol in [4, 7..16] then ExportCellAsString := False;
end;

procedure TBM658.btnBizChangeClick(Sender: TObject);
begin
  BizFind3 := TBizFind3.Create(Self);
  try
    BizFind3.txtSelectName := '';  //--edtFindBizName.Text;
    BizFind3.ShowModal;
  finally
    if BizFind3.ModalResult = mrOk then begin
      edtFindBizName.Text := BizFind3.txtSelectName;
      edtFindBizCode.Text := BizFind3.txtSelectCode;
    end else begin
      edtFindBizName.Clear;
      edtFindBizCode.Clear;
    end;
    BizFind3.Free;
  end;
end;

procedure TBM658.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM658.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM658.btnExcelFileOpenClick(Sender: TObject);
var
  i : integer;
begin
  if OpenDialog1.Execute then grdDetail.LoadFromXLS(OpenDialog1.FileName);
  xExcelOpenFileName := OpenDialog1.FileName;

  grdDetail.InsertCols(3,1);

  grdDetail.RemoveCols(7, grdDetail.ColCount-6);
  for i := 1 to 7 do grdDetail.AddColumn;

  grdDetail.Cells[0, 0] := '바코드';
  grdDetail.Cells[1, 0] := '상품명';
  grdDetail.Cells[2, 0] := '제작사코드';
  grdDetail.Cells[3, 0] := '제작사명';
  grdDetail.Cells[4, 0] := '정가';
  grdDetail.Cells[5, 0] := '공급율';
  grdDetail.Cells[6, 0] := '분류구분';

  grdDetail.Cells[7, 0] := '상품코드';
  grdDetail.Cells[8, 0] := '바코드';
  grdDetail.Cells[9, 0] := '상품명';
  grdDetail.Cells[10,0] := '제작사명';
  grdDetail.Cells[11,0] := '정가(판매가)';
  grdDetail.Cells[12,0] := '확인';
  grdDetail.Cells[13,0] := '구분';

  grdDetail.AutoSizeColumns(True, 10);

  grdDetail.ColWidths[0] := 100;
  grdDetail.ColWidths[1] := 300;
  grdDetail.ColWidths[2] := 70;
  grdDetail.ColWidths[3] := 100;
  grdDetail.ColWidths[4] := 50;
  grdDetail.ColWidths[5] := 45;
  grdDetail.ColWidths[6] := 70;

  grdDetail.ColWidths[7] := 100;
  grdDetail.ColWidths[8] := 100;
  grdDetail.ColWidths[9] := 300;
  grdDetail.ColWidths[10] := 100;
  grdDetail.ColWidths[11] := 90;
  grdDetail.ColWidths[12] := 50;
  grdDetail.ColWidths[13] := 50;

  btnDataModify.OnClick(Self);
end;

procedure TBM658.btnFindClick(Sender: TObject);
var
  i, nIndex : integer;
  SQLText : string;
  xBook_or_not, xTaxKind, xDetailKind, xBarcode, xOncate1_code, xOncate2_code, xOncate_code : string;
  NewGoodsCode, xKindCheck : string;
begin
  nIndex := 0;
  xBook_or_not := IntToStr(cmbbxKind.ItemIndex+1);

  if Trim(edtFindBizCode.Text) = '' then begin
    Application.MessageBox('매입처명/코드를 확인해주세요!!.', '경고', MB_OK);
    Exit;
  end;

  for i := 1 to grdDetail.RowCount-1 do begin

    if Trim(grdDetail.Cells[0, i]) = '' then Continue;

    SQLText := 'select * from pub where pubcode = ''' + StringReplace(Trim(grdDetail.Cells[2, i]), ' ', '', [rfReplaceAll]) + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 1 then begin
        grdDetail.Row := i;
        grdDetail.SetFocus;
        Application.ProcessMessages;

        Application.MessageBox('제작사코드/명을 확인해주세요!!.', '경고', MB_OK);
        Exit;
      end;
    end;

  end;

  for i := 1 to grdDetail.RowCount-1 do begin

    grdDetail.Row := i;
    grdDetail.SetFocus;
    Application.ProcessMessages;

    if Trim(grdDetail.Cells[0, i]) = '' then Continue;

    dm1.OraSession1.StartTransaction;
    try
      if (grdDetail.Cells[13, i] = 'U') then begin
        //--Goods
        {
        SQLText := 'select * from goods where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            if Trim(FieldByName('name').AsString) <> Trim(grdDetail.Cells[1, i]) then begin
              SQLText := 'update goods set name = ''' + StringReplace(grdDetail.Cells[1, i], '''', '''''', [rfReplaceAll]) + ''' '
                       + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if FieldByName('price').AsInteger <> grdDetail.Ints[4, i] then begin
              SQLText := 'update goods set price = ' + FloatToStr(grdDetail.Floats[4, i]) + ' '
                       + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if FieldByName('book_or_not').AsString <> xBook_or_not then begin
              SQLText := 'update goods set book_or_not = ''' + xBook_or_not + ''' '
                       + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if FieldByName('pubcode').AsString <> grdDetail.Cells[2, i] then begin
              SQLText := 'update goods set pubcode = ''' + grdDetail.Cells[2, i] + ''' '
                       + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if FieldByName('oncate1_code').AsString <> Copy(grdDetail.Cells[6, i],2,2) then begin
              SQLText := 'update goods set oncate1_code = ''' + Copy(grdDetail.Cells[6, i],2,2) + ''' '
                       + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if FieldByName('oncate2_code').AsString <> Copy(grdDetail.Cells[6, i],4,2) then begin
              SQLText := 'update goods set oncate2_code = ''' + Copy(grdDetail.Cells[6, i],4,2) + ''' '
                       + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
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

        //--GoodsRate
        SQLText := 'select * from goodsrate '
                 + 'where goodscode = ''' + grdDetail.Cells[7, i] + ''' '
                 + '  and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                     + '  reg_date, emp_no, event_price) '
                     + ' values('
                     + ' ''' + grdDetail.Cells[7, i] + ''', '
                     + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                     + ' '   + Remove_Comma(grdDetail.Cells[4, i]) + ', '
                     + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + ' ''' + MainForm.UserCode + ''', '
                     + ' 0)';
          end else begin
            SQLText := 'update goodsrate set '
                     + '  wcost_or_rprice = ' + Remove_Comma(grdDetail.Cells[4, i]) + ', '
                     + '  emp_no = ''' + MainForm.UserCode + ''', '
                     + '  mod_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                     + ' where goodscode = ''' + grdDetail.Cells[7, i] + ''' '
                     + '   and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;

        //--stock
        SQLText := 'select * from stock '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount <> 0 then begin
            SQLText := 'delete from stock '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, buy_rate, '
                 + '  commit_ea, sellout_ea, cashbuy_ea, deli_ea, return_ea, use_check) '
                 + ' values('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + edtFindBizCode.Text + ''', '
                 + ' ''' + grdDetail.Cells[7, i] + ''', '
                 + '  ''1'', '
                 + '   ' + IntToStr(grdDetail.Ints[5, i]) + ', '
                 + ' 0, 0, 0, 0, 0, '
                 + ' ''0'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--stock_summary
        SQLText := 'select * from stock_summary '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount <> 0 then begin
            SQLText := 'delete from stock_summary '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        SQLText := 'insert into stock_summary (branchcode, goodscode, sum1_ea, sum2_ea) '
                 + 'values ( '
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + grdDetail.Cells[7, i] + ''', '
                 + ' 0, 0) ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

      end else if grdDetail.Cells[13, i] = 'N' then begin

        NewGoodsCode := xBook_or_not;

        SQLText := 'select max(goodscode) from goods where goodscode like ''' + NewGoodsCode + '%'' ';
        with dm1.OraQuery2 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;

        if (dm1.OraQuery2.RecordCount <= 0) or (dm1.OraQuery2.FieldByName('max(goodscode)').asString = '') then begin
          NewGoodsCode := NewGoodsCode + '00000000001';
        end else begin
          NewGoodsCode := FloatToStr(dm1.OraQuery2.FieldByName('max(goodscode)').AsFloat + 1);
        end;

        if xBook_or_not = '2' then begin
          xKindCheck := '음반';
          xDetailKind := '4';
        end;
        if xBook_or_not = '3' then begin
          xKindCheck := '문구';
          xDetailKind := '7';
        end;
        if xBook_or_not = '4' then begin
          xKindCheck := '잡화';
          xDetailKind := '7';
        end;

        xTaxKind := '1';
        if chkbxVatKind.Checked then xTaxKind := '0';

        //--Goods
        SQLText := 'insert into goods (goodscode, barcode, slip_flag, pubcode, '
                 + ' name, cate1_code, cate2_code, oncate1_code, oncate2_code, obj_code, '
                 + ' writer, translator, price, edition, pub_date, soldout_flag, book_or_not, use_flag, '
                 + ' reg_date, emp_no, event_rate, goods_point, goods_size, page_no, '
                 + '  tax_kind, goods_div, goods_detail, goods_sale) '
                 + ' values('
                 + ' ''' + NewGoodsCode + ''', '
                 + ' ''' + Trim(grdDetail.Cells[0, i]) + ''', '
                 + ' ''1'', '
                 + ' ''' + grdDetail.Cells[2, i] + ''', '
                 + ' ''' + StringReplace(Trim(grdDetail.Cells[1, i]),'''','''''',[rfReplaceAll]) + ''', '
                 + ' ''00'', '
                 + ' ''00'', '
                 + ' ''' + Copy(grdDetail.Cells[6, i],2,2) + ''', '
                 + ' ''' + Copy(grdDetail.Cells[6, i],4,2) + ''', '
                 + '   0, '
                 + ' ''' + xKindCheck + ''', '
                 + ' '''', '
                 + ' '   + FloatToStr(grdDetail.Floats[4, i]) + ', '
                 + ' '''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''0'', '
                 + ' ''' + xBook_or_not +''', '
                 + ' ''Y'', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''master'', '
                 + ' 0, '
                 + ' 0, '
                 + ' 0, '
                 + ' 0, '
                 + ' ''' + xTaxKind + ''', '
                 + ' ''0'', '
                 + ' ''' + xDetailKind +''', '
                 + ' ''1'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--GoodsRate
        SQLText := 'select * from goodsrate '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount <> 0 then begin
            SQLText := 'delete from goodsrate '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                 + ' reg_date, emp_no, event_price) '
                 + ' values('
                 + ' ''' + NewGoodsCode + ''', '
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' '   + Remove_Comma(grdDetail.Cells[4, i]) + ', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''master'', '
                 + ' 0)';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--stockmanage
        SQLText := 'select * from stockmanage '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount <> 0 then begin
            SQLText := 'delete from stockmanage '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        SQLText := 'insert into stockmanage (branchcode, goodscode, last_buyrate, '
                 + '  displaycode2, displaycode1) '
                 + ' values('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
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

        //--stock
        SQLText := 'select * from stock '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount <> 0 then begin
            SQLText := 'delete from stock '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, buy_rate, '
                 + '  commit_ea, sellout_ea, cashbuy_ea, deli_ea, return_ea, use_check) '
                 + ' values('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + '  ''' + edtFindBizCode.Text + ''', '
                 + ' ''' + NewGoodsCode + ''', '
                 + '  ''1'', '
                 + ' ' + IntToStr(grdDetail.Ints[5, i]) + ', '
                 + ' 0, 0, 0, 0, 0, '
                 + ' ''0'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--stock_summary
        SQLText := 'select * from stock_summary '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount <> 0 then begin
            SQLText := 'delete from stock_summary '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + grdDetail.Cells[7, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        SQLText := 'insert into stock_summary (branchcode, goodscode, sum1_ea, sum2_ea) '
                 + ' values('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + NewGoodsCode + ''', '
                 + ' 0, 0) ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('상품정보 등록에 실패하였습니다.', '확인', MB_OK);
      Exit;
    end;
  end;
  Application.MessageBox('상품정보가 등록되었습니다.', '확인', MB_OK);
end;

procedure TBM658.btnPubChangeClick(Sender: TObject);
var
  i : integer;
begin
  PubFind1 := TPubFind1.Create(Self);
  try
    PubFind1.txtSelectName := '';  //--edtFindBizName.Text;
    PubFind1.ShowModal;
  finally
    if PubFind1.ModalResult = mrOk then begin
      with grdDetail do begin
        BeginUpdate;
        for i := 1 to RowCount-1 do begin
          if Trim(Cells[0, i]) = '' then Continue;
          if Trim(Cells[3, i]) = '' then begin
            Cells[2, i] := PubFind1.txtSelectCode;
            Cells[3, i] := PubFind1.txtSelectName;
          end;
        end;
        EndUpdate;
      end;
    end;
    PubFind1.Free;
  end;
  btnDataModify.OnClick(Self);
end;

procedure TBM658.btnSelectCancelClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(9, i, False);
    end;
    EndUpdate;
  end;
end;

procedure TBM658.btnSelectClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(9, i, True);
    end;
    EndUpdate;
  end;
end;

procedure TBM658.btnDataModifyClick(Sender: TObject);
var
  i : integer;
begin
  for i := 1 to grdDetail.RowCount-1 do begin
    grdDetail.Row := i;
    grdDetail.SetFocus;

    if Trim(grdDetail.Cells[0, i]) = '' then Continue;

    SQLText := 'select * from pub '
             + 'where pubcode = ''' + StringReplace(Trim(grdDetail.Cells[2, i]), ' ', '', [rfReplaceAll]) + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        grdDetail.Cells[3, i] := FieldByName('name').AsString;
      end else begin
        grdDetail.Cells[3, i] := '';
      end;
    end;

    if Trim(grdDetail.Cells[6, i]) = '' then begin
      if cmbbxKind.ItemIndex = 1 then begin
        grdDetail.Cells[6, i] := '21199';
      end else if cmbbxKind.ItemIndex = 2 then begin
        grdDetail.Cells[6, i] := '31199';
      end else if cmbbxKind.ItemIndex = 3 then begin
        grdDetail.Cells[6, i] := '40499';
      end;
    end else begin
      SQLText := 'select * from onlinecategory2 '
               + 'where oncate_kind = ''' + Copy(Trim(grdDetail.Cells[6, i]),1,1) + ''' '
               + '  and oncate1_code = ''' + Copy(Trim(grdDetail.Cells[6, i]),2,2) + ''' '
               + '  and oncate2_code = ''' + Copy(Trim(grdDetail.Cells[6, i]),4,2) + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 1 then begin
          if cmbbxKind.ItemIndex = 1 then begin
            grdDetail.Cells[6, i] := '21199';
          end else if cmbbxKind.ItemIndex = 2 then begin
            grdDetail.Cells[6, i] := '31199';
          end else if cmbbxKind.ItemIndex = 3 then begin
            grdDetail.Cells[6, i] := '40499';
          end;
        end;
      end;
    end;

    SQLText := 'select * from goods '
             + 'where barcode = ''' + StringReplace(Trim(grdDetail.Cells[0, i]), ' ', '', [rfReplaceAll]) + ''' '
             + '  and name = ''' + StringReplace(Trim(grdDetail.Cells[1, i]), '''', '''''', [rfReplaceAll]) + ''' '
             + '  and pubcode = ''' + grdDetail.Cells[2, i] + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        grdDetail.Cells[7, i] := FieldByName('goodscode').AsString;
        grdDetail.Cells[8, i] := FieldByName('barcode').AsString;
        grdDetail.Cells[9, i] := FieldByName('name').AsString;

        SQLText := 'select * from pub where pubcode = ''' + FieldByName('pubcode').AsString + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            grdDetail.Cells[10, i] := FieldByName('name').AsString;
          end else begin
            grdDetail.Cells[10, i] := '';
          end;
        end;

        grdDetail.Cells[11, i] := FieldByName('price').AsString;
        grdDetail.Cells[12,i] := '기존';
        grdDetail.Cells[13,i] := 'U';
      end else if RecordCount > 1 then begin
        SQLText := 'select * from goods '
                 + 'where barcode = ''' + StringReplace(Trim(grdDetail.Cells[0, i]), ' ', '', [rfReplaceAll]) + ''' '
                 + '  and price = ''' + StringReplace(Trim(grdDetail.Cells[4, i]), ' ', '', [rfReplaceAll]) + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount > 0 then begin
            grdDetail.Cells[7, i] := FieldByName('goodscode').AsString;
            grdDetail.Cells[8, i] := FieldByName('barcode').AsString;
            grdDetail.Cells[9, i] := FieldByName('name').AsString;

            SQLText := 'select * from pub where pubcode = ''' + FieldByName('pubcode').AsString + ''' ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                grdDetail.Cells[10, i] := FieldByName('name').AsString;
              end else begin
                grdDetail.Cells[10, i] := '';
              end;
            end;

            grdDetail.Cells[11, i] := FieldByName('price').AsString;
            grdDetail.Cells[12,i] := '기존';
            grdDetail.Cells[13,i] := 'U';
          end else begin
            grdDetail.Cells[7, i] := FieldByName('goodscode').AsString;
            grdDetail.Cells[8, i] := FieldByName('barcode').AsString;
            grdDetail.Cells[9, i] := FieldByName('name').AsString;

            SQLText := 'select * from pub where pubcode = ''' + FieldByName('pubcode').AsString + ''' ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                grdDetail.Cells[10, i] := FieldByName('name').AsString;
              end else begin
                grdDetail.Cells[10, i] := '';
              end;
            end;

            grdDetail.Cells[11, i] := FieldByName('price').AsString;
            grdDetail.Cells[12,i] := '신규';
            grdDetail.Cells[13,i] := 'N';
          end;
        end;
      end else begin
        grdDetail.Cells[7, i] := '';
        grdDetail.Cells[8, i] := '';
        grdDetail.Cells[9, i] := '';
        grdDetail.Cells[10, i] := '';
        grdDetail.Cells[11, i] := '';

        grdDetail.Cells[12,i] := '신규';
        grdDetail.Cells[13,i] := 'N';
      end;
    end;
  end;
  grdDetail.Row := 1;
  grdDetail.SetFocus;
end;

procedure TBM658.cmbbxBranchChange(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;
  if xBranchCode = IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) then Exit;
  xBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));

  grdDetail.BeginUpdate;
  for i := 1 to grdDetail.RowCount-1 do begin
    grdDetail.Cells[7, i] := '';
    grdDetail.Cells[8, i] := '';
    grdDetail.Cells[9, i] := '';
    grdDetail.Cells[10, i] := '';
    grdDetail.Cells[11, i] := '';
    grdDetail.Cells[12, i] := '';
  end;
  grdDetail.EndUpdate;

  grdDetail.AutoSizeColumns(True, 10);

  grdDetail.ColWidths[0] := 100;
  grdDetail.ColWidths[1] := 300;
  grdDetail.ColWidths[2] := 70;
  grdDetail.ColWidths[3] := 100;
  grdDetail.ColWidths[4] := 50;
  grdDetail.ColWidths[5] := 45;
  grdDetail.ColWidths[6] := 70;

  grdDetail.ColWidths[7] := 100;
  grdDetail.ColWidths[8] := 100;
  grdDetail.ColWidths[9] := 300;
  grdDetail.ColWidths[10] := 100;
  grdDetail.ColWidths[11] := 90;
  grdDetail.ColWidths[12] := 50;
  grdDetail.ColWidths[13] := 50;

  btnDataModify.OnClick(Self);
end;

procedure TBM658.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM658.FormCreate(Sender: TObject);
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

  cmbbxKind.ItemIndex := 3;
end;

procedure TBM658.FormShow(Sender: TObject);
begin
  xExcelOpenFileName := '';
end;

procedure TBM658.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [0..12] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM658.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
  end;
end;

procedure TBM658.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 5..7, 8, 12, 13]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 11]) then HAlign := taRightJustify;
end;

procedure TBM658.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1..4, 6..10, 12, 13 : AStyle := ssAlphabetic;
    5, 11 : AStyle := ssFinancial;
  end;
end;

end.
