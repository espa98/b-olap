unit uBM410;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM410 = class(TForm)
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
    grdFind: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    dtpToDate: TDateTimePicker;
    btnFind: TLMDButton;
    btnNoteNew: TLMDButton;
    btnNoteModify: TLMDButton;
    btnNoteDelete: TLMDButton;
    btnNoteEstiChange: TLMDButton;
    btnNoteDeliChange: TLMDButton;
    Label1: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Report410_1: TfrxReport;
    StringDS410_1: TfrxUserDataSet;
    btnPrint1: TLMDButton;
    btnPreview1: TLMDButton;
    btnPrint2: TLMDButton;
    btnPreview2: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report410_2: TfrxReport;
    StringDS410_2: TfrxUserDataSet;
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
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure Report410_1GetValue(const VarName: string; var Value: Variant);
    procedure btnPrint1Click(Sender: TObject);
    procedure btnPreview1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreview2Click(Sender: TObject);
    procedure btnPrint2Click(Sender: TObject);
    procedure Report410_2GetValue(const VarName: string; var Value: Variant);
    procedure btnNoteNewClick(Sender: TObject);
    procedure btnNoteModifyClick(Sender: TObject);
    procedure btnNoteDeleteClick(Sender: TObject);
    procedure btnNoteEstiChangeClick(Sender: TObject);
    procedure btnNoteDeliChangeClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    aPage : integer;
    xEstimateDate : string;
    xKind1, xKind2, xKind3, xKind4 : string;
    xKind11, xKind12, xKind13, xKind14, xKind15, xKind16 : string;
    xHead1, xHead2, xHead3, xMessage1 : string;
    PageQuty1, PageMoney1, SumQuty1, SumMoney1, sMoney1 : Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure GridPrint1(xKind : integer);
    procedure GridPrint2(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM410: TBM410;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM411, uBM412, uBM413, uBM410_1;

procedure TBM410.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 6..8] then Format.Format := '#,##0';
end;

procedure TBM410.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5] then ExportCellAsString := True;
  if GridCol in [4, 6..8] then ExportCellAsString := False;
end;

procedure TBM410.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM410.btnExcelClick(Sender: TObject);
begin
if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM410.btnFindClick(Sender: TObject);
var
  i : integer;
  isData, Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdFind);
  GridClear(grdMain);
  SQLText := 'select decode(e.state_flag,''0'',''견적'',''1'',''납품전이'') as hstate, '
           + '  To_Date(e.first_date,''yyyy-mm-dd'') as first_date, e.bizcode, b.name, '
           + '  e.biz_offerrate, e.totalmoney, To_Date(e.print_date,''yyyy-mm-dd'') as print_date, '
           + '  e.memo, e.esti_no '
           + 'from estimate e, biz b '
           + 'where e.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  if Length(edtFindBizName.Text) <> 0 then begin
    SQLText := SQLText + ' and b.name like ''%' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText
           + '  and first_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and b.bizcode = e.bizcode '
           + 'order by b.name, e.esti_no ';
  with dm1.OraQuery3, grdFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      isData := False;
      Exit;
    end;
    isData := True;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('name').AsString;
      Dates[2, i] := FieldByName('first_date').AsDateTime;
      Floats[3,i] := FieldByName('biz_offerrate').AsFloat;
      Floats[4,i] := FieldByName('totalmoney').AsFloat;
      Cells[5, i] := FieldByName('hstate').AsString;
      Cells[6, i] := FieldByName('esti_no').AsString;
      Cells[7, i] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
      if not FieldByName('print_date').IsNull then
        Dates[8,i] := FieldByName('print_date').AsDateTime;
      Cells[9, i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합     계';
    Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
    OnRowChanging(Sender, 0, 1, Allow);
    SetFocus;
  end;
end;

procedure TBM410.btnPreview1Click(Sender: TObject);
begin
  BM410_1 := TBM410_1.Create(Self);
  try
    if grdFind.Cells[8, grdFind.Row] = '' then begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[2, grdFind.Row];
    end else begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[8, grdFind.Row];
    end;
    BM410_1.ShowModal;
  finally
    if BM410_1.ModalResult = mrOk then begin
      xEstimateDate := FormatDateTime('yyyymmdd', BM410_1.dtpPrintDate.Date);
    end;
    BM410_1.Free;
  end;

  GridPrint1(1);
end;

procedure TBM410.btnPreview2Click(Sender: TObject);
begin
  GridPrint2(1);
end;

procedure TBM410.btnPrint1Click(Sender: TObject);
begin
  BM410_1 := TBM410_1.Create(Self);
  try
    if grdFind.Cells[8, grdFind.Row] = '' then begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[2, grdFind.Row];
    end else begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[8, grdFind.Row];
    end;
    BM410_1.ShowModal;
  finally
    if BM410_1.ModalResult = mrOk then begin
      xEstimateDate := FormatDateTime('yyyymmdd', BM410_1.dtpPrintDate.Date);
    end;
    BM410_1.Free;
  end;

  GridPrint1(2);
end;

procedure TBM410.btnPrint2Click(Sender: TObject);
begin
  GridPrint2(2);
end;

procedure TBM410.btnNoteDeleteClick(Sender: TObject);
var
  tmpRow : integer;
begin
  with grdFind do begin
    if Cells[5, Row] = '납품전이' then begin
      Application.MessageBox('이미 납품서로 전이된 견적서는 삭제가 불가능합니다.', '확인', MB_OK);
      SetFocus;
      Exit;
    end;
    if Application.MessageBox(
       PChar('매출처명 : ' + Cells[1, Row] + #13 + #13 +
             '작성일자 : ' + Cells[2, Row] + #13 + #13 +
             '견적금액 : ' + Cells[4, Row] + #13 + #13 +
             '참고사항 : ' + Cells[7, Row] + #13 + #13 +
             '견적서를 삭제하시겠습니까?'), '확인', MB_YESNO) = IDNO then begin
      SetFocus;
      Exit;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdFind do begin
      tmpRow := Row;
      RowSelect[tmpRow] := False;

      SQLText := 'delete from estimatede '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and esti_no = ''' + Cells[6, Row] + '''';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'delete from estimate '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and esti_no = ''' + Cells[6, Row] + '''';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('견적서 삭제에 성공했습니다.', '확인', MB_OK);
    btnFind.OnClick(Self);
    grdFind.RowSelect[1] := True;
    grdFind.Row := 1;
    SetFocus;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('견적서 삭제에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM410.btnNoteDeliChangeClick(Sender: TObject);
var
  tmpRow : integer;
  xDeliveryNo : string;
begin
  tmpRow := grdFind.Row;
  grdFind.RowSelect[tmpRow] := False;
  with grdFind do begin
    if Cells[5, Row] = '납품전이' then begin
      Application.MessageBox('이미 납품서로 전이된 견적서 입니다.', '확인', MB_OK);
    end else begin
      if Application.MessageBox(
        PChar('작성일자 : ' + Cells[2, Row] + #13 + #13 +
              '견적금액 : ' + Cells[4, Row] + #13 + #13 +
              '참고사항 : ' + Cells[7, Row] + #13 + #13 +
              '견적서를 납품서로 전이하시겠습니까?'), '확인', MB_YESNO) = IDYES then begin
        dm1.OraSession1.StartTransaction;
        try
          SQLText := 'update estimate set '
                   + '  state_flag = ''1'', '
                   + '  emp_no = ''' + MainForm.UserCode + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and esti_no = ''' + grdFind.Cells[6, grdFind.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'select nvl(max(deli_no),to_number(to_char(sysdate,''yyyymmdd'')||''0000''))+1 as maxno '
                   + 'from delivery '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and reg_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            xDeliveryNo := FieldByName('maxno').AsString;
          end;

          with grdMain do begin
            SQLText := 'insert into delivery (branchcode, deli_no, esti_no, bizcode, out_totalmoney, '
                     + '  in_totalmoney, biz_offerrate, state_flag, reg_date, complete_date, '
                     + '  bill_date, print_date, emp_no, memo) '
                     + 'select branchcode, ''' + xDeliveryNo + ''', esti_no, bizcode, totalmoney, '
                     + '   0, biz_offerrate, ''1'', to_char(sysdate,''yyyymmdd''), '
                     + '   '''', '''', '''', ''' + MainForm.UserCode +  ''', memo '
                     + 'from estimate '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and esti_no = ''' + grdFind.Cells[6, grdFind.Row] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                    + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                    + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, org_index, vat_flag) '
                    + 'select ed.branchcode, ''' + xDeliveryNo + ''', ed.esti_index, ed.goodscode, ed.goodsname, '
                    + '  ed.pubcode, ed.pubname, ed.writer, ed.ea, 0, ed.offercost, ed.price, ed.offerrate, 0, '
                    + '  ed.force_flag, ''' + MainForm.UserCode + ''', to_char(sysdate,''yyyymmdd''), '
                    + '  ''0'', ed.esti_index as org_index, nvl(decode(g.book_or_not,''1'',''F'',''D''),''F'') as vat_flag '
                    + 'from estimatede ed, goods g '
                    + 'where ed.branchcode = ''' + MainForm.UserBranchCode + ''' '
                    + '  and ed.esti_no = ''' + grdFind.Cells[6, grdFind.Row] + ''' '
                    + '  and ed.goodscode = g.goodscode(+) '
                    + 'order by ed.esti_index ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
          dm1.OraSession1.Commit;
          Application.MessageBox('납품서로 전이에 성공했습니다.', '확인', MB_OK);
        except
          dm1.OraSession1.Rollback;
          Application.MessageBox('납품서로 전이에 실패했습니다.', '확인',MB_OK);
        end;

      end;
    end;
  end;
  grdFind.Row := tmpRow;
  grdFind.RowSelect[tmpRow] := True;
  grdFind.SetFocus;
end;

procedure TBM410.btnNoteEstiChangeClick(Sender: TObject);
var
  tmpRow : integer;
begin
  tmpRow := grdFind.Row;
  grdFind.RowSelect[tmpRow] := False;
  BM413 := TBM413.Create(Self);
  try
    BM413.dtpFromDate1.Date := Self.dtpFromDate.Date;
    BM413.dtpToDate1.Date := Self.dtpToDate.Date;
    BM413.edtFindBizCode.Text := grdFind.Cells[9, tmpRow];
    BM413.edtFindBizName.Text := grdFind.Cells[1, tmpRow];
    BM413.ShowModal;
  finally
    BM413.Free;
    btnFind.OnClick(Self);
    grdFind.Row := tmpRow;
    grdFind.RowSelect[tmpRow] := True;
  end;
end;

procedure TBM410.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM410.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdFind.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdMain);
  SQLText := 'select esti_index, goodscode, goodsname, writer, ea, price, offercost, '
           + '  offerrate, pubcode, pubname, force_flag, (offercost*ea) smoney '
           + 'from estimatede '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and esti_no = ''' + grdFind.Cells[6, iRow] + ''' '
           + 'order by esti_index ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    BeginUpdate;
    RowCount := RecordCount+2;
    for i := 1 to RowCount-2 do begin
      Cells[0, i] := FieldByName('esti_index').AsString;
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('ea').AsInteger;
      Floats[8,i] := FieldByName('smoney').asCurrency;
      Cells[10,i] := FieldByName('force_flag').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합          계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM410.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
end;

procedure TBM410.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM410.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TBM410.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  grdMain.HideColumns(9, 30);
  grdFind.HideColumns(8, 20);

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

procedure TBM410.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    //VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM410.FormShow(Sender: TObject);
begin
  edtFindBizName.Clear;
  dtpFromDate.SetFocus;
end;

procedure TBM410.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 5, 6]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 4]) then hAlign := taRightJustify;
end;

procedure TBM410.grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdFind.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdFind.SetFocus;
end;

procedure TBM410.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol = 8) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM410.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then hAlign := taRightJustify;
end;

procedure TBM410.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  with grdMain do begin
    BeginUpdate;
    if Col = 6 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[7, Row] := Floats[5, Row] * Floats[6, Row] * 0.01;
        Floats[16,Row] := Floats[7, Row];
        Floats[9, Row] := Floats[7, Row] * Floats[8, Row];
      end;
    end else if Col = 8 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[9, Row] := Floats[7, Row] * Floats[8, Row];
      end;
    end;
    EndUpdate;
  end;
end;

procedure TBM410.GridPrint1(xKind: integer);
var
  i, nBlank, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  xKind1 := '견적일자 : ' + Copy(xEstimateDate,1,4) + ' 년 ' + Copy(xEstimateDate,5,2) + ' 월 ' + Copy(xEstimateDate,7,2) + ' 일';
  xKind2 := '납품일자 : ' + '         년      월     일';
  xKind3 := '  ' + grdFind.Cells[1, grdFind.Row] + ' 貴中 ';
  xKind4 := '합계금액 : '
          + NumberToHangle(grdFind.Floats[4, grdFind.Row]) + ' 원     '
          + '(￦ ' + FormatFloat('#,##0',grdFind.Floats[4, grdFind.Row]) + ' 원)';

  xKind11 := cmbbxBranch.Text;
  SQLText := 'select * from branch where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xKind12 := FieldByName('ceo').AsString;
      xKind13 := Copy(FieldByName('biz_no').AsString,1,3) + '-'
               + Copy(FieldByName('biz_no').AsString,4,2) + '-'
               + Copy(FieldByName('biz_no').AsString,6,5);
      xKind14 := FieldByName('addr').AsString;
      xKind15 := FieldByName('tel').AsString;
      xKind16 := FieldByName('fax').AsString;
    end else begin
      xKind12 := '';
      xKind13 := '';
      xKind14 := '';
      xKind15 := '';
      xKind16 := '';
    end;
  end;

  xHead1 := '도    서    명';
  xHead2 := '출 판 사';
  xHead3 := '저 자 명';
  {
  case Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]) of
    201, 202, 204, 206, 208 : begin
                                xHead1 := '도    서    명';
                                xHead2 := '출 판 사';
                                xHead3 := '저 자 명';
                              end;
    203, 205, 207, 209, 210 : begin
                                xHead1 := '상    품    명';
                                xHead2 := '제 작 사';
                                xHead3 := '규  격';
                              end;
  end;
  }

  xMessage1 := '좋은 책과 문화인을 섬기는 (주)종로서적  대단히 감사합니다.';

  aPage := 0;
  PageQuty1 := 0;
  PageMoney1 := 0;
  SumQuty1 := 0;
  SumMoney1 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 27) + 1;
    //--SetLength(StringArray, 8, iRow);
    SetLength(StringArray, 8, iSumRow*27);
    SetLength(SummaryArray, 4, iSumRow);
    aSummary := 0;
    nBlank := 0;
    for i := 1 to iRow do begin
      Inc(nBlank);
      xSummaryCheck := 'N';
      aIndex := i - 1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[7, i];
      StringArray[5, aIndex] := Cells[4, i];
      StringArray[6, aIndex] := Cells[5, i];
      StringArray[7, aIndex] := Cells[8, i];

      PageQuty1 := PageQuty1 + Floats[7, i];
      PageMoney1 := PageMoney1 + Floats[8, i];
      SumQuty1 := SumQuty1 + Floats[7, i];
      SumMoney1 := SumMoney1 + Floats[8, i];
      if (i mod 27) = 0 then begin
        SummaryArray[0, aSummary] := PageQuty1;
        SummaryArray[1, aSummary] := PageMoney1;
        SummaryArray[2, aSummary] := SumQuty1;
        SummaryArray[3, aSummary] := SumMoney1;
        PageQuty1 := 0;
        PageMoney1 := 0;
        nBlank := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    for i := 1 to 27-nBlank do begin
      Inc(aIndex);
      StringArray[0, aIndex] := '';
      StringArray[1, aIndex] := '';
      StringArray[2, aIndex] := '';
      StringArray[3, aIndex] := '';
      StringArray[4, aIndex] := '';
      StringArray[5, aIndex] := '';
      StringArray[6, aIndex] := '';
      StringArray[7, aIndex] := '';
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := PageQuty1;
      SummaryArray[1, aSummary] := PageMoney1;
      SummaryArray[2, aSummary] := SumQuty1;
      SummaryArray[3, aSummary] := SumMoney1;
    end;

    StringDS410_1.RangeEnd := reCount;
    StringDS410_1.RangeEndCount := iSumRow*27;  //--iRow;
    if xKind = 1 then begin
      Report410_1.ShowReport;
    end else if xKind = 2 then begin
      Report410_1.PrepareReport();
      Report410_1.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM410.GridPrint2(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdFind.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sMoney1 := 0;

  with grdFind do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 25) + 1;
    SetLength(StringArray, 8, iRow);
    SetLength(SummaryArray, 1, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i - 1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];

      sMoney1 := sMoney1 + Floats[4, i];
      if (i mod 25) = 0 then begin
        SummaryArray[0, aSummary] := sMoney1;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sMoney1;
    end;

    StringDS410_2.RangeEnd := reCount;
    StringDS410_2.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report410_2.ShowReport;
    end else if xKind = 2 then begin
      Report410_2.PrepareReport();
      Report410_2.Print;
    end;
    StringArray := Nil;
  end;
  grdFind.SetFocus;
end;

procedure TBM410.btnNoteModifyClick(Sender: TObject);
var
  iRow : integer;
begin
  if grdFind.Cells[5, grdFind.Row] = '납품전이' then begin
    Application.MessageBox('이미 납품서로 전이된 견적서는 수정이 불가능합니다.', '확인', MB_OK);
    Exit;
  end;

  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) <> MainForm.UserBranchCode then begin
    Application.MessageBox('지점이 다른 경우 수정할 수 없습니다.', '확인', MB_OK);
    Exit;
  end;

  iRow := grdFind.Row;
  grdFind.RowSelect[iRow] := False;
  BM412 := TBM412.Create(Self);
  try
    BM412.edtFindBizCode.Text := grdFind.Cells[9, iRow];
    BM412.edtFindBizName.Text := grdFind.Cells[1, iRow];
    BM412.dtpRegDate.Date := StrToDateTime(grdFind.Cells[2, iRow]);
    BM412.edtFindRate.Text := grdFind.Cells[3, iRow];
    BM412.edtFindEstiNo.Text := grdFind.Cells[6, iRow];
    BM412.ShowModal;
  finally
    BM412.Free;
    DetailDataFetch(iRow);
    grdFind.Row := iRow;
    grdFind.RowSelect[iRow] := True;
    grdFind.SetFocus;
  end;
end;

procedure TBM410.btnNoteNewClick(Sender: TObject);
begin
  BM411 := TBM411.Create(self);
  try
    BM411.FormStyle := fsNormal;
    BM411.Visible := False;
    BM411.showmodal;
  finally
    BM411.free;
  end;
  btnFind.OnClick(Self);
end;

procedure TBM410.Report410_1GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := xKind1;
  if CompareText(VarName, 'kind2') = 0 then Value := xKind2;
  if CompareText(VarName, 'kind3') = 0 then Value := xKind3;
  if CompareText(VarName, 'kind4') = 0 then Value := xKind4;

  if CompareText(VarName, 'kind11') = 0 then Value := xKind11;
  if CompareText(VarName, 'kind12') = 0 then Value := xKind12;
  if CompareText(VarName, 'kind13') = 0 then Value := xKind13;
  if CompareText(VarName, 'kind14') = 0 then Value := xKind14;
  if CompareText(VarName, 'kind15') = 0 then Value := xKind15;
  if CompareText(VarName, 'kind16') = 0 then Value := xKind16;

  if CompareText(VarName, 'head1') = 0 then Value := xHead1;
  if CompareText(VarName, 'head2') = 0 then Value := xHead2;
  if CompareText(VarName, 'head3') = 0 then Value := xHead3;

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS410_1.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS410_1.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS410_1.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS410_1.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[4][StringDS410_1.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS410_1.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS410_1.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[7][StringDS410_1.RecNo];

  if CompareText(VarName, 'pagequty') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'pagemoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sumquty') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'summoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;

  if CompareText(VarName, 'message1') = 0 then Value := xMessage1;
end;

procedure TBM410.Report410_2GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS410_2.RecNo];
  if CompareText(VarName, 'bname') = 0 then Value := StringArray[1][StringDS410_2.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[2][StringDS410_2.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[3][StringDS410_2.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[4][StringDS410_2.RecNo];
  if CompareText(VarName, 'state') = 0 then Value := StringArray[5][StringDS410_2.RecNo];
  if CompareText(VarName, 'estino') = 0 then Value := StringArray[6][StringDS410_2.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[7][StringDS410_2.RecNo];

  if CompareText(VarName, 'smoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM410.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
