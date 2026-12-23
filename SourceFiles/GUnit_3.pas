unit GUnit_3;

interface

uses
  SysUtils, Gunit, AdvGrid, Dialogs, Windows, Grids, Graphics, Controls,
  StdCtrls, Mask, ExtCtrls, Forms, uMainForm, Jpeg;

  function Acces_Right(S_FormName: String; var i_Tag: Integer): Boolean;
  function DB_Time:string;
  procedure GridClear(Sender: TObject);
  function TrimMASK(const S: string): string;

  Procedure Merge3Set(sender: Tobject;I_col:integer;S_string:String );
  function Enter_Key(Sender: TObject; key: Char): string; //--enter key눌렀을때 다음 칸으로 가는것
  function SpaceClear(Sender:TObject; iCol: integer): Boolean;
  procedure Enter_Clear(Sender: TObject);
  function Form_Close(advstringgrid:Tadvstringgrid):boolean;

var
  S_time : LongInt;

implementation

function Acces_Right(S_Formname: String; var I_Tag:Integer):Boolean;
var
  i : integer;
begin
  Result := True;
  for i := 0 to Length(MainForm.AccessRight)-1 do begin
    if MainForm.AccessRight[i].Name = S_Formname then begin
      I_Tag := StrToInt(MainForm.AccessRight[i].Access_Flag);
      if MainForm.AccessRight[i].Access_Flag ='1' then
        Result := False;
      if (MainForm.AccessRight[i].Access_Flag = '2') then begin
        //case Sender as TMenuItem).Tag of
        //  Application.MessageBox('접근 권한이 없습니다.', '확인', MB_OK);
        //  Break;
        //end;
      end;
      Break;
    end;
  end;
end;

function Form_Close(advstringgrid:Tadvstringgrid):boolean;
begin
  with AdvStringGrid do begin
    if Length(Cells[0,FixedRows])=0 then
      Result := True
    else
      Result := False;
  end;
end;

function Db_Time :string;
var
  S_Stime : String;
  S_millisecend, S_minute, S_secend : string;
  E_time : longInt;
begin
  E_time := GetTickCount;
  S_sTime := IntToStr(E_time - S_time);
  S_millisecend := Copy(S_stime,length(S_stime)-2,3);
  S_secend := IntToStr(StrToInt(Copy(S_stime,1,length(S_stime)-3)) mod 60);
  S_minute := IntToStr(StrToInt(Copy(S_stime,1,length(S_stime)-3)) div 60);
  Result := S_minute + ':' + S_secend + '.' + S_millisecend;
end;

procedure Enter_Clear(Sender:Tobject);
var
  i : integer;
begin
  for i := 0 to TWinControl(Sender).ControlCount - 1 do begin
    if (TWinControl(Sender).Controls[i].ClassType = TEdit) then begin
      TEdit(TWinControl(Sender).Controls[i]).Clear;
    end
  end;
end;

procedure Merge3Set(sender:Tobject;I_col:integer;S_string:String );
begin
  with (Sender as TAdvStringGrid) do begin
    MergeCells(I_Col,0,3,1);
    Cells[I_Col, 1] := '위탁';
    Cells[I_Col+1, 1] := '현매';
    Cells[I_Col+2, 1] := '합계';
    Cells[I_Col, 0] := S_String ;
  end;
end;

function TrimMASK(const S: string): string;
var
  i : Integer;
begin
  Result := '';
  for i := 1 to Length(s) do begin
    if not (Ord(s[i]) = 32) then Result := Result + s[i];
  end;
end;

function Enter_Key(Sender:TObject; Key: Char): string;
begin
  if Key = Chr(13) then begin
    Keybd_Event(VK_Down, 0, 0, 0);
  end;
end;

procedure GridClear(sender:tobject);
var
  tmpBool : Boolean;
  TmpInteger : Integer;
begin
  with (Sender as TAdvStringGrid) do begin
    ClearRect(0, FixedRows, 40, RowCount-1);
    TmpInteger := FixedRows;
    RowCount := FixedRows + Integer(FloatingFooter.Visible) + 1;
    FixedRows := TmpInteger;
    tmpBool := MouseActions.DisjunctRowSelect;
    MouseActions.DisjunctRowSelect := False;
    MouseActions.DisjunctRowSelect := tmpBool;
    Refresh;
  end;
end;

function SpaceClear(sender:tobject;icol:integer):boolean;
var
  i, j : integer;
  a : array of char;
  s : string;
begin
  Result := False;
  with (Sender as TAdvStringGrid) do begin
    for i :=1 to RowCount-1 do begin
      SetLength(a,Length(Cells[icol,i])); //숫자만 들어가게
      s := Copy(Cells[icol,i],1,Length(Cells[icol,i]));
      Move(s[1], a[1],Length(Cells[icol,i]));
      for j := 1 to Length(Cells[icol,i]) do begin
        if not((48 <= Ord(a[j])) and (Ord(a[j]) <= 57)) then begin
          Result := true;
        end;
      end;
      if Cells[icol,i] = '' then begin
        Result := True;
      end;
    end;
  end;
  a := nil;
end;

end.
