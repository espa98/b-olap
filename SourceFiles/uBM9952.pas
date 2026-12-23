unit uBM9952;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass,
  LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM9952 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    OpenDialog1: TOpenDialog;
    AdvGridExcelIO2: TAdvGridExcelIO;
    btnExcelFileOpen: TLMDButton;
    btnBizChange: TLMDButton;
    btnPubChange: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnExcelFileOpenClick(Sender: TObject);
    procedure btnPubChangeClick(Sender: TObject);
    procedure btnBizChangeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM9952: TBM9952;
  SQLText: string;

implementation

{$R *.dfm}

uses uDataUnit, uMainForm;

procedure TBM9952.btnBizChangeClick(Sender: TObject);
var
  SQLText : string;
begin
  if Application.MessageBox(PChar(cmbbxBranch.Text + ' 위치도서정보를' + #13#13 + '초기화하시겠습니까?'), '확인', MB_YESNO)= IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from locate_goods '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
  Application.MessageBox('위치분류 도서정보가 초기화되었습니다.', '확인', MB_OK);
end;

procedure TBM9952.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM9952.btnExcelFileOpenClick(Sender: TObject);
begin
  //--if OpenDialog1.Execute then AdvGridExcelIO1.XLSImport(OpenDialog1.FileName);
  if OpenDialog1.Execute then grdDetail.LoadFromXLS(OpenDialog1.FileName);
end;

procedure TBM9952.btnPubChangeClick(Sender: TObject);
var
  i, nIndex, nCnt, nRead : integer;
  xBranch, xLocateCode, xGoodsCode, xExistLocate : string;
  SQLText : string;
begin
  nIndex := 0;
  nCnt := 0;
  nRead := 0;
  dm1.OraSession1.StartTransaction;
  try

    for i := 1 to grdDetail.RowCount-1 do begin
      grdDetail.Row := i;
      grdDetail.SetFocus;
      Application.ProcessMessages;

      if Trim(grdDetail.Cells[0, i]) = '' then Continue;

      xBranch := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
      xLocateCode := Trim(grdDetail.Cells[0, i]);

      Inc(nCnt);
      SQLText := 'select * from goods where barcode = ''' + Trim(grdDetail.Cells[1, i]) + ''' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          Inc(nRead);
        end else begin
          while not dm1.OraQuery2.EOF do begin
            xGoodsCode := dm1.OraQuery2.FieldByName('goodscode').AsString;

            xExistLocate := 'N';
            SQLText := 'select * from locate_goods '
                     + 'where branchcode = ''' + xBranch + ''' '
                     + '  and goodscode = ''' + xGoodsCode + ''' ';
            with dm1.OraQuery1 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                if FieldByName('locate1_code').AsString = xLocateCode then xExistLocate := 'Y';
                if FieldByName('locate2_code').AsString = xLocateCode then xExistLocate := 'Y';
                if FieldByName('locate3_code').AsString = xLocateCode then xExistLocate := 'Y';
              end;
            end;
            if xExistLocate = 'Y' then begin
              dm1.OraQuery2.Next;
              Continue;
            end;

            SQLText := 'select * from locate_goods '
                     + 'where branchcode = ''' + xBranch + ''' '
                     + '  and goodscode = ''' + xGoodsCode + ''' ';
            with dm1.OraQuery1 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                         + 'values ('
                         + ' ''' + xBranch + ''', '
                         + ' ''' + xGoodsCode + ''', '
                         + ' ''' + xLocateCode + ''', '
                         + ' '''', '
                         + ' '''') ';
                with dm1.OraQuery3 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end else if RecordCount = 1 then begin
                if dm1.OraQuery1.FieldByName('locate2_code').AsString = '' then begin
                  SQLText := 'update locate_goods set locate2_code =  ''' + xLocateCode + ''' '
                           + 'where branchcode = ''' + xBranch + ''' '
                           + '  and goodscode = ''' + xGoodsCode + ''' ';
                end else begin
                  SQLText := 'update locate_goods set locate3_code =  ''' + xLocateCode + ''' '
                           + 'where branchcode = ''' + xBranch + ''' '
                           + '  and goodscode = ''' + xGoodsCode + ''' ';
                end;
                with dm1.OraQuery3 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
                dm1.OraQuery2.Next;
                Continue;
              end;
            end;
            dm1.OraQuery2.Next;
          end;
        end;
      end;

      Inc(nIndex);
      if nIndex > 999 then begin
        nIndex := 0;
        dm1.OraSession1.Commit;
        dm1.OraSession1.StartTransaction;
      end;

    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;

  Application.MessageBox('위치분류 도서정보가 등록되었습니다.', '확인', MB_OK);
end;

procedure TBM9952.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM9952.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM9952.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [0..12] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM9952.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
  end;
end;

procedure TBM9952.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 5..7, 8, 12, 13]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 11]) then HAlign := taRightJustify;
end;

procedure TBM9952.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1..4, 6..10, 12, 13 : AStyle := ssAlphabetic;
    5, 11 : AStyle := ssFinancial;
  end;
end;

end.
