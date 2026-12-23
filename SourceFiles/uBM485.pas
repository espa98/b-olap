unit uBM485;

interface

uses
  GUnit,
  Vcl.Forms, Vcl.Dialogs, tmsAdvGridExcel, Vcl.StdCtrls, CurrEdit, Vcl.ExtCtrls,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  LMDCustomStatusBar, LMDStatusBar, LMDCustomButton, LMDButton, Vcl.Controls,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDControl, LMDCustomControl,
  LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel, System.Classes;

type
  TBM485 = class(TForm)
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
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxBankName: TComboBox;
    Label3: TLabel;
    OpenDialog1: TOpenDialog;
    btnExcelFileOpen1: TLMDButton;
    btnSave: TLMDButton;
    MoneySum: TCurrencyEdit;
    Label4: TLabel;
    lblFileName: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelFileOpen1Click(Sender: TObject);
    procedure cmbbxBankNameChange(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
  private
    { Private declarations }
    xBankCode : string;
  public
    { Public declarations }
  end;

var
  BM485: TBM485;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM485.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM485.btnExcelFileOpen1Click(Sender: TObject);
var
  i : integer;
begin
  if OpenDialog1.Execute then grdDetail.LoadFromXLS(OpenDialog1.FileName);

  lblFileName.Caption := '파일명 : ' + OpenDialog1.FileName;

  for i := grdDetail.RowCount-1 downto 1  do begin
    if grdDetail.Cells[0, i] = '' then grdDetail.RemoveRows(i, 1);
  end;
  grdDetail.AutoSize := True;

  MoneySum.Value := grdDetail.ColumnSum(2, 1, grdDetail.RowCount-1);
end;

procedure TBM485.btnSaveClick(Sender: TObject);
var
  i, nIndex, nIndexNo : integer;
  xBookDate, xBookTime, xIndexNo, xRemark, xBookMoney, xBookKind, xRegDate : string;
  xRemark_Code : string;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 내역이 없습니다.', '확인', MB_OK);
    cmbbxBankName.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;

  dm1.OraSession1.StartTransaction;
  try

    for i := 1 to grdDetail.RowCount-1 do begin

      grdDetail.Row := i;

      xBookDate := Copy(grdDetail.Cells[0, i],1,4)
                 + Copy(grdDetail.Cells[0, i],6,2)
                 + Copy(grdDetail.Cells[0, i],9,2);
      xBookTime := Copy(grdDetail.Cells[0, i],12,2)
                 + Copy(grdDetail.Cells[0, i],15,2)
                 + Copy(grdDetail.Cells[0, i],18,2);
      xRemark := Trim(grdDetail.Cells[1, i]);
      xBookMoney := Remove_Comma(grdDetail.Cells[2, i]);
      xBookKind := Trim(grdDetail.Cells[3, i]);
      xRegDate := FormatDateTime('yyyymmdd', Now());

      //--Remark
      SQLText := 'select * from deposit_remark '
               + 'where deposit_remark = ''' + xRemark + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'select max(remark_code) as maxcode from deposit_remark ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if (dm1.OraQuery8.RecordCount = 0) or (dm1.OraQuery8.FieldByname('MaxCode').AsString = '') then begin
               xRemark_Code := '10001';
            end else begin
              xRemark_Code := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
            end;
          end;

          SQLText := 'insert into deposit_remark (deposit_remark, remark_code) '
                   + ' values ('
                   + ' ''' + xRemark + ''', '
                   + ' ''' + xRemark_Code + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end else begin
          xRemark_Code := FieldByname('remark_code').AsString;
        end;
      end;

      //--Book
      SQLText := 'select * from deposit_book '
               + 'where bank_code = ''' + xBankCode + ''' '
               + '  and deposit_date = ''' + xBookDate + ''' '
               + '  and deposit_time = ''' + xBookTime + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          SQLText := 'select max(to_number(index_no))+1 as index_no from deposit_book '
                   + 'where bank_code = ''' + xBankCode + ''' '
                   + '  and deposit_date = ''' + xBookDate + ''' '
                   + '  and deposit_time = ''' + xBookTime + ''' ';
          with dm1.OraQuery5 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount <> 0 then begin
              xIndexNo := fieldbyname('index_no').AsString;
              SQLText := 'insert into deposit_book (bank_code, deposit_date, deposit_time, '
                       + '  index_no, remark_code, deposit_money, deposit_kind, reg_date) '
                       + ' values ('
                       + ' ''' + xBankCode + ''', '
                       + ' ''' + xBookDate + ''', '
                       + ' ''' + xBookTime + ''', '
                       + ' ''' + xIndexNo + ''', '
                       + ' ''' + xRemark_Code + ''', '
                       + '   ' + xBookMoney + ', '
                       + ' ''' + xBookKind + ''', '
                       + ' ''' + xRegDate + ''') ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
        end else begin
          xIndexNo := '1';
          SQLText := 'insert into deposit_book (bank_code, deposit_date, deposit_time, '
                   + '  index_no, remark_code, deposit_money, deposit_kind, reg_date) '
                   + ' values ('
                   + ' ''' + xBankCode + ''', '
                   + ' ''' + xBookDate + ''', '
                   + ' ''' + xBookTime + ''', '
                   + ' ''' + xIndexNo + ''', '
                   + ' ''' + xRemark_Code + ''', '
                   + '   ' + xBookMoney + ', '
                   + ' ''' + xBookKind + ''', '
                   + ' ''' + xRegDate + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      Application.ProcessMessages;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('자료가 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    showmessage(sqltext);
    Application.MessageBox('자료 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM485.cmbbxBankNameChange(Sender: TObject);
begin
  if xBankCode = IntToStr(Integer(cmbbxBankName.Items.Objects[cmbbxBankName.ItemIndex])) then Exit;
  xBankCode := IntToStr(Integer(cmbbxBankName.Items.Objects[cmbbxBankName.ItemIndex]));

  GridClear(grdDetail);
end;

procedure TBM485.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM485.FormCreate(Sender: TObject);
var
  i : Integer;
begin
  cmbbxBankName.Clear;
  cmbbxBankName.ItemIndex := -1;
  SQLText := 'select * from deposit_bank order by bank_code ';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      for i := 0 to RecordCount-1 do begin
        cmbbxBankName.Items.AddObject(FieldByName('bank_account').AsString, TObject(FieldByName('bank_code').AsInteger));
        Next;
      end;
    end else begin
    end;
  end;
  cmbbxBankName.ItemIndex := 0;
  lblFileName.Caption := '';
end;

procedure TBM485.FormShow(Sender: TObject);
begin
  xBankCode := IntToStr(Integer(cmbbxBankName.Items.Objects[cmbbxBankName.ItemIndex]));
end;

procedure TBM485.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4..8]) then HAlign := taRightJustify;
end;

end.
