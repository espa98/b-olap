unit uBM123;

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
  TBM123 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    MainPanel: TLMDSimplePanel;
    LMDSimplePanel2: TLMDSimplePanel;
    LMDSimplePanel1: TLMDSimplePanel;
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
    lblFFinishFlag: TLabel;
    btnRegist: TLMDButton;
    ReplyPanel: TLMDSimplePanel;
    Label24: TLabel;
    ReplyCaption: TLabel;
    Label27: TLabel;
    Label29: TLabel;
    edtNotiReply: TEdit;
    Panel2: TPanel;
    btnNotiReplyRegist: TButton;
    btnNotiReplyCancel: TButton;
    grdReply: TAdvStringGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure edtCaptionKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnRegistClick(Sender: TObject);
    procedure btnNotiReplyCancelClick(Sender: TObject);
    procedure btnNotiReplyRegistClick(Sender: TObject);
    procedure grdReplyGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
    xNotiCode, xNotiSerial : string;
  public
    { Public declarations }
  end;

var
  BM123: TBM123;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM123.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM123.btnFindClick(Sender: TObject);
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

procedure TBM123.btnNotiReplyCancelClick(Sender: TObject);
begin
  ReplyPanel.Visible := False;
end;

procedure TBM123.btnNotiReplyRegistClick(Sender: TObject);
var i : integer;
begin
  if Length(edtNotiReply.Text) = 0 then Exit;

  try
    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into notices_reply (noti_code, noti_serial, noti_reply, emp_no, reg_date) '
               + 'values ('
               + ' ''' + xNotiCode + ''', '
               + ' ''' + xNotiSerial + ''', '
               + ' ''' + edtNotiReply.Text + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('댓글을 등록하였습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.RollBack;
      Application.MessageBox('댓글 등록에 실패하였습니다.', '확인', MB_OK);
    end;
  finally
    ReplyPanel.Visible := False;

    GridClear(grdReply);

    SQLText := 'select n.noti_code, n.noti_serial, e.name as emp_name, n.noti_reply, n.reg_date '
             + 'from notices_reply n, employeemanage e '
             + 'where n.emp_no = e.emp_no '
             + '  and n.noti_code = ''' + xNotiCode + ''' '
             + 'order by n.noti_serial ';
    with dm1.OraQuery8, grdReply do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('emp_name').AsString;
          Cells[2, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                       + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                       + Copy(FieldByName('reg_date').AsString,7,2);
          Cells[3, i] := FieldByName('noti_reply').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;

  end;
end;

procedure TBM123.btnRegistClick(Sender: TObject);
begin
  ReplyPanel.Left := 187;
  ReplyPanel.Top := 212;
  ReplyPanel.Visible := True;
  edtNotiReply.Clear;

  Application.ProcessMessages;

  try
    SQLText := 'select max(noti_serial) as maxcode from notices_reply '
             + 'where noti_code = ''' + xNotiCode + ''' ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
        xNotiSerial := '01';
      end else begin
        xNotiSerial := Format('%2.2d', [StrToInt(FieldByname('maxcode').AsString) + 1]);
      end;
    end;
  finally
    edtNotiReply.SetFocus;
  end;
end;

procedure TBM123.edtCaptionKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtCaption.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM123.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM123.FormShow(Sender: TObject);
begin
  FromDate.Date := Now()-7;
  ToDate.Date := Now();
  dtpFromDate.Date := Now()-7;
  dtpToDate.Date := Now();
  edtCaption.SetFocus;
end;

procedure TBM123.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..4]) then HAlign := taRightJustify;
end;

procedure TBM123.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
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
    lblFFinishFlag.Caption := FieldByName('finish_text').AsString;
    dtpFromDate.Date := StrToDate(xFromDate);
    dtpToDate.Date := StrToDate(xToDate);
    memContents.Text := FieldByName('noti_contents').AsString;
  end;

  GridClear(grdReply);

  SQLText := 'select n.noti_code, n.noti_serial, e.name as emp_name, n.noti_reply, n.reg_date '
           + 'from notices_reply n, employeemanage e '
           + 'where n.emp_no = e.emp_no '
           + '  and n.noti_code = ''' + xNotiCode + ''' '
           + 'order by n.noti_serial ';
  with dm1.OraQuery8, grdReply do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
      Exit;
    end else begin
      BeginUpdate;
      RowCount := RecordCount+1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('emp_name').AsString;
        Cells[2, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                     + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                     + Copy(FieldByName('reg_date').AsString,7,2);
        Cells[3, i] := FieldByName('noti_reply').AsString;
        Next;
      end;
      EndUpdate;
    end;
  end;

  grdMain.SetFocus;
end;

procedure TBM123.grdReplyGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..2]) then HAlign := taCenter;
end;

end.
