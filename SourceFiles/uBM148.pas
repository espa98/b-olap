unit uBM148;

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
  TBM148 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    grdDetail: TAdvStringGrid;
    edtPubName: TEdit;
    StatusBar1: TStatusBar;
    Label3: TLabel;
    btnFind: TLMDButton;
    Label2: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnChangeCall: TLMDButton;
    btnPubDelete: TLMDButton;
    btnSelect: TLMDButton;
    btnelectCancel: TLMDButton;
    btnGoodsDetail: TLMDButton;
    MainPanel: TLMDSimplePanel;
    Label4: TLabel;
    Label6: TLabel;
    grdMain: TAdvStringGrid;
    Label8: TLabel;
    Label9: TLabel;
    btnGoodsDelete: TLMDButton;
    btnGoodsMerge: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnChangeCallClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnelectCancelClick(Sender: TObject);
    procedure btnSelectClick(Sender: TObject);
    procedure btnGoodsDetailClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnPubDeleteClick(Sender: TObject);
    procedure btnGoodsDeleteClick(Sender: TObject);
    procedure btnGoodsMergeClick(Sender: TObject);
  private
    { Private declarations }
    xPubCode, xPubName : string;
  public
    { Public declarations }
  end;

var
  BM148: TBM148;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uPubFind1, uGoodsFind2,
  uGoodsDetail;

procedure TBM148.btnChangeCallClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  if grdDetail.Cells[0, 1] = '' then Exit;

  xPubName := '';
  xPubCode := '';
  PubFind1 := TPubFind1.Create(Self);
  try
    PubFind1.ShowModal;
  finally
    if PubFind1.ModalResult = mrOK then begin
      xPubName := PubFind1.txtSelectName;
      xPubCode := PubFind1.txtSelectCode;
    end else begin
      xPubName := '';
      xPubCode := '';
    end;
    PubFind1.free;
  end;

  if xPubCode = '' then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      BeginUpdate;
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(5, i, Allow);
        if Allow then begin
          SQLText := 'update goods set '
                   + '  pubcode = ''' + xPubCode + ''' '
                   + 'where goodscode = ''' + Cells[11, i] + ''' ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      EndUpdate;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('출판사정보 변경이 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('출판사정보 변경이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
  grdMain.OnRowChanging(Self, grdMain.Row, grdMain.Row, Allow);
end;

procedure TBM148.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM148.btnelectCancelClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(5, i, False);
    end;
    EndUpdate;
  end;
end;

procedure TBM148.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  edtPubName.Text := TrimMASK(edtPubName.Text);

  GridClear(grdMain);
  GridClear(grdDetail);
  grdDetail.RowCount := 2;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select pubcode, name from pub where name like ''' + edtPubName.text + '%'' order by name, pubcode ';
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          cells[0, i] := inttostr(i);
          cells[1, i] := fieldbyname('pubcode').asstring;
          cells[2, i] := fieldbyname('name').asstring;
          Next;
        end;
        EndUpdate();
        for i := 0 to 2 do Cells[i, RowCount-1] := '';
        Cells[2, RowCount-1] := '출판사수 : ' + IntTostr(RecordCount) + ' 건';
        FloatingFooter.Invalidate;
        Row := 1;
      end else begin
        RowCount := 3;
      end;
    end;
  finally
    grdMain.SetFocus;
    grdMain.OnRowChanging(Self, 0, 1, Allow);
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM148.btnGoodsDeleteClick(Sender: TObject);
var
  Allow : Boolean;
begin
  with grdDetail do begin
    if Application.MessageBox(
      PChar('도 서 명 : ' + Cells[1, Row] + #13 + #13 +
            '출판사명 : ' + grdMain.Cells[2, grdMain.Row] + #13 + #13 +
            '저 자 명 : ' + Cells[2, Row] + #13 + #13 +
            '위의 도서를 삭제하시겠습니까?'), '경고', MB_YESNO) = IDYES then begin
      Screen.Cursor := crSQLWait;
      dm1.OraSession1.StartTransaction;
      try
        //--goodsdelete insert
        SQLText := 'insert into goods_delete select * from goods where goodscode = ''' + Cells[11, Row] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;

        //--goods delete
        SQLText := 'delete from goods where goodscode = ''' + Cells[11, Row] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;

        //--goodsrate
        {
        SQLText := 'delete from goodsrate where goodscode = ''' + Cells[11, Row] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;
        }
        {
        //--stock
        SQLText := 'delete from stock where goodscode = ''' + Cells[11, Row] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;
        //--stockmanage
        SQLText := 'delete from stockmanage where goodscode = ''' + Cells[11, Row] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;
        }

        dm1.OraSession1.Commit;
        Application.MessageBox('도서 삭제를 성공하였습니다..', '확인', MB_OK);
      except
        dm1.OraSession1.RollBack;
        Application.MessageBox('도서 삭제를 실패하였습니다.', '확인', MB_OK);
      end;
      Screen.Cursor := crDefault;
      grdMain.OnRowChanging(Sender, grdMain.Row, grdMain.Row, Allow);
    end;
    SetFocus;
  end;
end;

procedure TBM148.btnGoodsDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdDetail.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdDetail.Cells[11, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
  grdDetail.SetFocus;
end;

procedure TBM148.btnGoodsMergeClick(Sender: TObject);
var
  tmpModify, Allow : Boolean;
  newGoodsCode, oldGoodsCode : string;
  Pub_Code, GoodsName, oldGoodsName, newGoodsName : string;
  //--ireal_ea : integer;
begin
  tmpModify := False;
  oldGoodsCode := grdDetail.Cells[11, grdDetail.Row];
  oldGoodsName := grdDetail.Cells[1, grdDetail.Row];
  Pub_Code := grdDetail.Cells[12, grdDetail.Row];

  GoodsName := '(' + Trim(oldGoodsCode) + ') ' + Trim(oldGoodsName) + '  (정가:' + grdDetail.Cells[3, grdDetail.Row] + ')';

  GoodsFind2 := TGoodsFind2.Create(Self);
  try
    GoodsFind2.edtSelectText.Text := GoodsName;
    GoodsFind2.txtSelectName := oldGoodsName;
    GoodsFind2.ShowModal;
  finally
    if GoodsFind2.ModalResult = mrOK then begin
      newGoodsName := GoodsFind2.txtSelectName;
      newGoodsCode := GoodsFind2.txtSelectCode;
      tmpModify := True;
    end else begin
      newGoodsName := '';
      newGoodsCode := '';
      tmpModify := False;
    end;
    GoodsFind2.free;
  end;

  if tmpModify then begin
    if Application.MessageBox(
      PChar('도 서 명 : ' + oldGoodsName + ' --> ' + newGoodsName + #13 + #13 +
            '도서코드 : ' + oldGoodsCode + ' --> ' + newGoodsCode + #13 + #13 +
            '위의 도서를 병합하시겠습니까?'), '경고', MB_YESNO) = IDYES then begin
      Screen.Cursor := crSQLWait;
      dm1.OraSession1.StartTransaction;
      try
        {
        //--buyde
        ssql := 'update buyde set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--creditde
        ssql := 'update creditde set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--deliveryde
        ssql := 'update deliveryde set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--estimatede
        ssql := 'update estimatede set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--event
        ssql := 'update event set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--gift
        ssql := 'update gift set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--intradede
        ssql := 'update intradede set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--modibuyde
        ssql := 'update modibuyde set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.text := ssql;
          ExecSQL;
        end;
        //--orders
        ssql := 'select * from orders where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from orders '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' '
                + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update orders set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update orders set '
                  + '  goods_ea = goods_ea + ' + dm1.cdsselect3.fieldbyname('goods_ea').asstring + ','
                  + '  instock_ea = instock_ea + ' + dm1.cdsselect3.fieldbyname('instock_ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from orders '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--request
        ssql := 'select * from request where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from request '
                + ' where reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' '
                + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update request set goodscode = ''' + newGoodsCode + ''' '
                  + ' where reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update request set '
                  + '  req_ea = req_ea + ' + dm1.cdsselect3.fieldbyname('req_ea').asstring
                  + ' where reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' '
                  + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from request '
                  + ' where reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and special_flag = ''' + dm1.cdsselect3.fieldbyname('special_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--returnde
        ssql := 'update returnde set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
        //--salede
        ssql := 'update salede set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
        //--tsalede
        ssql := 'update tsalede set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
        //--salebuyrate
        ssql := 'select * from salebuyrate where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from salebuyrate '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' '
                + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update salebuyrate set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                  + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update salebuyrate set '
                  + '  ea = ea + ' + dm1.cdsselect3.fieldbyname('ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                  + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from salebuyrate '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                  + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--tsalebuyrate
        ssql := 'select * from tsalebuyrate where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from tsalebuyrate '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' '
                + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update tsalebuyrate set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                  + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update tsalebuyrate set '
                  + '  ea = ea + ' + dm1.cdsselect3.fieldbyname('ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                  + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from tsalebuyrate '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and sale_date = ''' + dm1.cdsselect3.fieldbyname('sale_date').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and salebuy_rate = ' + dm1.cdsselect3.fieldbyname('salebuy_rate').asstring
                  + '   and sale_cost = ' + dm1.cdsselect3.fieldbyname('sale_cost').asstring;
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--stock
        ssql := 'select * from stock where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from stock '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' '
                + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                + '   and buy_rate = ' + dm1.cdsselect3.fieldbyname('buy_rate').asstring
                + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update stock set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and buy_rate = ' + dm1.cdsselect3.fieldbyname('buy_rate').asstring
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update stock set '
                  + '  commit_ea = commit_ea + ' + dm1.cdsselect3.fieldbyname('commit_ea').asstring + ', '
                  + '  sellout_ea = sellout_ea + ' + dm1.cdsselect3.fieldbyname('sellout_ea').asstring + ', '
                  + '  cashbuy_ea = cashbuy_ea + ' + dm1.cdsselect3.fieldbyname('cashbuy_ea').asstring + ', '
                  + '  return_ea = return_ea + ' + dm1.cdsselect3.fieldbyname('return_ea').asstring + ', '
                  + '  deli_ea = deli_ea + ' + dm1.cdsselect3.fieldbyname('deli_ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and buy_rate = ' + dm1.cdsselect3.fieldbyname('buy_rate').asstring
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from stock '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' '
                  + '   and buy_rate = ' + dm1.cdsselect3.fieldbyname('buy_rate').asstring
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--stock_summary
        ssql := 'select * from stock_summary where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from stock_summary '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update stock_summary set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update stock_summary set '
                  + '  sum1_ea = sum1_ea + ' + dm1.cdsselect3.fieldbyname('sum1_ea').asstring + ', '
                  + '  sum2_ea = sum2_ea + ' + dm1.cdsselect3.fieldbyname('sum2_ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from stock_summary '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--stockmanage
        ssql := 'select * from stockmanage where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from stockmanage '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update stockmanage set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'delete from stockmanage '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--stock_create
        ssql := 'select * from stock_create where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from stock_create '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update stock_create set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                  + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                  + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            if length(dm1.cdsselect3.fieldbyname('real_ea').asstring) = 0 then begin
              ireal_ea := 0;
            end else begin
              ireal_ea := dm1.cdsselect3.fieldbyname('real_ea').asinteger;
            end;
            ssql := 'update stock_create set '
                  + '  etcbiz_ea = etcbiz_ea + ' + dm1.cdsselect3.fieldbyname('etcbiz_ea').asstring + ', '
                  + '  ownerbiz_ea = ownerbiz_ea + ' + dm1.cdsselect3.fieldbyname('ownerbiz_ea').asstring + ', '
                  + '  return_ea = return_ea + ' + dm1.cdsselect3.fieldbyname('return_ea').asstring + ', '
                  + '  deli_ea = deli_ea + ' + dm1.cdsselect3.fieldbyname('deli_ea').asstring + ', '
                  + '  stock_ea = stock_ea + ' + dm1.cdsselect3.fieldbyname('stock_ea').asstring + ', '
                  + '  real_ea = real_ea + ' + inttostr(ireal_ea) + ', '
                  + '  differ_ea = differ_ea + ' + dm1.cdsselect3.fieldbyname('differ_ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                  + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                  + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from stock_create '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                  + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                  + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--stock_decision
        ssql := 'select * from stock_decision where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from stock_decision '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and deci_date = ''' + dm1.cdsselect3.fieldbyname('deci_date').asstring + ''' '
                + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' '
                + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update stock_decision set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and deci_date = ''' + dm1.cdsselect3.fieldbyname('deci_date').asstring + ''' '
                  + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                  + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                  + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'update stock_create set '
                  + '  stock_ea = stock_ea + ' + dm1.cdsselect3.fieldbyname('stock_ea').asstring + ', '
                  + '  real_ea = real_ea + ' + dm1.cdsselect3.fieldbyname('real_ea').asstring + ', '
                  + '  differ_ea = differ_ea + ' + dm1.cdsselect3.fieldbyname('differ_ea').asstring
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and deci_date = ''' + dm1.cdsselect3.fieldbyname('deci_date').asstring + ''' '
                  + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                  + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                  + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                  + '   and goodscode = ''' + newGoodsCode + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);

            ssql := 'delete from stock_create '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and deci_date = ''' + dm1.cdsselect3.fieldbyname('deci_date').asstring + ''' '
                  + '   and reg_date = ''' + dm1.cdsselect3.fieldbyname('reg_date').asstring + ''' '
                  + '   and reg_index = ' + dm1.cdsselect3.fieldbyname('reg_index').asstring
                  + '   and check_div = ''' + dm1.cdsselect3.fieldbyname('check_div').asstring + ''' '
                  + '   and pubbiz_code = ''' + dm1.cdsselect3.fieldbyname('pubbiz_code').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' '
                  + '   and bizcode = ''' + dm1.cdsselect3.fieldbyname('bizcode').asstring + ''' '
                  + '   and buydiv_flag = ''' + dm1.cdsselect3.fieldbyname('buydiv_flag').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--substitutionde
        ssql := 'update substitutionde set goodscode = ''' + newGoodsCode + ''' '
              + ' where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
        //--goodsrate
        ssql := 'select * from goodsrate where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from goodsrate '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update goodsrate set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'delete from goodsrate '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        //--goodsde
        ssql := 'select * from goodsde where goodscode = ''' + newGoodsCode + ''' ';
        dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        if dm1.cdsselect4.recordcount = 0 then begin
          ssql := 'update goodsde set goodscode = ''' + newGoodsCode + ''' '
                + ' where goodscode = ''' + oldGoodsCode + ''' ';
          dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
        end else begin
          ssql := 'delete from goodsde where goodscode = ''' + oldGoodsCode + ''' ';
          dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
        end;
        //--goodsasdd
        ssql := 'select * from goodsasdd where goodscode = ''' + oldGoodsCode + ''' ';
        dm1.cdsselect3.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        while not dm1.cdsselect3.eof do begin
          ssql := 'select * from goodsasdd '
                + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                + '   and goodscode = ''' + newGoodsCode + ''' ';
          dm1.cdsselect4.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
          if dm1.cdsselect4.recordcount = 0 then begin
            ssql := 'update goodsasdd set goodscode = ''' + newGoodsCode + ''' '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end else begin
            ssql := 'delete from goodsasdd '
                  + ' where branchcode = ''' + dm1.cdsselect3.fieldbyname('branchcode').asstring + ''' '
                  + '   and goodscode = ''' + dm1.cdsselect3.fieldbyname('goodscode').asstring + ''' ';
            dm1.ScktConnect.AppServer.ddbook_Write1(ssql);
          end;
          dm1.cdsselect3.next;
        end;
        }

        //--goodsmerge
        SQLText := 'insert into goodsmerge select * from goods where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;

        SQLText := 'update goodsmerge set wholecode = ''' + newGoodsCode + ''' '
                 + ' where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;

        //--goods
        SQLText := 'delete from goods where goodscode = ''' + oldGoodsCode + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;

        Application.MessageBox('도서 병합을 성공하였습니다.', '확인', MB_OK);
        grdMain.OnRowChanging(Sender, grdMain.Row, grdMain.Row, Allow);
      except
        dm1.OraSession1.RollBack;
        Application.MessageBox('도서 병합을 실패하였습니다.', ddcaution, mb_ok);
      end;
      Screen.Cursor := crDefault;
    end;
  end;
  grdDetail.SetFocus;
end;

procedure TBM148.btnPubDeleteClick(Sender: TObject);
begin
  SQLText := 'select goodscode from goods where pubcode = ''' + grdMain.Cells[1, grdMain.Row] + ''' ';
  with grdMain, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      Application.MessageBox('해당 출판사의 도서가 존재합니다.' + #13 + #13 +
                             '도서를 먼저 삭제하시고 출판사를 삭제하시기 바랍니다.', '경고', MB_OK);
    end else begin
      if Application.MessageBox(
        PChar('출판사명 : ' + Cells[2, Row] + #13 + #13 +
              '위의 출판사를 삭제하시겠습니까?'), '확인', MB_YESNO) = IDYES then begin
        Screen.Cursor := crSQLWait;
        dm1.OraSession1.StartTransaction;
        try
          {
          //--pub_dup
          SQLText := 'delete from pub_dup where pubcode = ''' + Cells[1, Row] + ''' ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.text := SQLText;
            ExecSQL;
          end;

          //--main_biz
          SQLText := 'delete from main_biz where pubcode = ''' + Cells[1, Row] + ''' ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.text := SQLText;
            ExecSQL;
          end;
          }
          //--pub
          SQLText := 'insert into pub_delete select * from pub where pubcode = ''' + Cells[1, Row] + ''' ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.text := SQLText;
            ExecSQL;
          end;

          SQLText := 'delete from pub where pubcode = ''' + Cells[1, Row] + ''' ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.text := SQLText;
            ExecSQL;
          end;

          dm1.OraSession1.Commit;
          Application.MessageBox('출판사 삭제를 성공하였습니다..', '확인', MB_OK);
        except
          dm1.OraSession1.RollBack;
          Application.MessageBox('출판사 삭제를 실패하였습니다.', '확인', MB_OK);
        end;
        Screen.Cursor := crDefault;
        btnFind.OnClick(Self);
      end;
    end;
    SetFocus;
  end;
end;

procedure TBM148.btnSelectClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(5, i, True);
    end;
    EndUpdate;
  end;
end;

procedure TBM148.edtPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM148.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM148.FormCreate(Sender: TObject);
begin
  grdDetail.HideColumns(6, 14);
  with grdDetail do begin
    AddCheckBoxColumn(5);
    AddCheckBox(5, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM148.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM148.FormShow(Sender: TObject);
begin
  edtPubName.SetFocus;
end;

procedure TBM148.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 5 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM148.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    UnHideColumns(6, 14);
    SortSettings.Column := ACol;
    QSort;
    Repaint;
    HideColumns(6, 14);
    AutoNumberCol(0);
  end;
end;

procedure TBM148.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol = 5) then HAlign := taCenter;
end;

procedure TBM148.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..2, 4, 5 : AStyle := ssAlphabetic;
             3 : AStyle := ssFinancial;
  end;
end;

procedure TBM148.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [1, 2] then begin
      SortSettings.Column := ACol;
      QSort;
    end;
    AutoNumberCol(0);
  end;
end;

procedure TBM148.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
end;

procedure TBM148.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1, 2 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM148.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;
  SQLText := 'select goodscode, name, writer, pubcode, price '
           + 'from goods '
           + 'where pubcode = ''' + grdMain.Cells[1, NewRow] + ''' '
           + 'order by name, writer ';
  with dm1.OraQuery4, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        cells[0, i] := inttostr(i);
        cells[1, i] := fieldbyname('name').asstring;
        cells[2, i] := fieldbyname('writer').asstring;
        floats[3,i] := fieldbyname('price').ascurrency;
        Cells[4, i] := '';
        AddCheckBox(5, i, False, False);
        cells[11, i] := fieldbyname('goodscode').asstring;
        cells[12, i] := fieldbyname('pubcode').asstring;
        Next;
      end;
      EndUpdate;
      Row := 1;

      for i := 0 to 5 do Cells[i, RowCount-1] := '';
      Cells[1, RowCount-1] := '도서종수 : ' + IntTostr(RecordCount) + ' 종';
      FloatingFooter.Invalidate;
    end else begin
      Application.messagebox('검색된 데이타가 없습니다.', ddinformation, mb_ok);
      RowCount := 3;
    end;
  end;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

end.
