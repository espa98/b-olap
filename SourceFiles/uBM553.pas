unit uBM553;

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
  TBM553 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpRegDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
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
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetailClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM553: TBM553;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM554;

procedure TBM553.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM553.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Sender, grdMain.Row, grdMain.Col);
end;

procedure TBM553.btnFindClick(Sender: TObject);
var
  i : integer;
  xRegDate : string;
begin
  xRegDate := FormatDateTime('yyyymmdd', dtpRegDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select pos_no, sale_money, dc_money, receive_money, cash_money, card_money, '
           + '  coupon_money, exchange_money, mileage_money, coupon1_money, coupon2_money, '
           + '  cash_repay, card_repay, coupon_repay, exchange_repay, mileage_repay, '
           + '  coupon1_repay, coupon2_repay, return_money, credit_money, dc_cash '
           + 'from (select pos_no, sum(sale_money) as sale_money, sum(dc_money) as dc_money, '
           + '         sum(receive_money) as receive_money, sum(cash_money) as cash_money, '
           + '         sum(card_money+easypay_money) as card_money, sum(coupon_money) as coupon_money, '
           + '         sum(exchange_money) as exchange_money, sum(mileage_money) as mileage_money, '
           + '         sum(coupon1_money) as coupon1_money, sum(coupon2_money) as coupon2_money, '
           + '         sum(cash_repay) as cash_repay, sum(card_repay+easypay_repay) as card_repay, '
           + '         sum(coupon_repay) as coupon_repay, sum(exchange_repay) as exchange_repay, '
           + '         sum(mileage_repay) as mileage_repay, sum(coupon1_repay) as coupon1_repay, '
           + '         sum(coupon2_repay) as coupon2_repay, sum(return_money) return_money, '
           + '         sum(credit_money) credit_money, sum(dc_cash) dc_cash '
           + '      from (select * from sale union all select * from tsale) '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and sale_date = ''' + xRegDate + ''' '
           + '      group by pos_no '
           + '     ) '
           + 'order by pos_no';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i+1] := fieldbyname('pos_no').asstring;
        Floats[1, i+1] := fieldbyname('sale_money').AsCurrency;
        Floats[2, i+1] := fieldbyname('sale_money').AsCurrency
                        - fieldbyname('dc_money').AsCurrency;
        Floats[3, i+1] := fieldbyname('dc_money').AsCurrency;
        Floats[4, i+1] := fieldbyname('cash_money').AsCurrency;
        Floats[5, i+1] := fieldbyname('card_money').AsCurrency;
        Floats[6, i+1] := fieldbyname('coupon_money').AsCurrency;
        Floats[7, i+1] := fieldbyname('exchange_money').AsCurrency;
        Floats[8, i+1] := fieldbyname('mileage_money').AsCurrency;
        Floats[9, i+1] := fieldbyname('coupon1_money').AsCurrency;
        Floats[10,i+1] := fieldbyname('coupon2_money').AsCurrency;
        //--Point
        {
        ssql := 'select sum(lay) lay_money from accumulation '
              + ' where branchcode = ''' + branchcode[cmbbx_branchchoose.itemindex] + ''' '
              + '   and pos_no = ''' + fieldbyname('pos_no').asstring + ''' '
              + '   and write_date = ''' + formatdatetime('yyyymmdd', dtpkr_saledate1.date) + ''' '
              + '   and save_or_use = ''0'' ';
        dm1.OraQuery2.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        if dm1.OraQuery2.recordcount = 0 then
          Floats[8, i] := 0
        else begin
          Floats[8, i] := dm1.OraQuery2.fieldbyname('lay_money').AsCurrency;
        end;
        }
        Floats[11,i+1] := fieldbyname('cash_repay').AsCurrency;
        Floats[12,i+1] := fieldbyname('card_repay').AsCurrency;
        Floats[13,i+1] := fieldbyname('coupon_repay').AsCurrency;
        Floats[14,i+1] := fieldbyname('exchange_repay').AsCurrency;
        Floats[15,i+1] := fieldbyname('mileage_repay').AsCurrency;
        Floats[16,i+1] := fieldbyname('coupon1_repay').AsCurrency;
        Floats[17,i+1] := fieldbyname('coupon2_repay').AsCurrency;
        Floats[18,i+1] := fieldbyname('return_money').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      for i := 1 to 18 do begin
        Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
      end;
      FloatingFooter.Invalidate();
      Row := 2;
      SetFocus;
    end else begin
      Screen.Cursor := crDefault;
      RowCount := 4;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
      dtpRegDate.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM553.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM553.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM553.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 3 do MergeCells(i, 0, 1, 2);
    MergeCells(4, 0, 7, 1);
    Cells[4, 1] := '현금';
    Cells[5, 1] := '카드';
    Cells[6, 1] := '상품권';
    Cells[7, 1] := '교환권';
    Cells[8, 1] := '적립금';
    Cells[9, 1] := '기프트';
    Cells[10,1] := '모바일';
    MergeCells(11, 0, 7, 1);
    Cells[11,1] := '현금';
    Cells[12,1] := '카드';
    Cells[13,1] := '상품권';
    Cells[14,1] := '교환권';
    Cells[15,1] := '적립금';
    Cells[16,1] := '기프트';
    Cells[17,1] := '모바일';
    MergeCells(18, 0, 1, 2);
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

procedure TBM553.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM553.FormShow(Sender: TObject);
begin
  dtpRegDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM553.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM554 := TBM554.Create(Self);
  try
    BM554.FormStyle := fsNormal;
    BM554.Visible := False;
    BM554.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM554.PublicPosNo := grdMain.Cells[0, ARow];
    BM554.PublicSaleDate := FormatDateTime('yyyy-mm-dd', dtpRegDate.Date);
    BM554.ShowModal;
  finally
    BM554.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM553.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..18]) then HAlign := taRightJustify;
end;

end.
