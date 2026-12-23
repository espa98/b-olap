unit uBM122;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.ExtActns,
  Vcl.StdActns, System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan;

type
  TBM122 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    MainPanel: TLMDSimplePanel;
    LeftPanel: TLMDSimplePanel;
    RightPanel: TLMDSimplePanel;
    edtCaption: TEdit;
    dtpFromDate: TDateTimePicker;
    Label6: TLabel;
    dtpToDate: TDateTimePicker;
    memContents: TRichEdit;
    Panel1: TPanel;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label52: TLabel;
    FromDate: TDateTimePicker;
    Label3: TLabel;
    ToDate: TDateTimePicker;
    btnFind: TLMDButton;
    Label4: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    btnRegist: TLMDButton;
    btnDelete: TLMDButton;
    cmbbxFinishFlag: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure edtCaptionKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
    xNotiCode, xNotiSerial : string;
  public
    { Public declarations }
  end;

var
  BM122: TBM122;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM122.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM122.btnDeleteClick(Sender: TObject);
begin
  if Trim(grdMain.Cells[1, 1]) = '' then Exit;

  if Application.MessageBox('삭제하시겠습니까?', '확인', MB_YESNO)= IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from notices where noti_code = ''' + grdMain.Cells[10, grdMain.Row] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('공지사항 삭제를 성공했습니다.', '확인', MB_OK);

    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('공지사항 삭제를 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM122.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', FromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', ToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    FromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select n.noti_code, n.noti_caption, n.from_date, n.to_date, n.noti_contents, '
             + '  n.reg_date, n.emp_no, e.name as emp_name '
             + 'from notices n, employeemanage e '
             + 'where n.emp_no = e.emp_no '
             + 'order by noti_code desc ';
    with dm1.OraQuery2, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('내부업무자료가 없습니다.', '확인', MB_OK);
        FromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('noti_caption').AsString;
          Cells[2, i] := Copy(FieldByName('from_date').AsString,1,4) + '-'
                       + Copy(FieldByName('from_date').AsString,5,2) + '-'
                       + Copy(FieldByName('from_date').AsString,7,2);
          Cells[3, i] := Copy(FieldByName('to_date').AsString,1,4) + '-'
                       + Copy(FieldByName('to_date').AsString,5,2) + '-'
                       + Copy(FieldByName('to_date').AsString,7,2);
          Cells[4, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                       + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                       + Copy(FieldByName('reg_date').AsString,7,2);
          Cells[5, i] := FieldByName('emp_name').AsString;

          Cells[10,i] := FieldByName('noti_code').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;
    Screen.Cursor := crDefault;

    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;

end;

procedure TBM122.btnRegistClick(Sender: TObject);
var
  nRow : Integer;
  Allow : Boolean;
begin
  nRow := grdMain.Row;

  if btnRegist.Tag = 0 then begin
    btnRegist.Tag := 1;
    btnDelete.Enabled := False;
    btnClose.Enabled := False;
    LeftPanel.Enabled := False;

    btnRegist.Caption := '수정완료';
    edtCaption.ReadOnly := False;
    memContents.ReadOnly := False;
    edtCaption.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtCaption.Text) = 0 then begin
      Application.MessageBox('제목를 등록 해주세요.', '확인', MB_OK);
      edtCaption.SetFocus;
      Exit;
    end;

    try
      SQLText := 'select * from notices '
               + 'where noti_code = ''' + grdMain.Cells[10, grdMain.Row] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          Application.MessageBox('공지사항 정보가 존재하지 않습니다.', '경고', mb_OK);
        end else if RecordCount = 1 then begin
          dm1.OraSession1.StartTransaction;
          try
            SQLText := 'update notices set '
                     + ' noti_caption = ''' + edtCaption.Text + ''', '
                     + ' from_date = ''' + FormatDateTime('yyyymmdd', dtpFromDate.Date) + ''', '
                     + ' to_date = ''' + FormatDateTime('yyyymmdd', dtpToDate.Date) + ''', '
                     + ' finish_flag = ''' + IntToStr(cmbbxFinishFlag.ItemIndex) + ''', '
                     + ' noti_contents = ''' + StringReplace(memContents.Text,'''','''''',[rfReplaceAll]) + ''' '
                     + 'where noti_code = ''' + grdMain.Cells[10, grdMain.Row] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
            dm1.OraSession1.Commit;
            Application.MessageBox('공지사항 정보가 변경되었습니다.', '확인', MB_OK);
          except
            dm1.OraSession1.Rollback;
            Application.MessageBox('공지사항 정보 변경에 실패하였습니다.', '확인', MB_OK);
          end;
        end;
      end;
    finally
      btnRegist.Tag := 0;
      btnDelete.Enabled := True;
      btnClose.Enabled := True;
      LeftPanel.Enabled := True;

      btnRegist.Caption := '수 정';
      edtCaption.ReadOnly := True;
      memContents.ReadOnly := True;

      grdMain.Row := nRow;
      grdMain.OnRowChanging(Sender, 0, nRow, Allow);
      grdMain.SetFocus;
    end;
  end;
end;

procedure TBM122.edtCaptionKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtCaption.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM122.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM122.FormShow(Sender: TObject);
begin
  FromDate.Date := Now()-7;
  ToDate.Date := Now();
  dtpFromDate.Date := Now()-7;
  dtpToDate.Date := Now();
  edtCaption.SetFocus;
end;

procedure TBM122.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..4]) then HAlign := taRightJustify;
end;

procedure TBM122.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, NewRow]) = 0 then Exit;

  xNotiCode := grdMain.Cells[10, NewRow];

  SQLText := 'select noti_code, noti_caption, from_date, to_date, '
           + ' decode(finish_flag,''0'',''게시중'',''게시종료'') as finish_text, '
           + ' finish_flag, noti_contents '
           + 'from notices '
           + 'where noti_code = ''' + xNotiCode + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;

    xFromDate := Copy(FieldByName('from_date').AsString,1,4) + '-'
               + Copy(FieldByName('from_date').AsString,5,2) + '-'
               + Copy(FieldByName('from_date').AsString,7,2);
    xToDate := Copy(FieldByName('from_date').AsString,1,4) + '-'
             + Copy(FieldByName('from_date').AsString,5,2) + '-'
             + Copy(FieldByName('from_date').AsString,7,2);

    edtCaption.Text := FieldByName('noti_caption').AsString;
    cmbbxFinishFlag.ItemIndex := FieldByName('finish_flag').AsInteger;
    dtpFromDate.Date := StrToDate(xFromDate);
    dtpToDate.Date := StrToDate(xToDate);
    memContents.Text := FieldByName('noti_contents').AsString;
  end;

  grdMain.SetFocus;
end;

end.
