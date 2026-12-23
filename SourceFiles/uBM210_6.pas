unit uBM210_6;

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
  TBM210_6 = class(TForm)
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
  BM210_6: TBM210_6;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3;

procedure TBM210_6.btnCancelClick(Sender: TObject);
begin
  GridClear(grdDetail1);
  GridClear(grdDetail2);
  edtCallBarcode.SetFocus;
end;

procedure TBM210_6.btnCloseClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TBM210_6.btnFindClick(Sender: TObject);
begin
  InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  grdDetail1.SetFocus;
end;

procedure TBM210_6.btnRegistClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TBM210_6.DetailDataFetch(xInvoiceNo1, xInvoiceNo2: string);
var
  i : integer;
begin
  SQLText := 'select * '
           + 'from tm_bkst_dlgd_tkio_infm_new '
           + 'where tkot_date = '''+ xInvoiceNo1 + ''' '
           + '  and box_num = '''+ xInvoiceNo2 + ''' '
           + 'order by cmdt_name ';
  with dm1.OraQuery32 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;

  try
    GridClear(grdDetail2);
    with dm1.OraQuery32, grdDetail2 do begin
      if RecordCount <> 0 then begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin

          if FieldByName('box_num').AsString = '' then Continue;

          Cells[0,  i] := FieldByName('box_num').AsString;
          Cells[1,  i] := FieldByName('srmb').AsString;
          Cells[2,  i] := FieldByName('cmdt_code').AsString;
          Cells[3,  i] := FieldByName('cmdt_name').AsString;
          Cells[4,  i] := FieldByName('pbcm_name').aSString;
          Cells[5,  i] := FieldByName('autr_name').AsString;
          Floats[6, i] := FieldByName('cmdt_prce').AsCurrency;
          Floats[7, i] := FieldByName('sply_rate').AsCurrency;
          Floats[8, i] := FieldByName('sypr').AsCurrency;
          Floats[9, i] := FieldByName('tkio_qntt').AsCurrency;
          Floats[10,i] := FieldByName('ttl_sls_amnt').AsCurrency;
          Cells[11, i] := '';
          Next;
        end;
        EndUpdate;

        Cells[2, RowCount-1] := 'гу     ╟Х';
        Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
        Floats[10, RowCount-1] := ColumnSum(10, 1, RowCount-2);
        FloatingFooter.Invalidate();
      end else begin
        RowCount := 3;
      end;
    end;
  finally
    grdDetail2.Row := 1;
  end;
end;

procedure TBM210_6.edtCallBarcodeKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM210_6.FormActivate(Sender: TObject);
begin
  edtCallBarcode.Clear;
  dtpBuyDate.Date := Now();
  //--InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  edtCallBarcode.SetFocus;
end;

procedure TBM210_6.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dm1.OraSession3.Connected = True then dm1.OraSession3.Connected := False;
end;

procedure TBM210_6.FormCreate(Sender: TObject);
begin
  if dm1.OraSession3.Connected = False then dm1.OraSession3.Connected := True;
end;

procedure TBM210_6.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM210_6.grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnRegist.OnClick(Self);
end;

procedure TBM210_6.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..5]) then HAlign := taRightJustify;
end;

procedure TBM210_6.grdDetail1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnRegist.OnClick(Self);
  end;
end;

procedure TBM210_6.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  DetailDataFetch(grdDetail1.Cells[0, NewRow], grdDetail1.Cells[1, NewRow]);
end;

procedure TBM210_6.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0,1,2]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [6..10]) then HAlign := taRightJustify;
end;

procedure TBM210_6.InitDataFetch(xBranchCode, xBuyDate: string);
var
  xBizCode : String;
  i : integer;
begin
  Screen.Cursor := crSQLWait;

  SQLText := 'select * from branch_outbiz '
           + 'where branchcode = ''' + xBranchCode + ''' '
           + '  and upper(bizname) = ''KYOBO'' ';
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
    SQLText := 'select tkot_date, box_num, min(srmb) as line_num, count(cmdt_code) as book_cnt, '
             + '  sum(tkio_qntt) as buy_ea, sum(ttl_sls_amnt) as buy_money, '''' as comments '
             + 'from tm_bkst_dlgd_tkio_infm_new '
             + 'where slpc_code = ''' + xBizCode + ''' '
             + '  and tkot_date = '''+ xBuyDate + ''' '
             + 'group by tkot_date, box_num '
             + 'order by tkot_date, box_num '

  end else begin
    SQLText := 'select tkot_date, box_num, min(srmb) as line_num, count(cmdt_code) as book_cnt, '
             + '  sum(tkio_qntt) as buy_ea, sum(ttl_sls_amnt) as buy_money, '''' as comments '
             + 'from tm_bkst_dlgd_tkio_infm_new '
             + 'where slpc_code = ''' + xBizCode + ''' '
             + '  and tkot_date||box_num = '''+ edtCallBarcode.Text + ''' '
             + 'group by tkot_date, box_num '
             + 'order by tkot_date, box_num '
  end;
  with dm1.OraQuery31 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;

  try
    GridClear(grdDetail1);
    with dm1.OraQuery31, grdDetail1 do begin
      if RecordCount <> 0 then begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RowCount-1 do begin
          Cells[0, i] := FieldByName('tkot_date').AsString;
          Cells[1, i] := FieldByName('box_num').AsString;

          SQLText := 'select cmdt_name as book_name '
                   + 'from tm_bkst_dlgd_tkio_infm_new '
                   + 'where tkot_date = '''+ FieldByName('tkot_date').AsString + ''' '
                   + '  and box_num = '''+ FieldByName('box_num').AsString + ''' '
                   + 'order by cmdt_name ';
          with dm1.OraQuery32 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount <> 0 then begin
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
