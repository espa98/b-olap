unit uBM654;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM654 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report654: TfrxReport;
    StringDS654: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnExcel: TLMDButton;
    btnPreview: TLMDButton;
    btnDetail2: TLMDButton;
    btnDetail: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetail2Click(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM654: TBM654;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM655, uBM656;

procedure TBM654.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..8] then Format.Format := '#,##0';
end;

procedure TBM654.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..8] then ExportCellAsString := False;
end;

procedure TBM654.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM654.btnDetail2Click(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM656 := TBM656.Create(Self);
  try
    BM656.PublicPubCode := grdMain.Cells[3, ARow];
    BM656.PublicPubName := grdMain.Cells[2, ARow];
    BM656.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM656.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM656.ShowModal;
  finally
    BM656.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM654.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Self, grdMain.Row, grdMain.Col);
end;

procedure TBM654.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM654.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('판매일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select b.branchcode, b.nickname as branchname, p.pubcode, p.name as pubname, '
             + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
             + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost, '
             + '  sum(s.sale_buy) as sale_buy '
             + 'from pub p, branch b, '
             + '    (select s.branchcode, g.pubcode, '
             + '       sum(s.ea) as sale_ea, '
             + '       sum(s.ea * s.price) as sale_price, '
             + '       sum((s.ea * s.price) - (s.ea * s.dc_price)) as sale_discount, '
             + '       sum(s.ea * s.dc_price) as sale_cost, '
             + '       sum(trunc(s.ea * s.price * s.buy_rate * 0.01)) as sale_buy '
             + '     from (select * from salede union all select * from tsalede) s, goods g '
             + '     where s.goodscode = g.goodscode '
             + '       and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and s.salediv_flag in (''1'', ''2'') ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText := SQLText
             + '       and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '     group by s.branchcode, g.pubcode) s '
             + 'where s.branchcode = b.branchcode '
             + '  and s.pubcode = p.pubcode ';
    if Length(Trim(edtFindPubName.Text)) <> 0 then begin
      SQLText := SQLText + ' and p.name like ''%' + edtFindPubName.Text + '%'' ';
    end;
    SQLText := SQLText
             + 'group by b.branchcode, b.nickname, p.name, p.pubcode '
             + 'order by p.name, p.pubcode, b.branchcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('branchname').AsString;
          Cells[2, i+1] := FieldByName('pubname').AsString;
          Cells[3, i+1] := FieldByName('pubcode').AsString;
          Floats[4,i+1] := FieldByName('sale_ea').AsCurrency;
          Floats[5,i+1] := FieldByName('sale_price').AsCurrency;
          Floats[6,i+1] := FieldByName('sale_discount').AsCurrency;
          Floats[7,i+1] := FieldByName('sale_cost').AsCurrency;
          Floats[8,i+1] := FieldByName('sale_buy').AsCurrency;

          if (Floats[5,i+1] = 0) or (Floats[8,i+1] = 0) then begin
            Cells[9, i+1] := '0';
          end else begin
            Cells[9, i+1] := Format('%5.2f',[Floats[8,i+1] / Floats[5,i+1] * 100]); ;
          end;
          if (Floats[7,i+1] = 0) or (Floats[8,i+1] = 0) then begin
            Cells[10, i+1] := '0';
          end else begin
            Cells[10, i+1] := Format('%5.2f',[Floats[8,i+1] / Floats[7,i+1] * 100]); ;
          end;

          Cells[19, i+1] := FieldByName('branchcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);

        if (Floats[5, RowCount-1] = 0) or (Floats[8, RowCount-1] = 0) then begin
          Cells[9, RowCount-1] := '0';
        end else begin
          Cells[9, RowCount-1] := Format('%5.2f',[Floats[8, RowCount-1] / Floats[5, RowCount-1] * 100]); ;
        end;
        if (Floats[7, RowCount-1] = 0) or (Floats[8, RowCount-1] = 0) then begin
          Cells[10, RowCount-1] := '0';
        end else begin
          Cells[10, RowCount-1] := Format('%5.2f',[Floats[8, RowCount-1] / Floats[7, RowCount-1] * 100]); ;
        end;

        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM654.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM654.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM654.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 20);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..3, 6..8]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '정가';
    Cells[10,1] := '판매가';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM654.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM654.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindPubName.SetFocus;
end;

procedure TBM654.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM655 := TBM655.Create(Self);
  try
    BM655.PublicBranchCode := grdMain.Cells[19, ARow];
    BM655.PublicPubCode := grdMain.Cells[3, ARow];
    BM655.PublicPubName := grdMain.Cells[2, ARow];
    BM655.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM655.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM655.ShowModal;
  finally
    BM655.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM654.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3, 9, 10]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..8]) then HAlign := taRightJustify;
end;

end.
