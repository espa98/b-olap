unit uBM414_1;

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
  TBM414_1 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    Label4: TLabel;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFindGoods: TAdvStringGrid;
    btnFind: TLMDButton;
    Splitter1: TSplitter;
    grdFindPub: TAdvStringGrid;
    btnRegist: TLMDButton;
    Label5: TLabel;
    Label6: TLabel;
    Panel1: TPanel;
    btnListAppendCancel: TLMDButton;
    btnListAppend: TLMDButton;
    dtpInputDate: TDateTimePicker;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure grdFindPubGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindPubRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdFindGoodsGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindGoodsCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnListAppendClick(Sender: TObject);
    procedure btnListAppendCancelClick(Sender: TObject);
    procedure dtpInputDateKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM414_1: TBM414_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_0, GUnit_3, GUnit_4, uDataUnit;

procedure TBM414_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM414_1.btnFindClick(Sender: TObject);
var
  i, Res : integer;
  Allow : boolean;
  tmpStr : string;
begin
  Screen.Cursor := crSQLWait;
  try
    GridClear(grdFindPub);
    GridClear(grdFindGoods);

    if dtpInputDate.Date = StrToDate('2020-01-15') then begin
      SQLText := 'select bb.bizcode, bi.name as bizname, substr(bb.buy_no,1,8)||''-''||substr(bb.buy_no,9,4) as buy_text, bb.buy_no '
               + 'from buy bb, biz bi '
               + 'where bb.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bb.reg_date = ''' + StringReplace(FormatDateTime('yyyy-mm-dd',dtpInputDate.Date),'-','',[rfReplaceAll]) + ''' '
               + '  and bb.bizcode = ''07339'' '
               + '  and bb.bizcode = bi.bizcode '
               + 'order by bi.name, bb.buy_no ';
    end else begin
      SQLText := 'select bb.bizcode, bi.name as bizname, substr(bb.buy_no,1,8)||''-''||substr(bb.buy_no,9,4) as buy_text, bb.buy_no '
               + 'from buy bb, biz bi '
               + 'where bb.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bb.reg_date = ''' + StringReplace(FormatDateTime('yyyy-mm-dd',dtpInputDate.Date),'-','',[rfReplaceAll]) + ''' '
               + '  and bb.bizcode = ''16931'' '
               + '  and bb.bizcode = bi.bizcode '
               + 'order by bi.name, bb.buy_no ';
    end;
    with dm1.OraQuery3, grdFindPub do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('해당 출판사가 존재하지 않습니다.', '확인', MB_OK);
        dtpInputDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount + 1;
        for i := 1 to RowCount do begin
          Cells[0,i] := IntToStr(i);
          Cells[1,i] := FieldByName('bizname').AsString;
          Cells[2,i] := FieldByName('buy_no').AsString;
          Next;
        end;
        grdFindPub.SetFocus;
        grdFindPub.OnRowChanging(Self, 0, 1, Allow);
      end;
    end;
    {
    end else begin
      SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, '
               + '  g.pubcode, p.name as pubname, g.writer, g.price, nvl(s.sum1_ea,0) as stock_ea '
               + 'from goods g, pub p, '
               + '  (select * from stock_summary where branchcode = ''' + MainForm.UserBranchCode + ''') s '
               + 'where g.name like ''' + edtFindGoodsName.Text + '%'' ';
      if edtFindPubName.Text <> '' then begin
          SQLText := SQLText
               + '  and p.name like ''' + edtFindPubName.Text + '%'' ';
      end;
      SQLText := SQLText
               + '  and g.pubcode = p.pubcode '
               + '  and g.goodscode = s.goodscode '
               + 'order by goodsname, pubname ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          Application.MessageBox('일치하는 도서가 존재하지 않습니다.', '확인', MB_OK);
          edtFindGoodsName.SetFocus;
          Exit;
        end;
      end;

      while not dm1.OraQuery3.EOF do begin
        Res := FindCol(grdMain, 6, dm1.OraQuery3.FieldByName('goodscode').AsString);
        if Res = -1 then begin
          grdFindGoods.BeginUpdate;
          if grdFindGoods.Cells[5, grdFindGoods.RowCount-1] <> '' then grdFindGoods.AddRow;

          grdFindGoods.Cells[0, grdFindGoods.RowCount-1] := IntToStr(grdFindGoods.RowCount-1);
          grdFindGoods.Cells[1, grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('goodsname').AsString;
          grdFindGoods.Cells[2, grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('pubname').AsString;
          grdFindGoods.Cells[3, grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('writer').AsString;
          grdFindGoods.Floats[4,grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('price').AsFloat;
          grdFindGoods.Floats[5,grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('stock_ea').AsFloat;
          grdFindGoods.AddCheckBox(6, grdFindGoods.RowCount-1, False, False);

          grdFindGoods.Cells[7,grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('goodscode').AsString;
          grdFindGoods.Cells[8,grdFindGoods.RowCount-1] := dm1.OraQuery3.FieldByName('pubcode').AsString;
          grdFindGoods.EndUpdate;
          dm1.OraQuery3.Next;
        end;

        grdFindGoods.SetFocus;
      end;
    end;
    }
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM414_1.btnListAppendCancelClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      GetCheckBoxState(6, i, Allow);
      if Allow then begin
        SelectRows(i, 1);
        if Trim(SelectedText()) <> '' then begin
          ClearRows(i, 1);
          if RowCount > 2 then begin
            RemoveSelectedRows;
            AutoNumberCol(0);
          end else begin
            GridClear(grdMain);
          end;
        end;
      end;
    end;
    Row := Rowcount-1;
    SetFocus;
  end;
end;

procedure TBM414_1.btnListAppendClick(Sender: TObject);
var
  i : integer;
  Res : integer;
  Allow : Boolean;
begin
  for i := 1 to grdFindGoods.RowCount-1 do begin
    grdFindGoods.GetCheckBoxState(6, i, Allow);
    if Allow then begin
      Res := FindCol(grdMain, 7, grdFindGoods.Cells[7, i]);
      if Res = -1 then begin
        if grdMain.Cells[5, grdMain.RowCount-1] <> '' then grdMain.AddRow;
        grdMain.BeginUpdate;
        grdMain.Cells[0, grdMain.RowCount-1] := IntToStr(grdMain.RowCount-1);
        grdMain.Cells[1, grdMain.RowCount-1] := grdFindGoods.Cells[1, i];
        grdMain.Cells[2, grdMain.RowCount-1] := grdFindGoods.Cells[2, i];
        grdMain.Cells[3, grdMain.RowCount-1] := grdFindGoods.Cells[3, i];
        grdMain.Floats[4,grdMain.RowCount-1] := grdFindGoods.Floats[4,i];
        grdMain.Floats[5,grdMain.RowCount-1] := grdFindGoods.Floats[5,i];
        grdMain.AddCheckBox(6, grdMain.RowCount-1, False, False);

        grdMain.Cells[7, grdMain.RowCount-1] := grdFindGoods.Cells[7, i];
        grdMain.Cells[8, grdMain.RowCount-1] := grdFindGoods.Cells[8, i];
        grdMain.EndUpdate;
      end;
      grdFindGoods.SetCheckBoxState(6, i, False);
    end;
  end;
  grdMain.Row := grdMain.Rowcount-1;
  grdMain.SetFocus;
end;

procedure TBM414_1.dtpInputDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM414_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM414_1.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(7, 30);
  grdFindGoods.HideColumns(7, 8);

  with grdFindGoods do begin
    AddCheckBoxColumn(6);
    AddCheckBox(6, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
  with grdMain do begin
    AddCheckBoxColumn(6);
    AddCheckBox(6, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM414_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM414_1.FormShow(Sender: TObject);
begin
  dtpInputDate.Date := Now();
  dtpInputDate.SetFocus;
end;

procedure TBM414_1.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 5, 6]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 4]) then hAlign := taRightJustify;
end;

procedure TBM414_1.grdFindGoodsCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 6 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM414_1.grdFindGoodsGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 6]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then hAlign := taRightJustify;
end;

procedure TBM414_1.grdFindPubGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2]) then hAlign := taCenter;
end;

procedure TBM414_1.grdFindPubRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : integer;
begin
  GridClear(grdFindGoods);
  with grdFindGoods do begin
    AddCheckBoxColumn(6);
    AddCheckBox(6, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
  {
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, '
           + '  g.pubcode, p.name as pubname, g.writer, g.price, nvl(s.sum1_ea,0) as stock_ea '
           + 'from goods g, pub p, '
           + '  (select * from stock_summary where branchcode = ''' + MainForm.UserBranchCode + ''') s '
           + 'where p.pubcode like ''' + grdFindPub.Cells[2, NewRow] + ''' '
           + '  and g.pubcode = p.pubcode '
           + '  and g.goodscode = s.goodscode '
           + 'order by goodsname, pubname ';
  }
  SQLText := 'select bd.goodscode, g.barcode, g.name as goodsname, g.pubcode, p.name as pubname, '
           + '  g.writer, bd.goods_price as price, nvl(bd.buy_ea,0) as stock_ea '
           + 'from buyde bd, goods g, pub p '
           + 'where bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bd.buy_no = ''' + grdFindPub.Cells[2, NewRow] + ''' '
           + '  and g.pubcode = p.pubcode '
           + '  and g.goodscode = bd.goodscode '
           + 'order by goodsname, pubname ';
  with dm1.OraQuery5, grdFindGoods do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then RowCount := RecordCount + 1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsFloat;
      Floats[5,i] := FieldByName('stock_ea').AsFloat;
      AddCheckBox(6, i, False, False);

      Cells[7, i] := FieldByName('goodscode').AsString;
      Cells[8, i] := FieldByName('pubcode').AsString;
      Next;
    end;
    EndUpdate;
  end;
  grdFindGoods.Row := 1;
end;

procedure TBM414_1.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
