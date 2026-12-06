program Main;

{$mode Delphi}

uses
  SysUtils;

type
  DistanceArray = Array['b'..'y','b'..'y'] of 1..6;
  CountingArray = Array['b'..'y'] of Integer;

var
  F: Text;
  Line: String;
  Filename: String;

  Distances: DistanceArray;
  Distance: Integer;
  Current: Char;

  Counts: CountingArray;
  Last: Char;
  HighestDistance: Integer;
  PuzzleSize: Integer;

  i: Integer;

function GetNextMax(C: Char; D: DistanceArray; Co: CountingArray): Char;
var
  Ch: Char;
  Dist: Integer;
  Highest: Char;
begin
  Dist := 0;
  for Ch := 'b' to 'y' do
  begin
    if (D[C, Ch] > Dist) AND (C <> Ch) AND (Co[Ch] > 0) then
    begin
      Dist := D[C, Ch];
      Highest := Ch;
    end;
  end;
  GetNextMax := Highest;
end;

begin
  if ParamCount = 1 then
  begin
    Distances['r','o'] := 1;
    Distances['r','y'] := 2;
    Distances['r','g'] := 3;
    Distances['r','b'] := 4;
    Distances['r','v'] := 5;
    Distances['r','r'] := 6;

    Distances['o','o'] := 6;
    Distances['o','y'] := 1;
    Distances['o','g'] := 2;
    Distances['o','b'] := 3;
    Distances['o','v'] := 4;
    Distances['o','r'] := 5;

    Distances['y','o'] := 5;
    Distances['y','y'] := 6;
    Distances['y','g'] := 1;
    Distances['y','b'] := 2;
    Distances['y','v'] := 3;
    Distances['y','r'] := 4;

    Distances['g','o'] := 4;
    Distances['g','y'] := 5;
    Distances['g','g'] := 6;
    Distances['g','b'] := 1;
    Distances['g','v'] := 2;
    Distances['g','r'] := 3;

    Distances['b','o'] := 3;
    Distances['b','y'] := 4;
    Distances['b','g'] := 5;
    Distances['b','b'] := 6;
    Distances['b','v'] := 1;
    Distances['b','r'] := 2;

    Distances['v','o'] := 2;
    Distances['v','y'] := 3;
    Distances['v','g'] := 4;
    Distances['v','b'] := 5;
    Distances['v','v'] := 6;
    Distances['v','r'] := 1;

    Filename := ParamStr(1);
    AssignFile(F, Filename);
    Reset(F);

    while not eof(F) do
    begin
      ReadLn(F, Line);
      Current := 'r';
      Distance := 0;
      PuzzleSize := 0;

      Counts['r'] := 0;
      Counts['o'] := 0;
      Counts['y'] := 0;
      Counts['g'] := 0;
      Counts['b'] := 0;
      Counts['v'] := 0;
      
      for i := 1 to Length(Line) do
      begin
        { Part 1 }
        Distance := Distance + Distances[Current, Line[i]];
        Current := Line[i];

        { Part 2 }
        Counts[Line[i]] := Counts[Line[i]] + 1;
        PuzzleSize := PuzzleSize + 1;
      end;
      WriteLn('Part1: ', Distance);

      { Still Part 2 }
      Current := 'r';
      Last := 'r';
      HighestDistance := 0;
      while PuzzleSize > 0 do
      begin
        Counts[Current] := Counts[Current] - 1;
        PuzzleSize := PuzzleSize - Counts[Current];
        HighestDistance := HighestDistance + Counts[Current] * 6;
        Counts[Current] := 0;
        Current := GetNextMax(Current, Distances, Counts);
        HighestDistance := HighestDistance + Distances[Last, Current];
        PuzzleSize := PuzzleSize - 1;
        Last := Current;
      end;
      WriteLn('Part2: ', HighestDistance);
      WriteLn('-----')
    end;
  end
  else
  begin
    WriteLn('You must provide a file to begin');
  end;
end.