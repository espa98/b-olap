unit GUnit_0;

interface

uses
  SysUtils, AdvGrid, Windows, StdCtrls;

  //-- 그리드에서 해당 컬럼의 값 존재 여부 파악 (Result : Integer)
  function FindCol(Grid: TAdvStringGrid; ACol: integer; Match: string): integer;

implementation

function FindCol(Grid: TAdvStringGrid; ACol: integer; Match: string): integer;
var
  i: integer;
begin
  Result := -1;
  if Match = '' then exit;

  for i := 1 to Grid.RowCount-1 do begin
    if Grid.Cells[ACol, i] = Match then begin
      Result := i;
      Exit;
    end;
  end;
end;

end.
