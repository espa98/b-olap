unit GUnit_1 ;

interface

uses
  // messages ,Classes, AdvGrid, extctrls;
  Forms, SysUtils, WinSock, Windows, Dialogs, Controls, StdCtrls, Mask, ExtCtrls;

  //--YYYYMMDD+0001 코드값 가져오기
  function Code_Select(tablename,fieldname:string; i:integer; B_branch: boolean):string;
  function Code_Select_Member(tablename,fieldname:string):string;
  //--주거래처
  procedure MainBiz_Select(Pubcode: string; var Maincode, Mainname: string);
  //--출판사 코드 주거래처
  function MainBiz_Name(Pubcode: string): string;
  //--출판사코드
  function Pubcode_Select(S_Pubisbn: string): string;
  //--상품코드로 상품 Select
  procedure ClearEdit(Sender: TObject);
  //--지점명 가져오기
  function Branch_Name(S_BranchCode: string): string;
  //--사원이름 가져오기
  function Emp_Name(S_EmpNo: string): string;
  //--다음달의 가져오기
  function DateNextOfMonth(D: TDateTime): TDateTime;
  //--지난달 가져오기
  function DateLastOfMonth(D: TDateTime): TDateTime;
  //--지난년도 가져오기
  function DateLastOfYear(D: TDateTime): TDateTime;

  //--날짜를 한글로 셋팅하기
  function HFormatDate_YYYYMM(date: TDateTime): string;

  //--데이트 타입을 넘겨 한글로 날짜를 변환하기
  function HFormatDate_MMDDHHNN(date: TDateTime): string;
  procedure Ctl3D_Edit(Sender: TObject);
  function Change_MASK(const S: string): string;

  function TrimMASK(const S: string): string;

implementation

uses Gunit, uMainForm, uDataUnit;

function Branch_Name(S_BranchCode: string): string;
var
  ssql : string;
begin
  ssql := 'Select Name From BRANCH Where BranchCode = '''+ S_BranchCode +'''';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
  end;
  Result := dm1.OraQuery1.FieldByName('Name').AsString;
end;

function Emp_Name(S_EmpNo: string): string;
var
  ssql : string;
begin
  ssql := 'Select Name From EMPLOYEEMANAGE Where Emp_no = '''+ S_EmpNo +'''';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
  end;
  Result := dm1.OraQuery1.FieldByName('Name').AsString;
end;

procedure MainBiz_Select(Pubcode: string; var MainCode, MainName: string);
var
  ssql : string;
begin
  Screen.Cursor := crSQLWait;
  try
    ssql := ' select p.name    출판사명,'
          + '        b.name    주거래처명,'
          + '        b.bizcode 주거래처코드'
          + ' from   pub p, biz b, main_biz mb'
          + ' where (mb.pubcode = p.pubcode) and'
          + '       (mb.branchcode = ''' + MainForm.UserBranchCode + ''') and'
          + '       (b.bizcode = mb.bizcode) and'
          + '       (p.pubcode = '''+ Pubcode +''')';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := ssql;
      Open;
    end;
    MainCode := dm1.OraQuery1.FieldByName('주거래처코드').AsString;
    MainName := dm1.OraQuery1.FieldByName('주거래처명').AsString;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function MainBiz_Name(Pubcode: string): string;
var
  ssql: string;
begin
  Screen.Cursor := crSQLWait;
  try
    ssql :=' select p.name    출판사명,'
         + '        b.name    주거래처명,'
         + '        b.bizcode 주거래처코드'
         + ' from  pub p, biz b, main_biz mb'
         + ' where (mb.pubcode = p.pubcode) and'
         + '       (b.bizcode = mb.bizcode) and'
         + '       (P.Pubcode = '''+ Pubcode +''')';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := ssql;
      Open;
    end;
    Result := dm1.OraQuery1.FieldByName('주거래처명').AsString;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function Pubcode_Select(S_Pubisbn: string): string;
var
  ssql : string;
begin
  Screen.Cursor := crSQLWait;
  try
    ssql := ' select  p.pubcode  출판사코드'
          + ' from  pub p, pub_dup pd'
          + ' where (p.pubcode = pd.pubcode) and'
          + '       (pd.pubisbn = '''+ S_Pubisbn +''')';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := ssql;
      Open;
    end;
    if dm1.OraQuery1.RecordCount = 0 then
      //application.MessageBox('조건에 맞는 출판사가 없습니다.!',ddconfirm,MB_OK)
    else
      Result := dm1.OraQuery1.FieldByName('출판사코드').AsString;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure ClearEdit(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to TWinControl(Sender).ControlCount - 1 do begin
    if (TWinControl(Sender).Controls[i].ClassType = TEdit) or
       (TWinControl(Sender).Controls[i].ClassType = TMaskEdit) then begin
      TEdit(TWinControl(Sender).Controls[i]).Clear;
    end else if (TWinControl(Sender).Controls[i].ClassType = TCheckBox) or
       (TWinControl(Sender).Controls[i].ClassType = TRadioButton) then begin
      TRadioButton(TWinControl(Sender).Controls[i]).Checked := false;
    end else if TWinControl(Sender).Controls[i].ClassType = TMemo then begin
      TMemo(TWinControl(Sender).Controls[i]).Lines.Clear;
    end else begin
      if (TWinControl(Sender).Controls[i].ClassType = TGroupBox )
        {or(TWinControl(Sender).Controls[i].ClassType = TPanel )} then
      ClearEdit(TWinControl(Sender).Controls[i]);
    end;
  end;
end;

function Code_Select(tablename, fieldname: string; i: integer; B_branch: boolean): string;
var
  ssql, num : string;
begin
  if i = 4 then
    num := '0001'
  else if i = 5 then
    num := '00001';

  ssql := ' select  max('+ fieldname +') as mmax'
        + ' from ' + tablename
        + ' where (' + fieldname + ' like ''' + FormatDateTime('YYYYMMDD', now) + '%'')';

  if b_branch then
    ssql := ssql + ' and (branchcode = '''+ (MainForm.UserBranchCode) + ''')'; // 나중에 고치기

  if length(dm1.OraQuery2.fieldbyname('mmax').AsString) > 0 then
    Result := FormatDateTime('YYYYMMDD', Now) + Format('%'+IntToStr(i)+'.'
             + IntToStr(i) + 'd', [(StrToInt(Copy(dm1.OraQuery2.fieldbyname('mmax').AsString, 9, i))
             + 1)])
  else
    Result := FormatDateTime('YYYYMMDD', Now) + num;
end;

function Code_Select_Member(tablename, fieldname: string): string;
var
  ssql : string;
begin
  ssql := ' select  max('+ fieldname +') as mmax'
        + ' from ' + tablename
        + ' where ' + fieldname + ' like ''' + formatdatetime('YYYYMM', now) + '%'' ';
  with dm1.OraQuery2 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
  end;
  if Length(dm1.OraQuery2.fieldbyname('mmax').AsString) > 0 then
    Result := FormatDateTime('YYYYMM', Now) + Format('%5.5d',
              [(StrToInt(Copy(dm1.OraQuery2.fieldbyname('mmax').AsString, 7, 5)) + 1)])
  else
    Result := FormatDateTime('YYYYMM', Now) + '00001';
end;

function DateNextOfMonth(D: TDateTime): TDateTime;
var
  Year, Month, Day : Word;
begin
  DecodeDate(D, Year, Month, Day);
  if Month = 12 then begin
    Inc(Year);
    Month := 1;
  end else
    Inc(Month);

  Result := EncodeDate(Year, Month, Day);
end;

function DateLastOfMonth(D: TDateTime): TDateTime;
var
  Year, Month, Day : Word;
begin
  DecodeDate(D, Year, Month, Day);
  if Month = 1 then begin
    Year := Year - 1;
    Month := 12;
  end else
    Month := Month - 1 ;

  Result := EncodeDate(Year, Month, Day);
end;

function DateLastOfYear(D: TDateTime): TDateTime;
var
  Year, Month, Day : Word;
begin
  DecodeDate(D, Year, Month, Day);
  Year := Year - 1;
  Month := 12;
  Result := EncodeDate(Year, Month, Day);
end;

function HFormatDate_YYYYMM(date: TDateTime): string;
begin
  Result := FormatDateTime('YYYY',Date) + '년 ' +
            FormatDateTime('MM',Date) + '월 ';
end;

procedure Ctl3D_Edit(Sender: TObject);
var
  i : integer;
begin
  for i := 0 to TWinControl(Sender).ControlCount - 1 do begin
    if (TWinControl(Sender).Controls[i].ClassType = TEdit) or
       (TWinControl(Sender).Controls[i].ClassType = TMaskEdit) then begin
      TEdit(TWinControl(Sender).Controls[i]).Ctl3D := False;
    end else begin
      if (TWinControl(Sender).Controls[i].ClassType = TGroupBox ) or
         (TWinControl(Sender).Controls[i].ClassType = tpanel ) then
        Ctl3D_Edit(TWinControl(Sender).Controls[i]);
    end;
  end;
end;

function Change_MASK(const S: string): string;
var
  I : Integer;
begin
  for i :=1 to Length(s) do begin
    if Ord(s[i]) = 32 then
      Result := Result + '_'
    else
      Result := Result + s[i];
  end;
end;

function HFormatDate_MMDDHHNN(date: TDateTime): string;
begin
  Result := FormatDateTime('MM',Date) + '월 ' +
            FormatDateTime('DD',Date) + '일 ' +
            FormatDateTime('HH',Date) + '시 ' +
            FormatDateTime('NN',Date) + '분 ';
end;

function TrimMASK(const S: string): string;
var
  I: Integer;
begin
  for i := 1 to length(s) do begin
    if not(ord(s[i]) = 32) then result := result + s[i];
  end;
end;

end.
