unit uBM986;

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
  TBM986 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    MainPanel: TPanel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    grdMain: TAdvStringGrid;
    Splitter1: TSplitter;
    Label10: TLabel;
    LMDStatusBar1: TLMDStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow : integer);
  public
    { Public declarations }
  end;

var
  BM986: TBM986;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM986.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM986.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);
  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;

  SQLText := 'select b.bizcode, b.name as bizname '
           + 'from (select bizcode from orders '
           + '      where orderstate_flag = ''4''  '
           + '        and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_BranchCode = ''' + MainForm.UserBranchCode + ''' '
           + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     ) o, biz b '
           + 'where b.bizcode = o.bizcode '
           + 'group by b.bizcode, b.name '
           + 'order by bizname ';
  with grdMain, dm1.OraQuery5 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,i] := IntToStr(i);
        Cells[1,i] := FieldByName('bizcode').AsString;
        Cells[2,i] := FieldByName('bizname').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end else begin
      RowCount := 2;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM986.DetailDataFetch(iRow: integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdDetail);

  SQLText := 'select o.branchcode, b.name as branchname, p.name as pubname, '
           + '  g.name as goodsname, g.writer, g.price, o.goods_ea '
           + 'from (select * from orders '
           + '      where orderstate_flag = ''4''  '
           + '        and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_BranchCode = ''' + MainForm.UserBranchCode + ''' '
           + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     ) o, goods g, pub p, branch b '
           + 'where g.pubcode = p.pubcode '
           + '  and o.goodscode = g.goodscode '
           + '  and o.branchcode = b.branchcode '
           + 'order by o.branchcode, goodsname, pubname ';
  with grdDetail, dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := '';
        if FieldByName('branchcode').AsString = '201' then Cells[1,i] := '노원문고';
        if FieldByName('branchcode').AsString = '202' then Cells[1,i] := '연신내문고';
        if FieldByName('branchcode').AsString = '203' then Cells[1,i] := '노원문구';
        if FieldByName('branchcode').AsString = '206' then Cells[1,i] := '노원중계점';
        if FieldByName('branchcode').AsString = '208' then Cells[1,i] := '노원5매장';
        if FieldByName('branchcode').AsString = '210' then Cells[1,i] := '신촌점';
        Cells[2, i] := FieldByName('GoodsName').AsString;
        Cells[3, i] := FieldByName('PubName').AsString;
        Cells[4, i] := FieldByName('Writer').AsString;
        Floats[5,i] := FieldByName('price').AsCurrency;
        Floats[6,i] := FieldByName('goods_ea').AsCurrency;
        Next;
      end;
      EndUpdate;
      Row := 1;
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM986.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM986.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM986.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(3, 11);
  grdDetail.HideColumns(7, 16);
end;

procedure TBM986.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM986.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM986.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0)then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 6]) then HAlign := taRightJustify;
end;

procedure TBM986.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 1]) then HAlign := taCenter;
end;

procedure TBM986.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[1, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

end.
