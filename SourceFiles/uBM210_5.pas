unit uBM210_5;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, MemDS, DBAccess;

type
  TBM210_5 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    grdDetail1: TAdvStringGrid;
    Label3: TLabel;
    grdDetail2: TAdvStringGrid;
    dtpBuyDate: TDateTimePicker;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnClose: TLMDButton;
    btnCancel: TLMDButton;
    LMDStatusBar1: TLMDStatusBar;
    Label2: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    btnFind: TLMDButton;
    edtBranchCode: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edtCallBarcode: TEdit;
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormActivate(Sender: TObject);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnRegistClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdDetail1KeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure edtCallBarcodeKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure InitDataFetch(xBranchCode, xBuyDate: string);
    procedure DetailDataFetch(xInvoiceNo1, xInvoiceNo2 : string);
  public
    { Public declarations }
  end;

var
  BM210_5: TBM210_5;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3;

procedure TBM210_5.btnCancelClick(Sender: TObject);
begin
  GridClear(grdDetail1);
  GridClear(grdDetail2);
  edtCallBarcode.SetFocus;
end;

procedure TBM210_5.btnCloseClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TBM210_5.btnFindClick(Sender: TObject);
begin
  InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  grdDetail1.SetFocus;
end;

procedure TBM210_5.btnRegistClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TBM210_5.DetailDataFetch(xInvoiceNo1, xInvoiceNo2: string);
var
  i : integer;
begin
  SQLText := 'select * from jongno_sales_view@bookplus_link '
           + 'where trx_date = '''+ xInvoiceNo1 + ''' '
           + '  and trx_num = '''+ xInvoiceNo2 + ''' '
           + 'order by line_num ';
  with dm1.OraQuery22 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;

  try
    GridClear(grdDetail2);
    with dm1.OraQuery22, grdDetail2 do begin
      if RecordCount <> 0 then begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RowCount-2 do begin
          Cells[0,  i] := FieldByName('trx_num').AsString;
          Cells[1,  i] := FieldByName('line_num').AsString;
          Cells[2,  i] := FieldByName('bar_code').AsString;
          Cells[3,  i] := FieldByName('book_name').AsString;
          Cells[4,  i] := FieldByName('pub_name').aSString;
          Cells[5,  i] := FieldByName('author').AsString;
          Floats[6, i] := FieldByName('price').AsCurrency;
          Floats[7, i] := FieldByName('rate').AsCurrency;
          Floats[8, i] := FieldByName('price').AsCurrency * FieldByName('rate').AsCurrency * 0.01;
          Floats[9, i] := FieldByName('qty').AsCurrency;
          Floats[10,i] := FieldByName('amt').AsCurrency;
          Cells[11, i] := Trim(FieldByName('comments').AsString);
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := 'гу     ╟Х';
        for i := 9 to 10 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
        FloatingFooter.Invalidate();
      end else begin
        RowCount := 3;
      end;
    end;
  finally
    grdDetail2.Row := 1;
  end;
end;

procedure TBM210_5.edtCallBarcodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if edtCallBarcode.Text = '' then begin
      dtpBuyDate.SetFocus;
    end else begin
      btnFind.OnClick(Self);
    end;
  end;
end;

procedure TBM210_5.FormActivate(Sender: TObject);
begin
  edtCallBarcode.Clear;
  dtpBuyDate.Date := Now();
  //--InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  edtCallBarcode.SetFocus;
end;

procedure TBM210_5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dm1.OraSession2.Connected = True then dm1.OraSession2.Connected := False;
end;

procedure TBM210_5.FormCreate(Sender: TObject);
begin
  if dm1.OraSession2.Connected = False then dm1.OraSession2.Connected := True;
end;

procedure TBM210_5.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM210_5.grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnRegist.OnClick(Self);
end;

procedure TBM210_5.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..5]) then HAlign := taRightJustify;
end;

procedure TBM210_5.grdDetail1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnRegist.OnClick(Self);
  end;
end;

procedure TBM210_5.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  DetailDataFetch(grdDetail1.Cells[0, NewRow], grdDetail1.Cells[1, NewRow]);
end;

procedure TBM210_5.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0,1,2]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [6..10]) then HAlign := taRightJustify;
end;

procedure TBM210_5.InitDataFetch(xBranchCode, xBuyDate: string);
var
  xBizCode : String;
  i : integer;
begin
  Screen.Cursor := crSQLWait;

  SQLText := 'select * from branch_outbiz '
           + 'where branchcode = ''' + xBranchCode + ''' '
           + '  and upper(bizname) = ''BOOKPLUS'' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xBizCode := FieldByName('bizcode').AsString;
    end else begin
      xBizCode := '';
    end;
  end;

  if edtCallBarcode.Text = '' then begin
    SQLText := 'select trx_date, trx_num, min(line_num) as line_num, count(bar_code) as book_cnt, '
             + '  sum(qty) as buy_ea, sum(amt) as buy_money, max(comments) as comments '
             + 'from jongno_sales_view@bookplus_link '
             + 'where cust_code = ''' + xBizCode + ''' '
             + '  and trx_date = '''+ xBuyDate + ''' '
             + 'group by trx_date, trx_num '
             + 'order by trx_date, trx_num ';

  end else begin
    SQLText := 'select trx_date, trx_num, min(line_num) as line_num, count(bar_code) as book_cnt, '
             + '  sum(qty) as buy_ea, sum(amt) as buy_money, max(comments) as comments '
             + 'from jongno_sales_view@bookplus_link '
             + 'where cust_code = ''' + xBizCode + ''' '
             + '  and trx_date||trx_num = '''+ Copy(edtCallBarcode.Text,1,13) + ''' '
             + 'group by trx_date, trx_num '
             + 'order by trx_date, trx_num ';
  end;
  with dm1.OraQuery21 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;

  try
    GridClear(grdDetail1);
    with dm1.OraQuery21, grdDetail1 do begin
      if RecordCount <> 0 then begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RowCount-1 do begin
          Cells[0, i] := FieldByName('trx_date').AsString;
          Cells[1, i] := FieldByName('trx_num').AsString;

          SQLText := 'select * from jongno_sales_view@bookplus_link '
                   + 'where cust_code = ''' + xBizCode + ''' '
                   + '  and trx_date = '''+ FieldByName('trx_date').AsString + ''' '
                   + '  and trx_num = '''+ FieldByName('trx_num').AsString + ''' '
                   + '  and line_num = '''+ FieldByName('line_num').AsString + ''' ';
          with dm1.OraQuery22 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              Cells[2, i] := FieldByName('book_name').AsString;
            end else begin
              Cells[2, i] := '';
            end;
          end;

          Floats[3, i] := FieldByName('book_cnt').AsCurrency;
          Floats[4, i] := FieldByName('buy_ea').AsCurrency;
          Floats[5, i] := FieldByName('buy_money').AsCurrency;
          Cells[6,  i] := FieldByName('comments').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    grdDetail1.Row := 1;
    DetailDataFetch(grdDetail1.Cells[0, grdDetail1.Row], grdDetail1.Cells[1, grdDetail1.Row]);
  end;
  Screen.Cursor := crDefault;
end;

end.
