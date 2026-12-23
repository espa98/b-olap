unit uBM417;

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
  TBM417 = class(TForm)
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
    edtFindBizName: TEdit;
    Label4: TLabel;
    dtpRegDate: TDateTimePicker;
    btnGoodsAdd: TLMDButton;
    btnGoodsDelete: TLMDButton;
    btnGoodsForce: TLMDButton;
    btnRegist: TLMDButton;
    Label1: TLabel;
    edtFindBizCode: TEdit;
    SearchPanel: TLMDSimplePanel;
    Label11: TLabel;
    edtFindGoods: TEdit;
    Label3: TLabel;
    edtFindRate: TEdit;
    Label12: TLabel;
    memMemo: TMemo;
    edtFindDeliNo: TEdit;
    btnGoodsAppend: TLMDButton;
    btnAllChange: TLMDButton;
    DataChangePanel: TLMDSimplePanel;
    Label43: TLabel;
    lblCaption: TLabel;
    Label45: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Panel1: TPanel;
    btnDataChange: TButton;
    btnDataChangeCancel: TButton;
    edtRateChange: TEdit;
    chkbxRateChange: TCheckBox;
    chkbxQutyChange: TCheckBox;
    edtQutyChange: TEdit;
    DataForcePanel: TLMDSimplePanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Panel2: TPanel;
    btnForceRegist: TButton;
    btnForceRegistCancel: TButton;
    edtForcePubName: TEdit;
    edtForceGoodsName: TEdit;
    edtForceWrite: TEdit;
    edtForcePrice: TEdit;
    grdDelete: TAdvStringGrid;
    Label5: TLabel;
    Label6: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure dtpRegDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindRateKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure chkbxQutyChangeClick(Sender: TObject);
    procedure chkbxRateChangeClick(Sender: TObject);
    procedure btnDataChangeClick(Sender: TObject);
    procedure btnDataChangeCancelClick(Sender: TObject);
    procedure edtForcePriceExit(Sender: TObject);
    procedure btnForceRegistClick(Sender: TObject);
    procedure btnForceRegistCancelClick(Sender: TObject);
    procedure btnAllChangeClick(Sender: TObject);
    procedure grdMainCanDeleteRow(Sender: TObject; ARow: Integer;
      var CanDelete: Boolean);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnGoodsForceClick(Sender: TObject);
    procedure btnGoodsDeleteClick(Sender: TObject);
    procedure btnGoodsAddClick(Sender: TObject);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
    procedure DataFetch;
    procedure UpdateSummary;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM417: TBM417;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_0, GUnit_3, GUnit_4, uDataUnit, uBizFind2, uBM414,
  uGoodsFind3;

procedure TBM417.btnAllChangeClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('변경할 납품내역이 없습니다.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;

  TopPanel.Enabled := False;
  SearchPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  DataChangePanel.Top := 155;
  DataChangePanel.Left := 270;
  DataChangePanel.Visible := True;

  chkbxQutyChange.Checked := False;
  chkbxRateChange.Checked := False;
end;

procedure TBM417.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM417.btnDataChangeCancelClick(Sender: TObject);
begin
  DataChangePanel.Visible := False;

  TopPanel.Enabled := True;
  SearchPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;

  edtFindGoods.SetFocus;
end;

procedure TBM417.btnDataChangeClick(Sender: TObject);
var
  i : integer;
begin
  MainPanel.Enabled := True;
  with grdMain do begin
    BeginUpdate;
    for i := 1 to RowCount-2 do begin
      if chkbxQutyChange.Checked then Floats[7, i] := StrToFloat(edtQutyChange.Text);
      if chkbxRateChange.Checked then Floats[5, i] := StrToFloat(edtRateChange.Text);
      Floats[6, i] := Floats[4, i] * Floats[5, i] * 0.01;
      Floats[9, i] := Floats[6, i] * Floats[7, i];
    end;
    EndUpdate;
    UpdateSummary;
  end;
  btnDataChangeCancel.OnClick(Self);
end;

procedure TBM417.btnForceRegistCancelClick(Sender: TObject);
begin
  DataForcePanel.Visible := False;

  TopPanel.Enabled := True;
  SearchPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;

  edtFindGoods.SetFocus;
end;

procedure TBM417.btnForceRegistClick(Sender: TObject);
begin
  MainPanel.Enabled := True;
  with grdMain do begin
    RowSelect[Row] := False;
    BeginUpdate;
    if Length(Cells[1, RowCount-2]) <> 0 then AddRow;
    Cells[0, RowCount-2] := IntToStr(RowCount-2);
    Cells[1, RowCount-2] := edtForceGoodsName.Text;
    Cells[2, RowCount-2] := edtForcePubName.Text;
    Cells[3, RowCount-2] := edtForceWrite.Text;
    Floats[4,RowCount-2] := StrToFloat(Remove_Comma(edtForcePrice.Text));
    Floats[5, RowCount-2] := StrToFloat(edtFindRate.Text);
    Floats[6, RowCount-2] := Trunc(StrToFloat(edtFindRate.Text) / 100 * Floats[4, RowCount-2]);
    Floats[7, RowCount-2] := 1;
    Floats[8, RowCount-2] := 0;
    Floats[9, RowCount-2] := Floats[6, RowCount-2];

    Cells[11,RowCount-2] := '';
    Cells[12,RowCount-2] := '';
    Cells[13,RowCount-2] := '1';
    Cells[14,RowCount-2] := '1';
    Cells[15,RowCount-2] := '0';
    EndUpdate;

    UpdateSummary;
    Row := RowCount-2;
    SelectRange(7, 7, Row, Row);
    RowSelect[Row] := True;
    SetFocus;
  end;
  btnForceRegistCancel.OnClick(Self);
end;

procedure TBM417.btnGoodsAddClick(Sender: TObject);
var
  i : integer;
  Res : integer;
  Allow : Boolean;
begin
  BM414 := TBM414.Create(self);
  try
    BM414.ShowModal;
    if BM414.ModalResult = mrOK then begin
      for i := 1 to BM414.grdMain.RowCount-1 do begin
        BM414.grdMain.GetCheckBoxState(6, i, Allow);
        if Allow then begin
          Res := FindCol(Self.grdMain, 9, BM414.grdMain.Cells[7, i]);
          if Res = -1 then begin
            if Length(Self.grdMain.Cells[1, Self.grdMain.RowCount-2]) <> 0 then Self.grdMain.RowCount := Self.grdMain.RowCount + 1;
            Self.grdMain.BeginUpdate;
            Self.grdMain.Cells[0, Self.grdMain.RowCount-2] := IntToStr(Self.grdMain.RowCount-2);
            Self.grdMain.Cells[1, Self.grdMain.RowCount-2] := BM414.grdMain.Cells[1, i];
            Self.grdMain.Cells[2, Self.grdMain.RowCount-2] := BM414.grdMain.Cells[2, i];
            Self.grdMain.Cells[3, Self.grdMain.RowCount-2] := BM414.grdMain.Cells[3, i];
            Self.grdMain.Floats[4, Self.grdMain.RowCount-2] := BM414.grdMain.Floats[4, i];
            Self.grdMain.Floats[5, Self.grdMain.RowCount-2] := StrToFloat(Self.edtFindRate.Text);
            Self.grdMain.Floats[6, Self.grdMain.RowCount-2] := Trunc(StrToFloat(Self.edtFindRate.Text) / 100 * Self.grdMain.Floats[4, Self.grdMain.RowCount-2]);
            Self.grdMain.Floats[7, Self.grdMain.RowCount-2] := 1;
            Self.grdMain.Floats[8, Self.grdMain.RowCount-2] := 0;
            Self.grdMain.Floats[9, Self.grdMain.RowCount-2] := Self.grdMain.Floats[6, Self.grdMain.RowCount-2];

            Self.grdMain.Cells[11, Self.grdMain.RowCount-2] := BM414.grdMain.Cells[7, i];
            Self.grdMain.Cells[12, Self.grdMain.RowCount-2] := BM414.grdMain.Cells[8, i];
            Self.grdMain.Cells[13, Self.grdMain.RowCount-2] := '0';
            Self.grdMain.Cells[14, Self.grdMain.RowCount-2] := '1';
            Self.grdMain.Cells[15, Self.grdMain.RowCount-2] := '0';
            Self.grdMain.EndUpdate;
          end;
          BM414.grdMain.SetCheckBoxState(6, i, False);
        end;
      end;
    end;
  finally
    UpdateSummary;
    grdMain.Row := grdMain.RowCount-2;
    grdMain.SelectRange(7, 7, grdMain.Row, grdMain.Row);
    grdMain.RowSelect[grdMain.Row] := True;
    grdMain.SetFocus;
  end;
end;

procedure TBM417.btnGoodsAppendClick(Sender: TObject);
var
  xSearchCode, xGoodsCode, xGoodsName : string;
  Res : integer;
  CodeFlag :TCodeFlag;
begin
  try
    SQLText := 'select goodscode, name, barcode from goods ';
    xSearchCode := Code_Divergence(edtFindGoods.Text, CodeFlag);
    case CodeFlag of
      cd_ERROR : begin
                  Application.MessageBox('상품코드를 정확히 입력해야 합니다.', '확인', MB_OK);
                  edtFindGoods.SetFocus;
                  Exit;
                 end;
      cd_INBOOK : SQLText := SQLText + 'where goodscode = ''' + xSearchCode + ''' ';
      cd_MBOOKS : SQLText := SQLText + 'where goodscode in ' + xSearchCode + ' ';
      cd_NAME   : begin
                    SQLText := SQLText + 'where name like ''' + StringReplace(edtFindGoods.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                  end;
      else        SQLText := SQLText + 'where barcode = ''' + xSearchCode + ''' ';
    end;
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색된 상품이 없습니다.', ddinformation, mb_ok);
        edtFindGoods.SetFocus;
        Exit;
      end;
      if RecordCount = 1 then begin
        xGoodsCode := FieldByName('goodscode').AsString;
        xGoodsName := FieldByName('name').AsString;
      end else begin
        xGoodsCode := '';
        xGoodsName := '';
        case CodeFlag of
          cd_NAME : xGoodsName := edtFindGoods.Text;
        else
          xGoodsCode := xSearchCode;
        end;

        GoodsFind3 := TGoodsFind3.Create(self);
        try
          GoodsFind3.txtSelectName := xGoodsName;
          GoodsFind3.txtSelectCode := xGoodsCode;
          GoodsFind3.ShowModal;
        finally
          if GoodsFind3.ModalResult = mrOk then begin
            Self.edtFindGoods.Text := GoodsFind3.txtSelectName;
            xGoodsName := GoodsFind3.txtSelectName;
            xGoodsCode := GoodsFind3.txtSelectCode;
          end else begin
            Self.edtFindGoods.Clear;
          end;
          GoodsFind3.Free;
        end;
      end;
    end;

    if xGoodsCode = '' then begin
      edtFindGoods.SetFocus;
      Exit;
    end;

    SQLText := 'select g.goodscode, g.name as goodsname, g.barcode, '
             + '  p.name as pubname, p.pubcode, g.barcode, g.writer, g.price '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = ''' + xGoodsCode + ''' ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;

    Res := FindCol(grdMain, 9, xGoodsCode);
    with grdMain do begin
      RowSelect[Row] := False;
      if Res = -1 then begin
        if Length(Cells[1, RowCount-2]) <> 0 then RowCount := RowCount + 1;

        BeginUpdate;
        Cells[0, RowCount-2] := IntToStr(RowCount-2);
        Cells[1, RowCount-2] := dm1.OraQuery5.FieldByName('goodsname').AsString;
        Cells[2, RowCount-2] := dm1.OraQuery5.FieldByName('pubname').AsString;
        Cells[3, RowCount-2] := dm1.OraQuery5.FieldByName('writer').AsString;
        Floats[4, RowCount-2] := dm1.OraQuery5.FieldByName('price').AsFloat;
        Floats[5, RowCount-2] := StrToFloat(edtFindRate.Text);
        Floats[6, RowCount-2] := Trunc(StrToFloat(edtFindRate.Text) / 100 * Floats[4, RowCount-2]);
        Floats[7, RowCount-2] := 1;
        Floats[8, RowCount-2] := 0;
        Floats[9, RowCount-2] := Floats[6, RowCount-2];

        Cells[11, RowCount-2] := dm1.OraQuery5.FieldByName('goodscode').AsString;
        Cells[12, RowCount-2] := dm1.OraQuery5.FieldByName('pubcode').AsString;
        Cells[13, RowCount-2] := '0';
        Cells[14, RowCount-2] := '1';
        Cells[15, RowCount-2] := '0';
        EndUpdate;

        Row := RowCount-2;
      end else begin
        BeginUpdate;
        Col := 7;
        Floats[7, Res] := Floats[7, Res] + 1;
        Floats[9, Res] := Floats[6, Res] * Floats[7, Res];
        EndUpdate;

        Row := Res;
      end;
      UpdateSummary;
      RowSelect[Row] := True;
      SetFocus;
      SelectRange(7, 7, Row, Row);
    end;
  finally
    //
  end;
end;

procedure TBM417.btnGoodsDeleteClick(Sender: TObject);
var
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then Exit;
  grdMain.OnCanDeleteRow(Self, grdMain.Row, Allow);
end;

procedure TBM417.btnGoodsForceClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  SearchPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  DataForcePanel.Top := 155;
  DataForcePanel.Left := 250;
  DataForcePanel.Visible := True;

  edtForceGoodsName.Clear;
  edtForcePubName.Clear;
  edtForceWrite.Clear;
  edtForcePrice.Clear;
  edtForceGoodsName.SetFocus;
end;

procedure TBM417.btnRegistClick(Sender: TObject);
var
  i, j, n : integer;
  xBizCode, xBuyDiv, xGoodsCode : string;
  xDeli_Index, xBuyRate, xDeli_Ea, xSummary_Ea : integer;
  MaxNo : integer;
  xDupdown_Ea, xSupdown_Ea, xStock_Ea, xTotal_Ea : Extended;
  xBuyDiv_Flag, xBuy_Rate, xDiv_Check : string;
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매출처를 선택해 주세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindRate.Text)) = 0 then begin
    Application.MessageBox('매출율이 0%로 지정되어 있습니다.', '확인', MB_OK);
    edtFindRate.SetFocus;
    Exit;
  end;

  for i := 1 to grdMain.RowCount-2 do begin
    if grdMain.Cells[7, i] = '0' then begin
      Application.MessageBox('납품수량이 0인 상품이 존재합니다.', '확인', MB_OK);
      grdMain.SelectRange(7, 7, i, i);
      Exit;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      SQLText := 'update delivery set '
               + '  out_totalmoney = ' + CurrToStr(Floats[9, RowCount-1]) + ', '
               + '  biz_offerrate = ' + edtFindRate.Text + ', '
               + '  memo = ''' + memMemo.Text + ''' '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and deli_no = ''' + edtFindDeliNo.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--Delete
      for i := 1 to grdDelete.RowCount-1 do begin
        if Length(grdDelete.Cells[0, i]) = 0 then Continue;
        SQLText := 'delete from deliveryde '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                 + '  and org_index = ' + grdDelete.Cells[0, i];
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      SQLText := 'select Max(deli_index) max_no '
               + 'from deliveryde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and deli_no = ''' + edtFindDeliNo.Text + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        MaxNo := fieldbyname('max_no').asinteger;
      end;

      for i := 1 to RowCount-2 do begin
        xDiv_Check := 'N';
        if Cells[14, i] = '1' then begin
          Inc(MaxNo);
          SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                   + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                   + '  price, offerrate, force_flag, emp_no, reg_date, carryin_flag, '
                   + '  bizcode, buydiv_flag, buyrate, org_index) '
                   + ' values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + edtFindDeliNo.Text + ''', '
                   + ' '   + IntToStr(MaxNo) + ', '
                   + ' ''' + Cells[11, i] + ''', '
                   + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                   + ' ''' + Cells[12, i] + ''', '
                   + ' ''' + Cells[2, i] + ''', '
                   + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                   + ' '   + FloatToStr(floats[7, i]) + ', '
                   + '0, '
                   + ' '   + FloatToStr(floats[6, i]) + ', '
                   + ' '   + FloatToStr(floats[4, i]) + ', '
                   + ' '   + Cells[5, i] + ', '
                   + ' ''' + Cells[13, i] + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''0'', '
                   + ' '''', '
                   + ' '''', '
                   + '0, '
                   + IntToStr(MaxNo) + ') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end else begin
          xDupdown_Ea := Floats[7, i] - Floats[18, i];

          SQLText := 'select * from deliveryde '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                   + '  and org_index = ' + Cells[20, i]
                   + 'order by buyrate desc ';
          with dm1.OraQuery2 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          for n := 1 to dm1.OraQuery2.RecordCount do begin
            xGoodsCode := dm1.OraQuery2.fieldbyname('goodscode').AsString;
            xBizCode := dm1.OraQuery2.fieldbyname('bizcode').AsString;
            xBuyDiv := dm1.OraQuery2.fieldbyname('buydiv_flag').AsString;
            xBuyRate := dm1.OraQuery2.fieldbyname('buyrate').AsInteger;

            xDeli_Ea := dm1.OraQuery2.fieldbyname('deli_ea').AsInteger;
            xSummary_Ea := dm1.OraQuery2.fieldbyname('summary_ea').Asinteger;
            xDeli_Index := dm1.OraQuery2.fieldbyname('deli_index').Asinteger;

            xSupdown_Ea := xDupdown_Ea;
            if xSummary_Ea = 0 then xSupdown_Ea := 0;

            if xDupdown_Ea >= 0 then begin
              if xSupdown_Ea = 0 then begin
                SQLText := 'update deliveryde set '
                         + '  offerrate = ' + Cells[5, i] + ', '
                         + '  offercost = ' + FloatToStr(Floats[6, i]) + ', '
                         + '  deli_ea = deli_ea + ' + FloatToStr(xDupdown_Ea) + ' '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                         + '  and deli_index = ' + IntToStr(xDeli_Index);
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
                xDupdown_Ea := 0;
              end else begin
                SQLText := 'select bizcode, buydiv_flag, buy_rate, (commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
                         + 'from stock '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode = ''' + xGoodsCode + ''' '
                         + '  and bizcode = ''' + xBizCode + ''' '
                         + '  and buydiv_flag = ''' + xBuyDiv + ''' '
                         + '  and buy_rate = ' + IntToStr(xBuyRate);
                with dm1.OraQuery4 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                end;
                xStock_Ea := dm1.OraQuery4.FieldByName('stock_ea').AsFloat;

                xTotal_Ea := xStock_Ea - xDupdown_Ea;
                if xTotal_Ea >= 0 then begin
                  SQLText := 'update deliveryde set '
                           + '  offerrate = ' + Cells[5, i] + ', '
                           + '  offercost = ' + FloatToStr(Floats[6, i]) + ', '
                           + '  deli_ea = deli_ea + ' + FloatToStr(xDupdown_Ea) + ', '
                           + '  summary_ea = summary_ea + ' + FloatToStr(xDupdown_Ea) + ' '
                           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                           + '  and deli_index = ' + IntToStr(xDeli_Index);
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                  xDupdown_Ea := 0;
                end else begin
                  if xStock_Ea > 0 then begin
                    SQLText := 'update deliveryde set '
                             + '  offerrate = ' + Cells[5, i] + ', '
                             + '  offercost = ' + FloatToStr(Floats[6, i]) + ', '
                             + '  deli_ea = deli_ea + ' + FloatToStr(xStock_Ea) + ', '
                             + '  summary_ea = summary_ea + ' + FloatToStr(xStock_Ea) + ' '
                             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                             + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                             + '  and deli_index = ' + IntToStr(xDeli_Index);
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                    xDupdown_Ea := xDupdown_Ea - xStock_Ea;
                  end;
                end;
              end;
            end else begin
              if xDeli_Ea <= Abs(xDupdown_Ea) then begin
                SQLText := 'delete from deliveryde '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                         + '  and deli_index = ' + IntToStr(xDeli_Index);
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
                xDupdown_Ea := xDupdown_Ea + xDeli_Ea;
              end else begin
                SQLText := 'update deliveryde set '
                         + '  offerrate = ' + Cells[5, i] + ', '
                         + '  offercost = ' + FloatToStr(Floats[6, i]) + ', '
                         + '  deli_ea = deli_ea + ' + FloatToStr(xDupdown_Ea) + ', '
                         + '  summary_ea = summary_ea + ' + FloatToStr(xSupdown_Ea) + ' '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                         + '  and deli_index = ' + IntToStr(xDeli_Index);
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
                xDupdown_Ea := 0;
              end;
            end;
            dm1.OraQuery2.Next;
          end;

          if xDupdown_Ea <> 0 then begin
            SQLText := 'select bizcode, buydiv_flag, buy_rate, (commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
                     + 'from stock '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode = ''' + Cells[11, i] + ''' '
                     + '  and (commit_ea+sellout_ea+cashbuy_ea) > 0 '
                     + 'order by buydiv_flag desc, buy_rate ';
            with dm1.OraQuery4 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery4.RecordCount <= 0 then begin
              Inc(MaxNo);
              SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                       + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                       + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                       + '  bizcode, buydiv_flag, buyrate, org_index) '
                       + ' values ('
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + ' ''' + edtFindDeliNo.Text + ''', '
                       + ' '   + IntToStr(MaxNo) + ', '
                       + ' ''' + Cells[11, i] + ''', '
                       + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                       + ' ''' + Cells[12, i] + ''', '
                       + ' ''' + Cells[2, i] + ''', '
                       + ' ''' + Cells[3, i] + ''', '
                       + ' '   + FloatToStr(xDupdown_Ea) + ', '
                       + ' '   + FloatToStr(xDupdown_Ea) + ', '
                       + ' '   + FloatToStr(Floats[6, i]) + ', '
                       + ' '   + FloatToStr(Floats[4, i]) + ', '
                       + ' '   + FloatToStr(Floats[5, i]) + ', '
                       + ' ''' + Cells[13, i] + ''', '
                       + ' ''' + MainForm.UserCode + ''', '
                       + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                       + ' ''0'', '
                       + ' ''' + xBizCode + ''', '
                       + ' ''' + xBuyDiv_Flag + ''', '
                       + ' '   + xBuy_Rate + ', '
                       + ' '   + Cells[20, i] + ')';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
              xDupdown_Ea := 0;
            end else begin
              for j := 1 to dm1.OraQuery4.RecordCount do begin
                xStock_Ea := dm1.OraQuery4.FieldByName('stock_ea').AsInteger;
                xBizCode := dm1.OraQuery4.FieldByName('bizcode').AsString;
                xBuyDiv_Flag := dm1.OraQuery4.FieldByName('buydiv_flag').AsString;
                xBuy_Rate := dm1.OraQuery4.FieldByName('buy_rate').AsString;

                xTotal_Ea := xStock_Ea - xDupdown_Ea;
                if xTotal_Ea >= 0 then begin
                  Inc(MaxNo);
                  SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                           + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                           + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                           + '  bizcode, buydiv_flag, buyrate, org_index) '
                           + ' values ('
                           + ' ''' + MainForm.UserBranchCode + ''', '
                           + ' ''' + edtFindDeliNo.Text + ''', '
                           + ' '   + IntToStr(MaxNo) + ', '
                           + ' ''' + Cells[11, i] + ''', '
                           + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                           + ' ''' + Cells[12, i] + ''', '
                           + ' ''' + Cells[2, i] + ''', '
                           + ' ''' + Cells[3, i] + ''', '
                           + ' '   + FloatToStr(xDupdown_Ea) + ', '
                           + ' '   + FloatToStr(xDupdown_Ea) + ', '
                           + ' '   + FloatToStr(Floats[6, i]) + ', '
                           + ' '   + FloatToStr(Floats[4, i]) + ', '
                           + ' '   + FloatToStr(Floats[5, i]) + ', '
                           + ' ''' + Cells[13, i] + ''', '
                           + ' ''' + MainForm.UserCode + ''', '
                           + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                           + ' ''0'', '
                           + ' ''' + xBizCode + ''', '
                           + ' ''' + xBuyDiv_Flag + ''', '
                           + ' '   + xBuy_Rate + ', '
                           + ' '   + Cells[20, i] + ')';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                  xTotal_Ea := 0;
                end else begin
                  if j < dm1.OraQuery4.RecordCount then begin
                    Inc(MaxNo);
                    SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                             + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                             + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                             + '  bizcode, buydiv_flag, buyrate, org_index) '
                             + ' values ('
                             + ' ''' + MainForm.UserBranchCode + ''', '
                             + ' ''' + edtFindDeliNo.Text + ''', '
                             + ' '   + IntToStr(MaxNo) + ', '
                             + ' ''' + Cells[11, i] + ''', '
                             + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' ''' + Cells[12, i] + ''', '
                             + ' ''' + Cells[2, i] + ''', '
                             + ' ''' + Cells[3, i] + ''', '
                             + ' '   + FloatToStr(xDupdown_Ea) + ', '
                             + ' '   + FloatToStr(xDupdown_Ea) + ', '
                             + ' '   + FloatToStr(Floats[6, i]) + ', '
                             + ' '   + FloatToStr(Floats[4, i]) + ', '
                             + ' '   + FloatToStr(Floats[5, i]) + ', '
                             + ' ''' + Cells[13, i] + ''', '
                             + ' ''' + MainForm.UserCode + ''', '
                             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                             + ' ''0'', '
                             + ' ''' + xBizCode + ''', '
                             + ' ''' + xBuyDiv_Flag + ''', '
                             + ' '   + xBuy_Rate + ', '
                             + ' '   + Cells[20, i] + ')';
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                    xDupdown_Ea := xDupdown_Ea - xStock_Ea;
                  end else begin
                    Inc(MaxNo);
                    SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                             + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                             + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                             + '  bizcode, buydiv_flag, buyrate, org_index) '
                             + ' values ('
                             + ' ''' + MainForm.UserBranchCode + ''', '
                             + ' ''' + edtFindDeliNo.Text + ''', '
                             + ' '   + IntToStr(MaxNo) + ', '
                             + ' ''' + Cells[11, i] + ''', '
                             + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' ''' + Cells[12, i] + ''', '
                             + ' ''' + Cells[2, i] + ''', '
                             + ' ''' + Cells[3, i] + ''', '
                             + ' '   + FloatToStr(xDupdown_Ea) + ', '
                             + ' '   + FloatToStr(xDupdown_Ea) + ', '
                             + ' '   + FloatToStr(Floats[6, i]) + ', '
                             + ' '   + FloatToStr(Floats[4, i]) + ', '
                             + ' '   + FloatToStr(Floats[5, i]) + ', '
                             + ' ''' + Cells[13, i] + ''', '
                             + ' ''' + MainForm.UserCode + ''', '
                             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                             + ' ''0'', '
                             + ' ''' + xBizCode + ''', '
                             + ' ''' + xBuyDiv_Flag + ''', '
                             + ' '   + xBuy_Rate + ', '
                             + ' '   + Cells[20, i] + ')';
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                    xTotal_Ea := 0
                  end;
                end;
                if xTotal_Ea = 0 then Break;
                dm1.OraQuery4.Next;
              end;
            end;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('납품서를 수정하였습니다.',ddconfirm,MB_OK);
      DataFetch;
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('납품서 수정에 실패했습니다.',dderror,MB_OK);
  end;
end;

procedure TBM417.chkbxQutyChangeClick(Sender: TObject);
begin
  if chkbxQutyChange.Checked then begin
    edtQutyChange.ReadOnly := False;
    edtQutyChange.SetFocus;
  end else begin
    edtQutyChange.ReadOnly := True;
    edtQutyChange.Clear;
  end;
end;

procedure TBM417.chkbxRateChangeClick(Sender: TObject);
begin
  if chkbxRateChange.Checked then begin
    edtRateChange.ReadOnly := False;
    edtRateChange.SetFocus;
  end else begin
    edtRateChange.ReadOnly := True;
    edtRateChange.Clear;
  end;
end;

procedure TBM417.DataFetch;
var
  i : integer;
begin
  SQLText := 'select branchcode, goodscode, org_index, goodsname, pubcode, pubname, writer, '
           + '  sum(deli_ea) deli_ea, sum(summary_ea) summary_ea, sum(deli_ea*offercost) smoney, '
           + '  offercost, price, offerrate, force_flag '
           + 'from deliveryde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
           + 'group by branchcode, goodscode, org_index, goodsname, pubcode, pubname, writer, '
           + ' offercost, price, offerrate, force_flag '
           + 'order by org_index ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('해당 납품서에 등록 상품이 없습니다.',ddinformation,MB_OK);
      Exit;
    end;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('deli_ea').AsCurrency;
      Floats[8,i] := FieldByName('summary_ea').AsCurrency;
      Floats[9,i] := FieldByName('smoney').AsCurrency;

      Cells[11,i] := FieldByName('goodscode').AsString;
      Cells[12,i] := FieldByName('pubcode').AsString;
      Cells[13,i] := FieldByName('force_flag').AsString;
      Cells[14,i] := '0';
      Cells[15,i] := '0';

      Cells[16, i] := FieldByName('offerrate').AsString;
      Floats[17,i] := FieldByName('offercost').AsCurrency;
      Floats[18,i] := FieldByName('deli_ea').AsCurrency;
      Floats[19,i] := FieldByName('summary_ea').AsCurrency;
      Cells[20, i] := FieldByName('org_index').AsString;
      Next;
    end;
    EndUpdate;
    UpdateSummary;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM417.dtpRegDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM417.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
end;

procedure TBM417.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind2 := TBizFind2.Create(Self);
        try
          BizFind2.txtSelectName := edtFindBizName.Text;
          BizFind2.ShowModal;
        finally
          if BizFind2.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind2.txtSelectName;
            Self.edtFindBizCode.Text := BizFind2.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind2.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM417.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM417.edtFindRateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM417.edtForcePriceExit(Sender: TObject);
begin
  if Length(Trim(edtForcePrice.Text)) = 0 then edtForcePrice.Text := '0';
  edtForcePrice.Text := Add_Comma(Remove_Comma(edtForcePrice.Text));
end;

procedure TBM417.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM417.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
      CanClose := False;
    end;
  end;
  }
end;

procedure TBM417.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(10, 30);
end;

procedure TBM417.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM417.FormShow(Sender: TObject);
begin
  DataFetch;
end;

procedure TBM417.grdMainCanDeleteRow(Sender: TObject; ARow: Integer;
  var CanDelete: Boolean);
begin
  if (grdMain.Cells[9, 1] = '') and (grdMain.Cells[1, 1] = '') then begin
    CanDelete := False;
    Exit;
  end;

  if Application.MessageBox('해당 항목을 삭제 하시겠습니까?', '확인', MB_YESNO) = IDNO then begin
    CanDelete := False;
  end else begin
    CanDelete := True;

    grdMain.SelectRows(ARow, 1);
    with grdMain do begin
      if Trim(SelectedText()) <> '' then begin
        if grdMain.Cells[14, ARow] = '0' then begin
          if Length(grdDelete.Cells[0, 1]) <> 0 then grdDelete.AddRow;
          grdDelete.Cells[0, grdDelete.RowCount-1] := grdMain.Cells[20, ARow];
        end;
        ClearRows(ARow, 1);
        if RowCount > 3 then begin
          RemoveSelectedRows;
          AutoNumberCol(0);
        end;
      end;
    end;
    UpdateSummary;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM417.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [5..7]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM417.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if ACol in [6..7] then begin
    if Value = '' then Value := '0';
  end;
  UpdateSummary;
end;

procedure TBM417.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4..9]) then hAlign := taRightJustify;
end;

procedure TBM417.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [5..7]) and (ARow <> 0) and (ARow <> grdMain.RowCount-1) then begin
    ABrush.Color := clYellow;
    AFont.Color := clRed;
  end;
  if grdMain.Cells[13, ARow] = '1' then begin
    if (ARow <> 0) and (ARow <> grdMain.RowCount-1) then ABrush.Color := $0004DCFB;
  end;
end;

procedure TBM417.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol in [5..7] then AEditor := edPositiveNumeric;
end;

procedure TBM417.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM417.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
    with grdMain do begin
      BeginUpdate;
      if Col = 6 then begin
        Cells[5, Row] := FormatFloat('##0.##',Floats[6, Row] / Floats[4, Row] * 100);
        Floats[9, Row] := Floats[6, Row] * Floats[7, Row];
      end else if Col = 7 then begin
        Floats[9, Row] := Floats[6, Row] * Floats[7, Row];
      end else if Col = 5 then begin
        Floats[6, Row] := Floats[4, Row] * Floats[5, Row] / 100;
        Floats[9, Row] := Floats[6, Row] * Floats[7, Row];
      end;
      EndUpdate;
      UpdateSummary;
    end;
  end;
end;

procedure TBM417.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM417.UpdateSummary;
begin
  with grdMain do begin
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Cells[2, RowCount-1] := '등록종수 = ' + FormatFloat('#,##0',RowCount-2) + ' 종';
    Cells[3, RowCount-1] := '';
    Cells[4, RowCount-1] := '';
    Cells[5, RowCount-1] := '';
    Cells[6, RowCount-1] := '';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM417.WMSCANCODE(var message: TMessage);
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
