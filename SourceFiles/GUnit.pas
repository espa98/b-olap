unit GUnit;

interface

uses
  ShellAPI,  AdvGrid, tmsuFlxFormats, tmsAdvGridExcel,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB;

type
  TCodeFlag = (cd_OLD, cd_INGOODS, cd_INBOOK, cd_EAN8, cd_UPCA, cd_EAN13G,
               cd_EAN13B, cd_ISBN, cd_NAME, cd_MBOOKS, cd_ERROR);

  function BarCodeSearch(PresentCode : string) : string; //--EAN Code 분리
  function MakingISBN(GoodsCode : string) : string; //--EAN Code -> ISBN
  function MakingISSN(GoodsCode : string) : string; //--EAN Code -> ISSN
  function FromIsbn_ToEAN(Isbn : string) : string; //--ISBN -> EAN Code
  function FromIssn_ToEAN(Issn : string) : string; //--ISSN -> EAN Code
  function FromUcc_ToEan(Ucc : string) : string;   //--UCC -> EAN Code
  function Code_Divergence(anycode : string; var CodeFlag: TCodeFlag) : string; //--Code 확인

  function NumberToHangle(N: Extended): String; //--Number -> 한글
  function HFormatDate(date: TDateTime): string; //--TDate Type -> 한글
  function DateEndOfMonth(D: TDateTime): TDateTime; //--last Day of Month Return

  procedure Down_Image_Set(Down: TImage); //--Form Caption bar Setting

  procedure HideControl(Ctrl_Array: array of TControl); //--권한에 따른 Control 숨김 설정

  procedure ExcelExport1(sGrid: TAdvStringGrid; sGridExcelIO: TAdvGridExcelIO); //--Grid -> Excle Save
  procedure ExcelExport2(sGrid: TAdvStringGrid; sGridExcelIO: TAdvGridExcelIO; sSheetName: string); //--Grid -> Excle Save,SheetName
  procedure ExcelExport3(sGrid1, sGrid2: TAdvStringGrid; sGridExcelIO: TAdvGridExcelIO; sSheetName: string); //--Munti Grid -> Excle Save,SheetName

var
  SQLText : string;
  ExistCodeCheck : string;
  xBranch, xUserName, xPassWord, xConnectString, xServer : string;

  const WM_SCANCODE = WM_USER + 1004;
        WM_RIGHT = WM_USER + 1001;
  const ddConfirm = '확인';
        ddError = '오류';
        ddCaution = '경고';
        ddInformation = '안내';

implementation

uses uMainForm, uDataUnit;

function BarCodeSearch(PresentCode : string) : string;
begin
  if (Copy(PresentCode, 1, 1) = 'B') or (Copy(PresentCode, 1, 1) = 'G') or (PresentCode = '') then
    Result := PresentCode
  else begin
    case StrToInt(Copy(PresentCode, 1, 3)) of
      978 : begin
             Result := MakingISBN(PresentCode);
            end;
      979 : begin
             Result := MakingISBN(PresentCode);
            end;
      977 : begin
             Result := MakingISSN(PresentCode);
            end;
      else begin
        Result := PresentCode;
      end;
    end;
  end;
end;

function MakingISSN(GoodsCode : string) : string;
var
  issn : array[1..7] of Integer;
  i, sum : Integer;
begin
  for i := 1 to 7 do issn[i] := StrToInt(Copy(GoodsCode, i+3, 1));
  sum := issn[1]*8 + issn[2]*7 + issn[3]*6 + issn[4]*5 + issn[5]*4 + issn[6]*3 + issn[7]*2;
  case (sum mod 11) of
    0 : Result := Copy(GoodsCode, 4, 7) +'0';
    1 : Result := Copy(GoodsCode, 4, 7) +'X';
    2 : Result := Copy(GoodsCode, 4, 7) +'9';
    3 : Result := Copy(GoodsCode, 4, 7) +'8';
    4 : Result := Copy(GoodsCode, 4, 7) +'7';
    5 : Result := Copy(GoodsCode, 4, 7) +'6';
    6 : Result := Copy(GoodsCode, 4, 7) +'5';
    7 : Result := Copy(GoodsCode, 4, 7) +'4';
    8 : Result := Copy(GoodsCode, 4, 7) +'3';
    9 : Result := Copy(GoodsCode, 4, 7) +'2';
   10 : Result := Copy(GoodsCode, 4, 7) +'1';
  end;
end;

function MakingISBN(GoodsCode : String) : string;
var
  isbn : array[1..9] of Integer;
  i, sum : Integer;
begin
  for i := 1 to 9 do isbn[i] := StrToInt(Copy(GoodsCode, i+3, 1));
  sum := isbn[1]*10 + isbn[2]*9 + isbn[3]*8 + isbn[4]*7 + isbn[5]*6
       + isbn[6]*5 + isbn[7]*4 + isbn[8]*3 + isbn[9]*2;
  case (sum mod 11) of
    0 : Result := Copy(GoodsCode, 4, 9) + '0';
    1 : Result := Copy(GoodsCode, 4, 9) + 'X';
    2 : Result := Copy(GoodsCode, 4, 9) + '9';
    3 : Result := Copy(GoodsCode, 4, 9) + '8';
    4 : Result := Copy(GoodsCode, 4, 9) + '7';
    5 : Result := Copy(GoodsCode, 4, 9) + '6';
    6 : Result := Copy(GoodsCode, 4, 9) + '5';
    7 : Result := Copy(GoodsCode, 4, 9) + '4';
    8 : Result := Copy(GoodsCode, 4, 9) + '3';
    9 : Result := Copy(GoodsCode, 4, 9) + '2';
   10 : Result := Copy(GoodsCode, 4, 9) + '1';
  end;
end;

function Code_Divergence(anycode : string; var CodeFlag: TCodeFlag) : string;
var
  i, n, nValue : integer;
  org_anycode, anycode1, anycode2 : string;
begin
  nValue := 1;
  org_anycode := anycode;

  n := Length(anycode);
  if Length(anycode) > 9 then n := 9;
  for i := 2 to n do begin
    if (Copy(anycode,i,1) < '0') or (Copy(anycode,i,1) > '9') then begin
      CodeFlag := cd_Name;
      Result := anycode;
      Exit;
    end;
  end;

  if (Length(anycode) = 14) then anycode := Copy(anycode,2,12);  //--Slip 14Digit -> Instore 12 digit
  if (Length(anycode) > 13) then anycode := Copy(anycode,1,13);  //--부가코드 함께 Reading 인경우

  //--barcode+stock check
  {
  SQLText := 'select g.goodscode '
           + 'from goods g, (select distinct goodscode from stock '
           + '               where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '                 and (commit_ea+sellout_ea+cashbuy_ea <> 0)) s '
           + 'where g.goodscode = s.goodscode '
           + '  and g.barcode = ''' + anycode + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if dm1.OraQuery9.RecordCount = 1 then begin
      CodeFlag := cd_INBOOK;
      Result := fieldbyname('goodscode').asstring;
      Exit;
    end;
  end;
  }

  //--goodscode
  nValue := 0;
  SQLText := 'select * from goods where goodscode = ''' + anycode + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      CodeFlag := cd_INBOOK;
      Result := fieldbyname('goodscode').asstring;
      nValue := 9;
    end;
  end;
  if nValue = 9 then Exit;

  //--barcode
  nValue := 0;
  SQLText := 'select * from goods where barcode = ''' + anycode + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      CodeFlag := cd_EAN13B;
      Result := anycode;
      nValue := 9;
    end;
  end;
  if nValue = 9 then Exit;

  case Length(anycode) of
     8: begin
          CodeFlag := cd_EAN8;
          Result := anycode;
          //--Result := '''' + anycode + ''',''' + FromIssn_ToEAN(anycode) + '''';
        end;
    10: begin
          CodeFlag := cd_ISBN;
          Result := FromIsbn_ToEAN(anycode);
        end;
    12: begin
          if Copy(anycode,1,1) = '9' then anycode := 'B' + Copy(anycode,2,11);
          if Copy(anycode,1,1) = '8' then anycode := 'G' + Copy(anycode,2,11);
          if Copy(anycode,1,1) = 'B' then begin  //--도서코드
            CodeFlag := cd_INBOOK;
            Result := anycode;
          end else if Copy(anycode,1,1) = 'G' then begin  //--도서외코드
            CodeFlag := cd_INBOOK;
            Result := anycode
          end else begin
            if Copy(anycode,1,3) = '000' then begin  //--(안산대동서적)구도서코드
              anycode1 := copy(anycode,1,11) + '0';
              anycode2 := copy(anycode,1,11) + '1';
              try
                SQLText := 'select * from goodsasdd '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and asddcode = ''' + anycode1 + ''' '
                         + 'union all '
                         + 'select * from goodsasdd '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and asddcode = ''' + anycode2 + ''' ';
                with dm1.OraQuery9 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 0 then begin
                    CodeFlag := cd_UPCA;
                    Result := anycode;
                  end else if RecordCount = 1 then begin
                    CodeFlag := cd_OLD;
                    Result := FieldByName('goodscode').AsString;
                  end;
                end;
              finally
              end;
            end;
          end;
        end;
    13: begin
          if (Copy(anycode, 1, 3) = '978') or (Copy(anycode, 1, 3) = '977') or (Copy(anycode, 1, 3) = '979') then begin
             CodeFlag := cd_EAN13B;
             Result := anycode;
          end else begin  //--기타 EAN13 code
            CodeFlag := cd_EAN13G;
            Result := anycode;
          end;
        end;
    else begin
      CodeFlag := cd_ERROR;
      Result := anycode;
    end;
  end;
end;

function FromIsbn_ToEAN(isbn : String) : string;
var
  ToEan : array[0..11] of integer;
  i, sum : integer;
begin
  for i := 0 to 11 do
    ToEan[i] := StrToInt(Copy('978' + Copy(Isbn, 1, 9), i+1, 1));

  sum := ToEan[0]*1 + ToEan[1]*3 + ToEan[2]*1 + ToEan[3]*3 + ToEan[4]*1
       + ToEan[5]*3 + ToEan[6]*1 + ToEan[7]*3 + ToEan[8]*1 + ToEan[9]*3
       + ToEan[10]*1 + ToEan[11]*3;
  case (sum mod 10) of
    0 : Result := '978' + Copy(isbn, 1, 9) + '0';
    1 : Result := '978' + Copy(isbn, 1, 9) + '9';
    2 : Result := '978' + Copy(isbn, 1, 9) + '8';
    3 : Result := '978' + Copy(isbn, 1, 9) + '7';
    4 : Result := '978' + Copy(isbn, 1, 9) + '6';
    5 : Result := '978' + Copy(isbn, 1, 9) + '5';
    6 : Result := '978' + Copy(isbn, 1, 9) + '4';
    7 : Result := '978' + Copy(isbn, 1, 9) + '3';
    8 : Result := '978' + Copy(isbn, 1, 9) + '2';
    9 : Result := '978' + Copy(isbn, 1, 9) + '1';
  end;
end;

function FromIssn_ToEAN(issn: string) : string;
var
  ToEan : array[0..11] of integer;
  i, sum : integer;
begin
  for i := 0 to 11 do
    ToEan[i] := StrToInt(Copy('977' + Copy(issn, 1, 7) + '00', i+1, 1));

  sum := ToEan[0]*1 + ToEan[1]*3 + ToEan[2]*1 + ToEan[3]*3 + ToEan[4]*1
       + ToEan[5]*3 + ToEan[6]*1 + ToEan[7]*3 + ToEan[8]*1 + ToEan[9]*3
       + ToEan[10]*1 + ToEan[11]*3;
  case (sum mod 10) of
    0 : Result := '977' + Copy(issn, 1, 7) + '00' +'0';
    1 : Result := '977' + Copy(issn, 1, 7) + '00' +'9';
    2 : Result := '977' + Copy(issn, 1, 7) + '00' +'8';
    3 : Result := '977' + Copy(issn, 1, 7) + '00' +'7';
    4 : Result := '977' + Copy(issn, 1, 7) + '00' +'6';
    5 : Result := '977' + Copy(issn, 1, 7) + '00' +'5';
    6 : Result := '977' + Copy(issn, 1, 7) + '00' +'4';
    7 : Result := '977' + Copy(issn, 1, 7) + '00' +'3';
    8 : Result := '977' + Copy(issn, 1, 7) + '00' +'2';
    9 : Result := '977' + Copy(issn, 1, 7) + '00' +'1';
  end;
end;

function FromUcc_ToEan(Ucc : string) : string;
var
  ToEan : array[1..12] of integer;
  i, sum : integer;
begin
  for i := 1 to 12 do ToEan[i] := StrToInt(copy(ucc, i, 1));

  sum := ((ToEan[2] + ToEan[4] + ToEan[6] + ToEan[8] + ToEan[10] + ToEan[12]) * 3)
       + (ToEan[1] + ToEan[3] + ToEan[5] + ToEan[7] + ToEan[9] + ToEan[11]);

  case (sum mod 10) of
    0 : result := ucc + '0';
    1 : result := ucc + '9';
    2 : result := ucc + '8';
    3 : result := ucc + '7';
    4 : result := ucc + '6';
    5 : result := ucc + '5';
    6 : result := ucc + '4';
    7 : result := ucc + '3';
    8 : result := ucc + '2';
    9 : result := ucc + '1';
  end;
end;

function NumberToHangle(N: Extended): String;
const
  Units  : array[0..9] of String = ('', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구');
  Lower  : array[0..3] of String = ('', '십','백','천');
  Higher : array[0..4] of String = ('', '만','억','조','경');
var
  iHighLevel : Integer;
begin
  iHighLevel := 0;

  N := ABS(N);
  if (N >= 0) and (N < 10) then
    Result := Result + Units[Trunc(N)]
  else if (N >= 10) and (N < 100) then
    Result := Result + NumberToHangle(Trunc(N) div 10) + Lower[1] + NumberToHangle(Trunc(N) mod 10)
  else if (N >= 100) and (N < 1000) then
    Result := Result + NumberToHangle(Trunc(N) div 100) + Lower[2] + NumberToHangle(Trunc(N) mod 100)
  else if (N >= 1000) and (N < 10000) then
    Result := Result + NumberToHangle(Trunc(N) div 1000) + Lower[3] + NumberToHangle(Trunc(N) mod 1000)
  else begin
    Inc(iHighLevel);
    Result := Result +
    NumberToHangle(Trunc(N) div 10000) + Higher[iHighLevel] + NumberToHangle(Trunc(N) mod 10000);
    Dec(iHighLevel);
  end;
end;

function HFormatDate(date: TDateTime): string;
begin
  Result := FormatDateTime('YYYY',Date) + '년 ' +
            FormatDateTime('MM',Date) + '월 ' +
            FormatDateTime('DD',Date) + '일';
end;

function DateEndOfMonth(D: TDateTime): TDateTime;
var
  Year, Month, Day: Word;
begin
  DecodeDate(D, Year, Month, Day);
  if Month = 12 then begin
    Inc(Year);
    Month := 1;
  end else begin
    Inc(Month);
  end;
  Result := EncodeDate(Year, Month, 1) - 1;  //--월의 다음월의 시작일에서 1을 뺀다
end;

procedure Down_Image_Set(Down: TImage);
begin
  //Down.Picture.Assign(dr_frm.img_Down.Picture);
end;

procedure HideControl(Ctrl_Array: array of TControl);
var
  i: integer;
begin
  for i := 0 to High(Ctrl_Array) do begin
    Ctrl_Array[i].Hide;
  end;
end;

procedure ExcelExport1(sGrid: TAdvStringGrid; sGridExcelIO: TAdvGridExcelIO);
var
  tmpGrid : TAdvStringGrid;
  tmpGridExcelIO : TAdvGridExcelIO;

  i, iFindResult: integer;
  TempExcleList : TSearchRec;
  FindFileName, FindFileCnt, FindFileExt : string;
  SaveFileName, UserDir : string;
begin
  UserDir := 'C:\영업관리\엑셀파일';  //--ExtractFilePath(ParamStr(0)) + 'Excel Files';
  if not DirectoryExists(UserDir) then ForceDirectories(UserDir);

  FindFileName := '\통합 문서';
  FindFileCnt := '1';
  FindFileExt := '.XLS';
  for i := 1 to High(i) do begin
    FindFileCnt := IntToStr(i);
    SaveFileName := FindFileName + FindFileCnt + FindFileExt;
    iFindResult := 1;
    if FindFirst(UserDir+SaveFileName, faAnyFile, TempExcleList) = 0 then begin
      repeat
        if not (TempExcleList.Name = '.') and not (TempExcleList.Name = '..') then begin
          iFindResult := 0;
        end;
      until FindNext(TempExcleList) <> 0;
    end;
    FindClose(TempExcleList);
    if iFindResult = 1 then Break;
  end;

  {
  with SaveDialog1.Create(Self) do begin
    DefaultExt := 'XLS';
    Filter := 'Excel Files(*.XLS)|*.XLS';
    InitialDir := UserDir;
    FileName := SaveFileName;
    if Execute then begin
      SaveFileName := FileName;
    end else begin
      SaveFileName := 'EXIT';
    end;
    Free;
  end;
  if SaveFileName = 'EXIT' then Exit;
  }

  tmpGrid := TAdvStringGrid.Create(nil);
  tmpGridExcelIO := TAdvGridExcelIO.Create(nil);
  try
    tmpGrid := sGrid;
    tmpGridExcelIO := sGridExcelIO;
    try
      tmpGridExcelIO.Options.ExportShowInExcel := True;
      tmpGridExcelIO.XLSExport(UserDir+SaveFileName);
      Application.ProcessMessages;
      //--ShellExecute(Application.Handle, 'Open', PChar(UserDir+SaveFileName), nil, nil, SW_SHOW);
    except
      ShowMessage('문제가 발생하여 자료를 저장할 수 없습니다!');
    end;
  finally
    tmpGrid := nil;
    tmpGridExcelIO := nil;

    tmpGrid.Free;
    tmpGridExcelIO.Free;

    {$I-}
      //--DeleteFile(PChar(UserDir+SaveFileName));
    {$I+}
  end;

end;

procedure ExcelExport2(sGrid: TAdvStringGrid; sGridExcelIO: TAdvGridExcelIO; sSheetName: string);
var
  tmpGrid : TAdvStringGrid;
  tmpGridExcelIO : TAdvGridExcelIO;

  i, iFindResult: integer;
  TempExcleList : TSearchRec;
  FindFileName, FindFileCnt, FindFileExt : string;
  SaveFileName, UserDir : string;
begin
  UserDir := 'C:\영업관리\엑셀파일';  //--ExtractFilePath(ParamStr(0)) + 'Excel Files';
  if not DirectoryExists(UserDir) then ForceDirectories(UserDir);

  FindFileName := '\통합 문서';
  FindFileCnt := '1';
  FindFileExt := '.XLS';
  for i := 1 to High(i) do begin
    FindFileCnt := IntToStr(i);
    SaveFileName := FindFileName + FindFileCnt + FindFileExt;
    iFindResult := 1;
    if FindFirst(UserDir+SaveFileName, faAnyFile, TempExcleList) = 0 then begin
      repeat
        if not (TempExcleList.Name = '.') and not (TempExcleList.Name = '..') then begin
          iFindResult := 0;
        end;
      until FindNext(TempExcleList) <> 0;
    end;
    FindClose(TempExcleList);
    if iFindResult = 1 then Break;
  end;

  tmpGrid := TAdvStringGrid.Create(nil);
  tmpGridExcelIO := TAdvGridExcelIO.Create(nil);
  try
    tmpGrid := sGrid;
    tmpGridExcelIO := sGridExcelIO;
    try
      tmpGridExcelIO.Options.ExportOverwrite := omWarn;
      tmpGridExcelIO.Options.ExportOverwriteMessage := '파일 %s 이(가) 이미 존재합니다. 겹쳐쓰시겠습니까?';
      tmpGridExcelIO.Options.ExportShowGridLines := True;
      tmpGridExcelIO.Options.ExportShowInExcel := True;
      tmpGridExcelIO.XLSExport(UserDir+SaveFileName, sSheetName);
      Application.ProcessMessages;
    except
      ShowMessage('문제가 발생하여 자료를 저장할 수 없습니다!');
    end;
  finally
    tmpGrid := nil;
    tmpGridExcelIO := nil;

    tmpGrid.Free;
    tmpGridExcelIO.Free;
  end;
end;

procedure ExcelExport3(sGrid1, sGrid2: TAdvStringGrid; sGridExcelIO: TAdvGridExcelIO; sSheetName: string);
var
  tmpGrid : TAdvStringGrid;
  tmpGridExcelIO : TAdvGridExcelIO;

  i, iFindResult: integer;
  TempExcleList : TSearchRec;
  FindFileName, FindFileCnt, FindFileExt : string;
  SaveFileName, UserDir : string;
begin
  UserDir := 'C:\영업관리\엑셀파일';  //--ExtractFilePath(ParamStr(0)) + 'Excel Files';
  if not DirectoryExists(UserDir) then ForceDirectories(UserDir);

  FindFileName := '\통합 문서';
  FindFileCnt := '1';
  FindFileExt := '.XLS';
  for i := 1 to High(i) do begin
    FindFileCnt := IntToStr(i);
    SaveFileName := FindFileName + FindFileCnt + FindFileExt;
    iFindResult := 1;
    if FindFirst(UserDir+SaveFileName, faAnyFile, TempExcleList) = 0 then begin
      repeat
        if not (TempExcleList.Name = '.') and not (TempExcleList.Name = '..') then begin
          iFindResult := 0;
        end;
      until FindNext(TempExcleList) <> 0;
    end;
    FindClose(TempExcleList);
    if iFindResult = 1 then Break;
  end;

  tmpGrid := TAdvStringGrid.Create(nil);
  tmpGridExcelIO := TAdvGridExcelIO.Create(nil);
  try
    tmpGridExcelIO := sGridExcelIO;
    tmpGridExcelIO.Options.ExportShowInExcel := False;
    try
      tmpGrid := sGrid1;
      tmpGridExcelIO.AdvStringGrid := tmpGrid;
      tmpGridExcelIO.Options.ExportShowGridLines := True;
      tmpGridExcelIO.Options.ExportOverwrite := omWarn;
      tmpGridExcelIO.XLSExport(UserDir+SaveFileName, sSheetName);
    except
      ShowMessage('문제가 발생하여 자료를 저장할 수 없습니다!');
    end;

    tmpGridExcelIO.Options.ExportShowInExcel := True;
    try
      tmpGrid := sGrid2;
      tmpGridExcelIO.AdvStringGrid := tmpGrid;
      tmpGridExcelIO.Options.ExportShowGridLines := True;
      tmpGridExcelIO.Options.ExportOverwrite := omNever;
      tmpGridExcelIO.XLSExport(UserDir+SaveFileName, sSheetName, -1, 1, InsertInSheet_InsertRows);
      Application.ProcessMessages;
    except
      ShowMessage('문제가 발생하여 자료를 저장할 수 없습니다!');
    end;
  finally
    tmpGrid := nil;
    tmpGridExcelIO := nil;

    tmpGrid.Free;
    tmpGridExcelIO.Free;
  end;
end;

end.
