unit uBM420;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM420 = class(TForm)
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
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFindDe: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    dtpToDate: TDateTimePicker;
    btnFind: TLMDButton;
    btnRegist: TLMDButton;
    btnRegistCancel: TLMDButton;
    Label1: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    grdFind: TAdvStringGrid;
    Splitter1: TSplitter;
    edtFindBizCode: TEdit;
    SearchPanel: TLMDSimplePanel;
    Label11: TLabel;
    edtFindGoods: TEdit;
    btnGoodsAppend: TLMDButton;
    Label12: TLabel;
    memMemo: TMemo;
    btnGoodsDelete: TLMDButton;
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
    procedure grdMainKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdFindDeGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure edtFindGoodsEnter(Sender: TObject);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure grdFindDeDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdFindDeKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnRegistCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure grdMainCanDeleteRow(Sender: TObject; ARow: Integer;
      var CanDelete: Boolean);
    procedure btnGoodsDeleteClick(Sender: TObject);
  private
    { Private declarations }
    xSearchGoodsCode : string;
    procedure UpdateSummary;
    function NewDeliNoCreate : string;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM420: TBM420;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_0, GUnit_3, GUnit_4, uDataUnit, uBizFind2, uGoodsFind3,
  uBM420_1;

procedure TBM420.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM420.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdFind);
  GridClear(grdFindDe);
  SQLText := 'select to_date(complete_date,''yyyy-mm-dd'') as complete_date, deli_no '
           + 'from delivery '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and state_flag = ''2'' '
           + '  and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + 'order by complete_date desc, deli_no ';
  with dm1.OraQuery3, grdFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      edtFindGoods.SetFocus;
      Exit;
    end;
    RowCount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('complete_date').AsString;
      Cells[2, i] := Copy(FieldByName('deli_no').AsString,1,8) + '-' + Copy(FieldByName('deli_no').AsString,9,4);
      Cells[3, i] := FieldByName('deli_no').AsString;
      Next;
    end;
    EndUpdate;
    Row := 1;
    OnRowChanging(Sender, 0, 1, Allow);
  end;
  edtFindGoods.SetFocus;
end;

procedure TBM420.btnGoodsAppendClick(Sender: TObject);
var
  xSearchCode, xGoodsCode, xGoodsName : string;
  i, xOfferRate : integer;
  CodeFlag :TCodeFlag;
  Allow : Boolean;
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
      cd_MBOOKS : SQLText := SQLText + 'where barcode = ''' + xSearchCode + ''' ';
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

    xSearchGoodsCode := xGoodsCode;

    SQLText := 'select to_date(d.complete_date,''yyyy-mm-dd'') as complete_date, d.deli_no '
             + 'from delivery d, deliveryde de '
             + 'where d.branchcode = de.branchcode '
             + '  and d.deli_no = de.deli_no '
             + '  and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and d.bizcode = ''' + edtFindBizCode.Text + ''' '
             + '  and d.state_flag = ''2'' '
             + '  and de.goodscode = ''' + xSearchGoodsCode + ''' '
             + 'order by d.complete_date desc, d.deli_no ';
    with dm1.OraQuery3, grdFind do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('complete_date').AsString;
          Cells[2, i] := Copy(FieldByName('deli_no').AsString,1,8) + '-' + Copy(FieldByName('deli_no').AsString,9,4);
          Cells[3, i] := FieldByName('deli_no').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
        OnRowChanging(Sender, 0, 1, Allow);
      end;
    end;
  finally
    if dm1.OraQuery3.RecordCount = 1 then begin
      grdFindDe.OnDblClickCell(Sender, 1, 1);
    end;
    if dm1.OraQuery3.RecordCount = 0 then begin
      SQLText := 'select reg_date, biz_offerrate '
               + 'from delivery '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
               + 'order by reg_date desc ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          xOfferRate := 100;
        end else begin
          xOfferRate := FieldByName('biz_offerrate').AsInteger;
        end;
      end;

      SQLText := 'select g.goodscode, g.name goodsname, p.name pubname, '
               + '  g.pubcode, g.writer, g.price '
               + 'from goods g, pub p '
               + 'where g.pubcode = p.pubcode '
               + '  and g.goodscode = ''' + xSearchGoodsCode + ''' ';
      with dm1.OraQuery4, grdMain do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          RowSelect[Row] := False;
          if not((RowCount = 3) and (Cells[0,1] = '')) then AddRow;
          BeginUpdate;
          Cells[0, RowCount-2] := IntToStr(RowCount-2);
          Cells[1, RowCount-2] := FieldByName('goodsname').AsString;
          Cells[2, RowCount-2] := FieldByName('pubname').AsString;
          Cells[3, RowCount-2] := FieldByName('writer').AsString;
          Floats[4,RowCount-2] := FieldByName('price').AsCurrency;
          Cells[5, RowCount-2] := IntToStr(xOfferRate);
          Floats[6,RowCount-2] := FieldByName('price').AsCurrency * xOfferRate / 100;
          Floats[7,RowCount-2] := 0;
          Floats[8,RowCount-2] := 1;
          Floats[9,RowCount-2] := Floats[6, RowCount-2];

          Cells[10,RowCount-2] := FieldByName('goodscode').asstring;
          Cells[11,RowCount-2] := FieldByName('pubcode').asstring;
          EndUpdate;
          UpdateSummary;
          Row := RowCount-2;
          RowSelect[Row] := True;
          SetFocus;
          SelectRange(8, 8, Row, Row);
        end;
      end;
    end;
  end;
end;

procedure TBM420.btnGoodsDeleteClick(Sender: TObject);
var
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then Exit;
  grdMain.OnCanDeleteRow(Self, grdMain.Row, Allow);
end;

procedure TBM420.btnRegistCancelClick(Sender: TObject);
begin
  if (grdMain.Cells[1, 1] <> '') then begin
    if Application.MessageBox('등록작업을 취소하시겠습니까?', '확인', MB_YESNO) = IDYES then begin
      memMemo.Clear;
      GridClear(grdMain);
      edtFindBizName.SetFocus;
    end;
  end;
end;

procedure TBM420.btnRegistClick(Sender: TObject);
var
  i : integer;
  xDeliveryNo : string;
begin
  xDeliveryNo := NewDeliNoCreate;

  if xDeliveryNo = '' then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      SQLText := 'insert into delivery (branchcode, deli_no, esti_no, bizcode, out_totalmoney, '
              + '  in_totalmoney, biz_offerrate, state_flag, reg_date, complete_date, '
              + '  bill_date, print_date, emp_no, memo) '
              + 'values ('
              + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
              + ' ''' + xDeliveryNo + ''', '
              + ' '''', '
              + ' ''' + edtFindBizCode.Text  + ''', '
              + ' 0, '
              + ' '   + CurrToStr(Floats[9, RowCount-1]) + ', '
              + ' 0, '
              + ' ''4'', '
              + ' ''' + Copy(xDeliveryNo,1,8) + ''', '   //--+ ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
              + ' ''' + Copy(xDeliveryNo,1,8) + ''', '   //--+ ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
              + ' '''', '
              + ' '''', '
              + ' ''' + MainForm.UserCode + ''', '
              + ' ''' + Trim(memMemo.Text) + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-2 do begin
        SQLText := 'select bizcode, buy_rate, buydiv_flag, sum(commit_ea+sellout_ea+cashbuy_ea) stock_ea '
                 + 'from stock '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + Cells[10, i] + ''' '
                 + 'group by bizcode, buy_rate, buydiv_flag '
                 + 'order by stock_ea desc, buy_rate ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;

        SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, '
                 + '  goodscode, goodsname, pubcode, pubname, writer, deli_ea, '
                 + '  summary_ea, offercost, price, offerrate, buyrate, force_flag, '
                 + '  emp_no, reg_date, carryin_flag, bizcode, buydiv_flag, org_index, vat_flag) '
                 + 'values ('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + xDeliveryNo + ''', '
                 + ' '   + IntToStr(i) + ', '
                 + ' ''' + Cells[10, i] + ''', '
                 + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                 + ' ''' + Cells[11, i] + ''', '
                 + ' ''' + Cells[2, i] + ''', '
                 + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                 + ' '   + IntToStr(Ints[8, i]) + ', '
                 + ' 0, '
                 + ' '   + CurrToStr(Floats[6, i]) + ', '
                 + ' '   + CurrToStr(Floats[4, i]) + ', '
                 + ' '   + Cells[5, i] + ', '
                 + ' '   + dm1.OraQuery4.FieldByName('buy_rate').AsString + ', '
                 + ' ''0'', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + Copy(xDeliveryNo,1,8) + ''', '   //--+ ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                 + ' ''1'', '
                 + ' ''' + dm1.OraQuery4.FieldByName('bizcode').AsString + ''', '
                 + ' ''' + dm1.OraQuery4.FieldByName('buydiv_flag').AsString + ''', '
                 + IntToStr(i) + ', '
                 + ' ''' + Cells[12, i] + ''') ';
        //--showmessage(SQLText);
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('반입을 등록하였습니다.', '확인', MB_OK);
    memMemo.Clear;
    GridClear(grdMain);
    edtFindBizName.SetFocus;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('반입 등록을 실패했습니다.',dderror,MB_OK);
  end;
end;

procedure TBM420.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM420.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdFind.Cells[1, 1]) = 0 then Exit;

  GridClear(grdFindDe);
  SQLText := 'select goodscode, goodsname, org_index, writer, price, offercost, offerrate, '
           + '  pubcode, pubname, force_flag, vat_flag, sum(deli_ea) deli_ea, sum(summary_ea) summary_ea '
           + 'from deliveryde '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and deli_no = ''' + grdFind.Cells[3, iRow] + ''' ';
  if Length(Trim(xSearchGoodsCode)) <> 0 then begin
    SQLText := SQLText
           + '  and goodscode = ''' + xSearchGoodsCode + ''' ';
  end;
  SQLText := SQLText
           + 'group by goodscode, goodsname, org_index, writer, price, offercost, offerrate, pubcode, pubname, force_flag, vat_flag '
           + 'order by org_index ';
  with dm1.OraQuery6, grdFindDe do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    BeginUpdate;
    RowCount := RecordCount+1;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('deli_ea').AsInteger;
      Floats[8,i] := FieldByName('offercost').AsCurrency * FieldByName('deli_ea').AsInteger;

      Cells[9, i] := FieldByName('goodscode').AsString;
      Cells[10,i] := FieldByName('pubcode').AsString;
      Cells[11,i] := FieldByName('vat_flag').AsString;
      Next;
    end;
    EndUpdate;
    Row := 1;
  end;
end;

procedure TBM420.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
end;

procedure TBM420.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name like ''' + Trim(edtFindBizName.Text) + '%'' ';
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

procedure TBM420.edtFindGoodsEnter(Sender: TObject);
begin
  xSearchGoodsCode := '';
  edtFindGoods.Clear;
end;

procedure TBM420.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM420.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM420.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      if Application.MessageBox('등록 자료가 남아있습니다.'+#13+#13+'닫기를 원하시면  확인 버튼을 누르십시요.', '확인', MB_OKCANCEL) = IDOK then begin
        CanClose := True;
      end else begin
        CanClose := False;
        edtFindBizName.SetFocus;
      end;
    end;
  end;
end;

procedure TBM420.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(10, 30);
  grdFindDe.HideColumns(9, 20);

  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  nIndex := 0;
  if MainForm.UserLevel3 = 'N' then begin
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject('전지점', TObject(200));
      for i := 1 to RecordCount do begin
        cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
        Next;
      end;
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end;
end;

procedure TBM420.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnRegistCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM420.FormShow(Sender: TObject);
begin
  xSearchGoodsCode := '';
  edtFindBizName.Clear;
  dtpFromDate.SetFocus;
end;

procedure TBM420.grdFindDeDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if FindCol(grdMain, 10, grdFindDe.Cells[9, ARow]) > -1 then begin
    Application.MessageBox('이미 반입 품목에 등록된 상품입니다.', '확인', MB_OK);
    Exit;
  end;

  with grdMain do begin
    RowSelect[Row] := False;
    if not((RowCount = 3) and (Cells[0,1] = '')) then AddRow;
    BeginUpdate;
    Cells[0, RowCount-2] := IntToStr(RowCount-2);
    Cells[1, RowCount-2] := grdFindDe.Cells[1, ARow];
    Cells[2, RowCount-2] := grdFindDe.Cells[2, ARow];
    Cells[3, RowCount-2] := grdFindDe.Cells[3, ARow];
    Floats[4,RowCount-2] := grdFindDe.Floats[4,ARow];
    Cells[5, RowCount-2] := grdFindDe.Cells[5, ARow];
    Floats[6,RowCount-2] := grdFindDe.Floats[6,ARow];
    Floats[7,RowCount-2] := grdFindDe.Floats[7,ARow];
    Floats[8,RowCount-2] := 1;
    Floats[9,RowCount-2] := Floats[6,rowCount-2];

    Cells[10,RowCount-2] := grdFindDe.Cells[9, ARow];
    Cells[11,RowCount-2] := grdFindDe.Cells[10,ARow];
    Cells[12,RowCount-2] := grdFindDe.Cells[11,ARow];
    EndUpdate;
    UpdateSummary;
    Row := RowCount-2;
    RowSelect[Row] := True;
    SetFocus;
    SelectRange(8, 8, Row, Row);
  end;
end;

procedure TBM420.grdFindDeGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then hAlign := taRightJustify;
end;

procedure TBM420.grdFindDeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    key := #0;
    grdFindDe.OnDblClickCell(Sender, grdFindDe.Row, grdFindDe.Col);
  end;
end;

procedure TBM420.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 2]) then hAlign := taCenter;
end;

procedure TBM420.grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdFind.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdFind.SetFocus;
end;

procedure TBM420.grdMainCanDeleteRow(Sender: TObject; ARow: Integer;
  var CanDelete: Boolean);
begin
  if (grdMain.Cells[10, 1] = '') and (grdMain.Cells[1, 1] = '') then begin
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

procedure TBM420.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol = 8) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM420.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if ACol = 8 then begin
    if Value = '' then Value := '0';
  end;
  UpdateSummary;
end;

procedure TBM420.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then hAlign := taRightJustify;
end;

procedure TBM420.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol = 8 then AEditor := edPositiveNumeric;
end;

procedure TBM420.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM420.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  with grdMain do begin
    BeginUpdate;
    if Col = 6 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[6, Row] := Floats[4, Row] * Floats[5, Row] * 0.01;
        Floats[9, Row] := Floats[6, Row] * Floats[8, Row];
      end;
    end else if Col = 8 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[9, Row] := Floats[6, Row] * Floats[8, Row];
      end;
    end;
    EndUpdate;
  end;
  UpdateSummary;
end;

function TBM420.NewDeliNoCreate: string;
var
  xDeliveryDate : string;
begin
  xDeliveryDate := '';
  BM420_1 := TBM420_1.Create(Self);
  try
    BM420_1.dtpCompleteDate.Date := Now();
    BM420_1.ShowModal;
  finally
    if BM420_1.ModalResult = mrOk then begin
      xDeliveryDate := FormatDateTime('yyyymmdd', BM420_1.dtpCompleteDate.Date);
    end;
    BM420_1.Free;
  end;

  if xDeliveryDate = '' then begin
    Result := '';
    Exit;
  end;

  SQLText := 'select max(deli_no)+1 as maxno '
           + 'from delivery '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and deli_no like ''' + xDeliveryDate + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if FieldByName('maxno').AsString = '' then begin
      Result := xDeliveryDate + '0001';  //--FormatDateTime('yyyymmdd', Now()) + '0001';
    end else begin
      Result := FieldByName('maxno').AsString;
    end;
  end;
end;

procedure TBM420.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM420.UpdateSummary;
begin
  with grdMain do begin
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Cells[2, RowCount-1] := '등록종수 = ' + FormatFloat('#,##0',RowCount-2) + ' 종';
    Cells[3, RowCount-1] := '';
    Cells[4, RowCount-1] := '';
    Cells[5, RowCount-1] := '';
    Cells[6, RowCount-1] := '';
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

end.
