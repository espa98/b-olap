unit uBM535;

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
  TBM535 = class(TForm)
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
    ExcelGrid: TAdvStringGrid;
    btnExcel: TLMDButton;
    btnRegist: TLMDButton;
    btnFind: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM535: TBM535;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind3, uBizFind1, uPubFind1;

procedure TBM535.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0 .. 3, 5, 6, 17] then ExportCellAsString := True;
  if GridCol in [4, 7 .. 16] then ExportCellAsString := False;
end;

procedure TBM535.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM535.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  if OpenDialog1.Execute then ExcelGrid.LoadFromXLS(OpenDialog1.FileName);

  GridClear(grdDetail);
  grdDetail.RowCount := ExcelGrid.RowCount;

  grdDetail.BeginUpdate;
  for i := 1 to ExcelGrid.RowCount-1 do begin

    if Trim(ExcelGrid.Cells[0, i]) = '' then Continue;

    grdDetail.Cells[0, i] := ExcelGrid.Cells[0, i];
    grdDetail.Cells[1, i] := ExcelGrid.Cells[1, i];
    grdDetail.Cells[2, i] := ExcelGrid.Cells[2, i];
    grdDetail.Cells[3, i] := ExcelGrid.Cells[3, i];
    grdDetail.Floats[4,i] := ExcelGrid.Floats[4,i];
    grdDetail.Cells[5, i] := ExcelGrid.Cells[6, i];
    grdDetail.Cells[6, i] := ExcelGrid.Cells[7, i];
  end;
  grdDetail.EndUpdate;
  grdDetail.Row := 1;
  grdDetail.SetFocus;
end;

procedure TBM535.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdDetail);

  SQLText := 'select * from best_book '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + 'order by bestcode ';
  with dm1.OraQuery2, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('goodsname').AsString;
        Cells[2, i] := FieldByName('pubname').AsString;
        Cells[3, i] := FieldByName('writer').AsString;
        Floats[4,i] := FieldByName('price').AsCurrency;
        Cells[5, i] := FieldByName('oncate1_name').AsString;
        Cells[6, i] := FieldByName('oncate2_name').AsString;
        Next;
      end;
      EndUpdate;
    end else begin
      RowCount := 2;
    end;
  end;
  grdDetail.Row := 1;
  grdDetail.SetFocus;
end;

procedure TBM535.btnRegistClick(Sender: TObject);
var
  i : integer;
  xBranchCode : string;
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from best_book ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;
    while not dm1.OraQuery7.Eof do begin

      xBranchCode := dm1.OraQuery7.FieldByName('branchcode').AsString;

      for i := 1 to grdDetail.RowCount-1 do begin

        SQLText := 'insert into best_book (branchcode, bestcode, bestname, goodsname, pubname, writer, price, '
                 + '  oncate1_name, oncate2_name) '
                 + ' values('
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + Format('%3.3d', [grdDetail.Ints[0, i]]) + ''', '
                 + ' ''' + grdDetail.Cells[0, i] + '. ' + grdDetail.Cells[1, i] + ''', '
                 + ' ''' + grdDetail.Cells[1, i] + ''', '
                 + ' ''' + grdDetail.Cells[2, i] + ''', '
                 + ' ''' + grdDetail.Cells[3, i] + ''', '
                 + '   ' + FloatToStr(grdDetail.Floats[4, i]) + ', '
                 + ' ''' + grdDetail.Cells[5, i] + ''', '
                 + ' ''' + grdDetail.Cells[6, i] + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      dm1.OraQuery7.Next;
    end;

    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('베스트셀러 등록에 실패하였습니다.', '확인', MB_OK);
    Exit;
  end;
  Application.MessageBox('베스트셀러 정보가 등록되었습니다.', '확인', MB_OK);
end;

procedure TBM535.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM535.FormCreate(Sender: TObject);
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

procedure TBM535.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
end;

end.
