program Main;

{$mode Delphi}

uses
  SysUtils;

type
  DArray = Array of Integer;
var
  F: Text;
  Line: String;
  Filename: String;
  Highest: Integer;
  Current: Integer;
  Top: Array [0..2] of Array [0..1] of Integer;
  Bot: Array [0..2] of Array [0..1] of Integer;
  A: DArray;
  i: Integer;
  PuzzleSize: Integer;
begin
  if ParamCount = 1 then
  begin
    Filename := ParamStr(1);
    AssignFile(F, Filename);
    Reset(F);
    PuzzleSize := 0;
    while not eof(F) do
    begin
      
      ReadLn(F, Line);
      Current := StrToInt(Line);
      if Current > Highest then
      begin
        Highest := Current;
        SetLength(A, Highest+1);
      end;
      A[Current] := A[Current] + 1;
      PuzzleSize := PuzzleSize + 1;
    end;
    Bot[0,1] := PuzzleSize;
    Bot[1,1] := PuzzleSize;
    Bot[2,1] := PuzzleSize;
    for i := 0 to Highest do
    begin
      if A[i] <> 0 then
      begin
        { Part 1 - Top 3 }
        if A[i] > Top[0,1] then
        begin
          Top[2] := Top[1];
          Top[1] := Top[0];
          Top[0,1] := A[i];
          Top[0,0] := i;
        end
        else if A[i] > Top[1,1] then
        begin
          Top[2] := Top[1];
          Top[1,1] := A[i];
          Top[1,0] := i;
        end
        else if A[i] > Top[2,1] then
        begin
          Top[2,1] := A[i];
          Top[2,0] := i;
        end;

        { Part 2 - Bottom 3 }
        if A[i] < Bot[0,1] then
        begin
          Bot[2] := Bot[1];
          Bot[1] := Bot[0];
          Bot[0,1] := A[i];
          Bot[0,0] := i;
        end
        else if A[i] < Bot[1,1] then
        begin
          Bot[2] := Bot[1];
          Bot[1,1] := A[i];
          Bot[1,0] := i;
        end
        else if A[i] < Bot[2,1] then
        begin
          Bot[2,1] := A[i];
          Bot[2,0] := i;
        end;
      end;
    end;
    WriteLn('Part 1: ', Top[0,0], ' * ', Top[1,0], ' * ', Top[2,0], ' = ', Top[0,0] * Top[1,0] * Top[2,0]);
    WriteLn('Part 2: ', Bot[0,0], ' * ', Bot[1,0], ' * ', Bot[2,0], ' = ', Bot[0,0] * Bot[1,0] * Bot[2,0]);
  end
  else
  begin
    WriteLn('You must provide a file to begin');
  end;
end.