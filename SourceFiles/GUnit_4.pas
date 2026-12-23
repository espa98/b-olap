unit GUnit_4;

interface

uses sysutils, dialogs;

  function check_figure(fig_str: string): boolean; //--Field Check (T:numeric F:string)
  function TrimMASK(const S: string): string; //--MaskEditBox의 공백 없애주기
  function Add_Comma(money:string): string; //--돈의 자릿수에 comma 넣는 함수
  function Remove_Comma(money:string): string; //--돈의 자릿수에 comma 빼는 함수

implementation

function check_figure(fig_str: string): boolean;
var
  str_num, i, j, k: integer;
  one_str: PChar;
  figure: array[0..9] of pchar;
begin
  if (copy(fig_str, 1, 1) = '-') then fig_str := copy(fig_str, 2, length(fig_str));

  //--문자열의 갯수 가져오기(한글은 2자리)
  str_num := strlen(PChar(fig_str));
  for j := 0 to (str_num-1) do begin
    k := 0;
    one_str := PChar(copy(fig_str, j+1, 1));
    for i := 0 to 9 do begin
      figure[i] := pchar(inttostr(i));
      if (strcomp(one_str, figure[i]) = 0) then begin
        break;
      end else begin
        k := k + 1;
        if (k = 10) then begin
          result := false;
          exit;
        end;
      end;
    end;
  end;
  result := true;
end;

function TrimMASK(const S: string): string;
var
  I: Integer;
  str: string;
begin
  str := '';
  for i:=1 to length(s) do begin
    if not(ord(s[i]) = 32) then str := str + s[i];
  end;
  result := str;
end;

function Add_Comma(money:string): string;
var
  count, minus_flag:integer;
  comma_money:string;
begin
  if money = '' then begin
    result := '';
    exit;
  end;
  minus_flag := 0;
  if strtoint(money) < 0 then begin
    minus_flag := 1;
    money := inttostr(abs(strtoint(money)));
  end else begin
    money := inttostr(strtoint(money));
  end;
  count := length(money) mod 3;
  if count=0 then
    comma_money := ''
  else
    comma_money := copy(money, 1, count);

  while count < Length(money) do begin
    if count = length(money) then break;
    if count = 0 then
      comma_money := copy(money, count+1, 3)
    else
      comma_money := comma_money + ',' + copy(money, count+1, 3);
    count := count + 3;
  end;
  if minus_flag = 1 then comma_money := '-' + comma_money;
  result := comma_money;
end;

function Remove_Comma(money:string): string;
var
  no_comma_money:string;
  i:integer;
begin
  if money = '' then begin
    result := '';
    exit;
  end;
  no_comma_money := '';
  for i:=1 to length(money) do begin
    if money[i] <> ',' then no_comma_money := no_comma_money + money[i];
  end;
  result := no_comma_money;
end;

end.
