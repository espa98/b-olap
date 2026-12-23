unit uBM611;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel, CurrEdit;

type
  TBM611 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    cmbbxSelectKind3: TComboBox;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnPreview: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Report611: TfrxReport;
    StringDS611: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    MainPanel: TLMDSimplePanel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxSelectKind2: TComboBox;
    Panel3: TPanel;
    Panel1: TPanel;
    chkbx_sex: TCheckBox;
    cmbbx_sex: TComboBox;
    Panel5: TPanel;
    chkbx_age: TCheckBox;
    cmbbx_age: TComboBox;
    Panel6: TPanel;
    Label3: TLabel;
    chkbx_sale: TCheckBox;
    curedt_sale: TCurrencyEdit;
    Panel7: TPanel;
    Label4: TLabel;
    chkbx_point: TCheckBox;
    curedt_point: TCurrencyEdit;
    Panel8: TPanel;
    chkbx_etc: TCheckBox;
    cmbbx_etc1: TComboBox;
    cmbbx_etc2: TComboBox;
    Label6: TLabel;
    cmbbxSelectKind1: TComboBox;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label7: TLabel;
    SummaryPanel: TLMDSimplePanel;
    Label8: TLabel;
    Label9: TLabel;
    grdSummary: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report611GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure cmbbxSelectKind1KeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxSelectKind3Change(Sender: TObject);
    procedure chkbx_sexClick(Sender: TObject);
    procedure chkbx_ageClick(Sender: TObject);
    procedure chkbx_saleClick(Sender: TObject);
    procedure chkbx_pointClick(Sender: TObject);
    procedure chkbx_etcClick(Sender: TObject);
    procedure cmbbx_etc1Change(Sender: TObject);
    procedure curedt_saleKeyPress(Sender: TObject; var Key: Char);
    procedure curedt_pointKeyPress(Sender: TObject; var Key: Char);
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
    Tmplabel : string;
    Job_String, Hobby_String, Favor_String : array of string;
    StringArray : array of array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM611: TBM611;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3, GUnit_4;

procedure TBM611.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..12] then ExportCellAsString := True;
end;

procedure TBM611.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM611.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM611.btnFindClick(Sender: TObject);
var
  i : integer;
  FromDate, ToDate, FrBirth, ToBirth : string;
begin
  FromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  ToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdMain);
  GridClear(grdSummary);

  Screen.Cursor := crSQLWait;

  try
    SQLText := 'select m.branchcode, b.nickname, '
             + '  count(m.mem_no) as t_count, '
             + '  count(decode(m.div,''2'',m.mem_no)) as div2_count, '
             + '  count(decode(m.div,''1'',m.mem_no)) as div1_count, '
             + '  count(decode(m.div,''0'',m.mem_no)) as div0_count '
             + 'from membermanage m, branch b '
             + 'where m.branchcode = b.branchcode '
             + 'group by m.branchcode, b.nickname '
             + 'order by branchcode ';
    with dm1.OraQuery4, grdSummary do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다', '확인', MB_OK);
        RowCount := 3;
        btnFind.SetFocus;
      end else begin
        RowCount := RecordCount + 2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('nickname').AsString;
          Floats[2,i] := FieldByName('div2_count').AsCurrency;
          Floats[3,i] := FieldByName('div1_count').AsCurrency;
          Floats[4,i] := FieldByName('div0_count').AsCurrency;
          Floats[5,i] := FieldByName('t_count').AsCurrency;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합     계';
        Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;

    if chkbx_sale.Checked = True then begin
      SQLText := 'select m.name, m.mem_no, m.reg_date, m.div, m.tel, m.hp, '
               + '  m.addr, m.office_addr, m.branchcode, b.nickname as branchname '
               + 'from membermanage m, branch b, '
               + '    (select mem_no, sum(lay) sum_lay '
               + '     from accumulation '
               + '     group by mem_no) a '
               + 'where m.branchcode = b.branchcode ';
    end else begin
      SQLText := 'select m.name, m.mem_no, m.reg_date, m.div, m.tel, m.hp, '
               + '  m.addr, m.office_addr, m.branchcode, b.nickname as branchname '
               + 'from membermanage m, branch b '
               + 'where m.branchcode = b.branchcode ';
    end;
    case cmbbxSelectKind1.ItemIndex of
      0 : SQLText := SQLText + '  and m.div in (''0'',''1'') ';
      1 : SQLText := SQLText + '  and m.div = ''1'' ';
      2 : SQLText := SQLText + '  and m.div = ''0'' ';
    end;
    if cmbbxSelectKind2.ItemIndex <> 0 then begin
      SQLText := SQLText + '  and m.branchcode = ''' + IntToStr(Integer(cmbbxSelectKind2.Items.Objects[cmbbxSelectKind2.ItemIndex])) + ''' ';
    end;
    case cmbbxSelectKind3.ItemIndex of
      1 : SQLText := SQLText + '  and m.reg_date between ''' + FromDate + ''' and ''' + ToDate + ''' ';
      3 : SQLText := SQLText + '  and m.u_date between ''' + FromDate + ''' and ''' + ToDate + ''' ';
    end;
    if chkbx_sex.Checked = True then begin
      SQLText := SQLText + '  and m.gender = ''' + IntToStr(cmbbx_sex.ItemIndex) + ''' ';
    end;
    if chkbx_age.Checked = True then begin
      case cmbbx_age.ItemIndex of
        0 : begin
              FrBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)));
              ToBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 19 + 1);
            end;
        1 : begin
              FrBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 20 + 1);
              ToBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 29 + 1);
            end;
        2 : begin
              FrBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 30 + 1);
              ToBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 39 + 1);
            end;
        3 : begin
              FrBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 40 + 1);
              ToBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 49 + 1);
            end;
        4 : begin
              FrBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 50 + 1);
              ToBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 59 + 1);
            end;
        5 : begin
              FrBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 60 + 1);
              ToBirth := IntToStr(StrToInt(Copy(DateToStr(Now),1,4)) - 99 + 1);
            end;
      end;
      SQLText := SQLText + '  and substr(m.birth,1,4) between ''' + ToBirth + ''' and ''' + FrBirth + ''' ';
    end;
    if chkbx_sale.Checked = True then begin
      SQLText := SQLText
               + '  and m.mem_no = a.mem_no '
               + '  and a.sum_lay >= ' + FloatToStr(curedt_sale.Value) + ' ';
    end;
    if chkbx_point.Checked = True then begin
      SQLText := SQLText + '  and m.point >= ' + FloatToStr(curedt_point.Value) + ' ';
    end;
    if chkbx_etc.Checked = True then begin
      case cmbbx_etc1.ItemIndex of
        0 : SQLText := SQLText + ' and m.job = ''' + IntToStr(cmbbx_etc2.ItemIndex+1) + ''' ';
        1 : SQLText := SQLText + ' and substr(m.hobby,' + IntToStr(cmbbx_etc2.ItemIndex+1) + ',1) = ''1'' ';
        2 : SQLText := SQLText + ' and substr(m.favor,' + IntToStr(cmbbx_etc2.ItemIndex+1) + ',1) = ''1'' ';
      end;
    end;
    SQLText := SQLText + 'order by m.name ';
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다',ddcaution,mb_ok);
        RowCount := 2;
        Label2.Caption := Tmplabel;
        btnFind.SetFocus;
      end else begin
        RowCount := RecordCount+1;
        Label2.Caption := Tmplabel + '         검색회원수 = ' + Add_Comma(IntToStr(RowCount-1));
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('name').AsString;
          Cells[2, i] := FieldByName('mem_no').AsString;
          Cells[3, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                       + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                       + Copy(FieldByName('reg_date').AsString,7,2);
          if FieldByName('div').AsString = '2' then begin
            Cells[4, i] := '플래티넘';
          end else if FieldByName('div').AsString = '1' then begin
            Cells[4, i] := '프라임';
          end else begin
            Cells[4, i] := '일반';
          end;
          Cells[5, i] := FieldByName('tel').AsString;
          Cells[6, i] := FieldByName('hp').AsString;
          if Length(FieldByName('addr').AsString) <> 0 then begin
            if Copy(FieldByName('addr').AsString,1,1) = '=' then begin
              Cells[7, i] := Copy(FieldByName('addr').AsString,2,Length(Trim(FieldByName('addr').AsString))-1);
            end else begin
              Cells[7, i] := FieldByName('addr').AsString;
            end;
          end else begin
            if Copy(FieldByName('office_addr').AsString,1,1) = '=' then begin
              Cells[7, i] := Copy(FieldByName('office_addr').AsString,2,Length(Trim(FieldByName('office_addr').AsString))-1);
            end else begin
              Cells[7, i] := FieldByName('office_addr').AsString;
            end;
          end;
          Cells[8, i] := FieldByName('branchname').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
        SetFocus;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM611.chkbx_ageClick(Sender: TObject);
begin
  cmbbx_age.ItemIndex := 0;
  if chkbx_age.Checked = True then begin
    cmbbx_age.Enabled := True;
  end else begin
    cmbbx_age.Enabled := False;
  end;
end;

procedure TBM611.chkbx_etcClick(Sender: TObject);
var
  i : integer;
begin
  cmbbx_etc1.ItemIndex := 0;
  cmbbx_etc2.items.clear;
  for i := 0 to 6 do cmbbx_etc2.items.Add(job_string[i]);
  cmbbx_etc2.ItemIndex := 0;
  if chkbx_etc.Checked = True then begin
    cmbbx_etc1.Enabled := True;
    cmbbx_etc2.Enabled := True;
  end else begin
    cmbbx_etc1.Enabled := False;
    cmbbx_etc2.Enabled := False;
  end;
end;

procedure TBM611.chkbx_pointClick(Sender: TObject);
begin
  if chkbx_point.Checked = True then begin
    curedt_point.Enabled := True;
    curedt_point.SetFocus;
  end else begin
    curedt_point.Value := 0;
    curedt_point.Enabled := False;
  end;
end;

procedure TBM611.chkbx_saleClick(Sender: TObject);
begin
  if chkbx_sale.Checked = True then begin
    curedt_sale.Enabled := True;
    curedt_sale.Setfocus;
  end else begin
    curedt_sale.Value := 0;
    curedt_sale.Enabled := False;
  end;
end;

procedure TBM611.chkbx_sexClick(Sender: TObject);
begin
  cmbbx_sex.ItemIndex := 0;
  if chkbx_sex.Checked = True then begin
    cmbbx_sex.Enabled := True;
  end else begin
    cmbbx_sex.Enabled := False;
  end;
end;

procedure TBM611.cmbbxSelectKind1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM611.cmbbxSelectKind3Change(Sender: TObject);
begin
  case cmbbxSelectKind3.ItemIndex of
    0, 2 : begin
             dtpFromDate.Enabled := False;
             dtpToDate.Enabled := False;
           end;
    1, 3 : begin
             dtpFromDate.Enabled := True;
             dtpToDate.Enabled := True;
           end;
  end;
end;

procedure TBM611.cmbbx_etc1Change(Sender: TObject);
var
  i : integer;
begin
  cmbbx_etc2.items.clear;
  case cmbbx_etc1.ItemIndex of
    0 : for i := 0 to 6 do cmbbx_etc2.items.Add(job_string[i]);
    1 : for i := 0 to 5 do cmbbx_etc2.items.Add(hobby_string[i]);
    2 : for i := 0 to 5 do cmbbx_etc2.items.Add(favor_string[i]);
  end;
  cmbbx_etc2.ItemIndex := 0;
end;

procedure TBM611.curedt_pointKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then Key := #0;
end;

procedure TBM611.curedt_saleKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then Key := #0;
end;

procedure TBM611.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM611.FormCreate(Sender: TObject);
var
  i : integer;
begin
  cmbbxSelectKind1.ItemIndex := 0;
  cmbbxSelectKind3.ItemIndex := 0;

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxSelectKind2.Clear;
    cmbbxSelectKind2.Items.AddObject('전지점', TObject(200));
    for i := 1 to RecordCount do begin
      cmbbxSelectKind2.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
  cmbbxSelectKind2.ItemIndex := 0;

  Tmplabel := Label2.Caption;
  dtpFromDate.Date := StrToDate(FormatDateTime('yyyy-mm',Now()) + '-01');
  dtpToDate.Date := Now();

  SetLength(Job_String, 7);
  Job_String[0] := '자영업';
  Job_String[1] :='회사원';
  Job_String[2] :='주부';
  Job_String[3] :='연구개발직';
  Job_String[4] :='학생';
  Job_String[5] :='예술가';
  Job_String[6] :='기타';
  SetLength(Hobby_String, 6);
  Hobby_String[0] := '스포츠';
  Hobby_String[1] := '독서';
  Hobby_String[2] := '컴퓨터';
  Hobby_String[3] := '여행';
  Hobby_String[4] := '문화감상';
  Hobby_String[5] := '기타';
  SetLength(Favor_String, 6);
  Favor_String[0] := '문화예술';
  Favor_String[1] := '컴퓨터분야';
  Favor_String[2] := '스포츠분야';
  Favor_String[3] := '사회과학';
  Favor_String[4] := '인문과학';
  Favor_String[5] := '기타';

  dtpFromDate.Enabled := False;
  dtpToDate.Enabled := False;
  chkbx_sex.Checked := False;
  cmbbx_sex.ItemIndex := 0;
  cmbbx_sex.Enabled := False;
  chkbx_age.Checked := False;
  cmbbx_age.ItemIndex := 0;
  cmbbx_age.Enabled := False;
  chkbx_sale.Checked := False;
  curedt_sale.Enabled := False;
  chkbx_point.Checked := False;
  curedt_point.Enabled := False;
  chkbx_etc.Checked := False;
  cmbbx_etc1.ItemIndex := 0;
  cmbbx_etc1.Enabled := False;
  cmbbx_etc2.items.clear;
  for i := 0 to 6 do cmbbx_etc2.items.Add(Job_String[i]);
  cmbbx_etc2.ItemIndex := 0;
  cmbbx_etc2.Enabled := False;
end;

procedure TBM611.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM611.FormShow(Sender: TObject);
begin
  cmbbxSelectKind1.SetFocus;
end;

procedure TBM611.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..4]) then HAlign := taCenter;
end;

procedure TBM611.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol > 0) then HAlign := taCenter;
  //--if (ARow > 0) and (ACol in [2..7]) then HAlign := taRightJustify;
end;

procedure TBM611.Report611GetValue(const VarName: string; var Value: Variant);
var
  Kind1String, Kind2String : string;
begin
  Kind1String := cmbbxSelectKind1.Text + ' > ' + cmbbxSelectKind2.Text + ' > ' + cmbbxSelectKind3.Text;
  if (cmbbxSelectKind3.ItemIndex = 1)  or (cmbbxSelectKind3.ItemIndex = 3) then begin
    Kind1String := Kind1String + ' > '
                 + FormatDateTime('yyyy-mm-dd', dtpFromDate.Date) + ' ~ ' + FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
  end;

  Kind2String := '';
  if chkbx_sex.Checked then Kind2String := '성별 : ' + cmbbx_sex.Text;
  if chkbx_age.Checked then begin
    if Kind2String = '' then begin
      Kind2String := '연령 : ' + cmbbx_age.Text;
    end else begin
      Kind2String := Kind2String + ' > ' + '연령 : ' + cmbbx_age.Text;
    end;
  end;
  if chkbx_sale.Checked then begin
    if Kind2String = '' then begin
      Kind2String := '판매금액 : ' + curedt_sale.Text + '이상';
    end else begin
      Kind2String := Kind2String + ' > ' + '판매금액 : ' + curedt_sale.Text + '이상';
    end;
  end;
  if chkbx_point.Checked then begin
    if Kind2String = '' then begin
      Kind2String := '관리금액 : ' + curedt_point.Text + '이상';
    end else begin
      Kind2String := Kind2String + ' > ' + '관리금액 : ' + curedt_point.Text + '이상';
    end;
  end;
  if chkbx_etc.Checked then begin
    if Kind2String = '' then begin
      Kind2String := '기타 : ' + cmbbx_etc1.Text + '-' + cmbbx_etc2.Text;
    end else begin
      Kind2String := Kind2String + ' > ' + '기타 : ' + cmbbx_etc1.Text + '-' + cmbbx_etc2.Text;
    end;
  end;
  if Kind2String = '' then Kind2String := '조건없슴';

  if CompareText(VarName, 'kind1') = 0 then  Value := '구분 : ' + Kind1String;
  if CompareText(VarName, 'kind2') = 0 then  Value := '구분 : ' + Kind2String;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS611.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS611.RecNo];
  if CompareText(VarName, 'mem_no') = 0 then Value := StringArray[2][StringDS611.RecNo];
  if CompareText(VarName, 'reg_date') = 0 then Value := StringArray[3][StringDS611.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[4][StringDS611.RecNo];
  if CompareText(VarName, 'phone') = 0 then Value := StringArray[5][StringDS611.RecNo];
  if CompareText(VarName, 'mobile') = 0 then Value := StringArray[6][StringDS611.RecNo];
  if CompareText(VarName, 'addr') = 0 then Value := StringArray[7][StringDS611.RecNo];
  if CompareText(VarName, 'branch') = 0 then Value := StringArray[8][StringDS611.RecNo];
end;

procedure TBM611.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM611.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
    end;
    StringDS611.RangeEnd := reCount;
    StringDS611.RangeEndCount := iRow;
    Report611.ShowReport;
    //--Report611.PrepareReport();
    //--Report611.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM611.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
    end;
    StringDS611.RangeEnd := reCount;
    StringDS611.RangeEndCount := iRow;
    //--Report611.ShowReport;
    Report611.PrepareReport();
    Report611.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

end.
