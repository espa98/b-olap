unit uBM210_2;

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
  TBM210_2 = class(TForm)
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
    procedure btnCloseClick(Sender: TObject);
  private
    { Private declarations }
    procedure InitDataFetch(xBranchCode, xBuyDate: string);
    procedure DetailDataFetch(xInvoiceNo: string);
  public
    { Public declarations }
  end;

var
  BM210_2: TBM210_2;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3;

procedure TBM210_2.btnCancelClick(Sender: TObject);
begin
  GridClear(grdDetail1);
  GridClear(grdDetail2);
  edtCallBarcode.SetFocus;
end;

procedure TBM210_2.btnCloseClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TBM210_2.btnFindClick(Sender: TObject);
begin
  InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  grdDetail1.SetFocus;
end;

procedure TBM210_2.btnRegistClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TBM210_2.DetailDataFetch(xInvoiceNo: string);
var
  i, xBookCnt : integer;
begin
  GridClear(grdDetail2);
  grdDetail2.RowCount := 3;
  xBookCnt := 0;

  //==신간보기
  {
  select trdate as 전송일자, seqno as 일련번호, itemnm as 상품명, itfcd as 바코드, price as 정가, brand_nm as 출판사명,
    writer as 저자, opndate as 발간일자, booksts as 도서상태, retgb as 반품불가유무, newflg as 신간유무
  from bxifuser.vx_mfitem_booxen@boxen_link
  where trdate between '20220101' and '20220131'
  order by trdate desc, seqno
  }

  SQLText := 'select * '
           + 'from bxifuser.vx_trsoresult_alphasoft@boxen_link '
           + 'where slipno = ''' + xInvoiceNo + ''' '
           + 'order by itemnm ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  with dm1.OraQuery8, grdDetail2 do begin
    First;
    BeginUpdate;
    while not EOF do begin

      if xInvoiceNo <> FieldByName('slipno').aSString then begin
        Next;
        Continue;
      end;

      if Cells[0, 1] <> '' then AddRow;
      Inc(xBookCnt);

      Cells[0, RowCount-2] := FieldByName('slipno').AsString;
      Cells[1, RowCount-2] := IntToStr(xBookCnt);
      Cells[2, RowCount-2] := Trim(FieldByName('brandnm').AsString);
      Cells[3, RowCount-2] := Trim(FieldByName('itemnm').AsString);
      Cells[4, RowCount-2] := FieldByName('itfcd').AsString;
      Floats[5,RowCount-2] := FieldByName('price').AsInteger;
      Floats[6,RowCount-2] := FieldByName('outrt').AsInteger;
      Floats[7,RowCount-2] := FieldByName('price').AsInteger * FieldByName('outrt').AsInteger * 0.01;
      Floats[8,RowCount-2] := FieldByName('outqty').AsInteger;
      Floats[9,RowCount-2] := FieldByName('outqty').AsInteger *
         (FieldByName('price').AsInteger * FieldByName('outrt').AsInteger * 0.01);
      Cells[10,RowCount-2] := '';
      if FieldByName('singan_gb').AsInteger = 1 then Cells[10,RowCount-2] := '신간';
      Next;
    end;
    EndUpdate;

    Cells[0, RowCount-1] := '합     계';
    Cells[1, RowCount-1] := IntToStr(xBookCnt);
    for i := 8 to 9 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
    FloatingFooter.Invalidate();

    Row := 1;
  end;
end;

procedure TBM210_2.edtCallBarcodeKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM210_2.FormActivate(Sender: TObject);
begin
  edtCallBarcode.Clear;
  dtpBuyDate.Date := Now();
  //--InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  edtCallBarcode.SetFocus;
end;

procedure TBM210_2.grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnRegist.OnClick(Self);
end;

procedure TBM210_2.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..4]) then HAlign := taRightJustify;
end;

procedure TBM210_2.grdDetail1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnRegist.OnClick(Self);
  end;
end;

procedure TBM210_2.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  DetailDataFetch(grdDetail1.Cells[0, NewRow]);
end;

procedure TBM210_2.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0,1,4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..9]) then HAlign := taRightJustify;
end;

procedure TBM210_2.InitDataFetch(xBranchCode, xBuyDate: string);
var
  xBizCode : String;
  xBuyNo : String;
  xBookCnt : integer;
begin
  Screen.Cursor := crSQLWait;

  SQLText := 'select * from branch_outbiz '
           + 'where branchcode = ''' + xBranchCode + ''' '
           + '  and bizname = ''BOOXEN'' ';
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
    SQLText := 'select * '
               + 'from bxifuser.vx_trsoresult_alphasoft@boxen_link '
               + 'where shiptocd = ''' + dm1.OraQuery7.FieldByName('bizcode').AsString + ''' '
               + '  and outdate = '''+ xBuyDate + ''' '
               + 'order by slipno, itemnm ';
  end else begin
    SQLText := 'select * '
               + 'from bxifuser.vx_trsoresult_alphasoft@boxen_link '
               + 'where slipno = ''' + edtCallBarcode.Text + ''' '
               + 'order by itemnm ';
  end;
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;

  xBuyNo := '';
  xBookCnt := 0;
  try
    GridClear(grdDetail1);
    grdDetail1.RowCount := 2;
    with dm1.OraQuery8, grdDetail1 do begin
      First;
      BeginUpdate;
      while not EOF do begin
        if xBuyNo <> FieldByName('slipno').aSString then begin

          xBuyNo := FieldByName('slipno').aSString;
          if Cells[0, 1] <> '' then AddRow;

          xBookCnt := 0;

          Cells[0, RowCount-1] := FieldByName('slipno').aSString;
          Cells[1, RowCount-1] := Trim(FieldByName('itemnm').aSString);
          Inc(xBookCnt);
          Floats[2, RowCount-1] := xBookCnt;
          Floats[3, RowCount-1] := FieldByName('outqty').aSInteger;
          Floats[4, RowCount-1] := FieldByName('outqty').aSInteger *
             (FieldByName('price').aSInteger * FieldByName('outrt').aSInteger * 0.01);
          Cells[5, RowCount-1] := Trim(FieldByName('sogb').aSString);
        end else begin
          Inc(xBookCnt);
          Floats[2, RowCount-1] := xBookCnt;
          Floats[3, RowCount-1] := Floats[3, RowCount-1] + FieldByName('outqty').aSInteger;
          Floats[4, RowCount-1] := Floats[4, RowCount-1] + FieldByName('outqty').aSInteger *
             (FieldByName('price').aSInteger * FieldByName('outrt').aSInteger * 0.01);
        end;
        Next;
      end;
      EndUpdate;
      Row := 1;
    end;
  finally
    DetailDataFetch(grdDetail1.cells[0, grdDetail1.Row]);
  end;
  Screen.Cursor := crDefault;
end;

end.
