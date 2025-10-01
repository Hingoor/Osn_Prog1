PROGRAM GraphicPrint(INPUT, OUTPUT);
TYPE
  Position = 1..25;
  CharPattern = SET OF Position;
VAR
  Ch: CHAR;
  Continue: BOOLEAN;

FUNCTION GetPattern(C: CHAR): CharPattern;
BEGIN
  CASE C OF
    'M', 'm': GetPattern := [1, 5, 6, 7, 9, 10, 11, 13, 15, 16, 20, 21, 25];
    'A', 'a': GetPattern := [2, 3, 4, 6, 10, 11, 12, 13, 14, 15, 16, 20, 21, 25];
    'H', 'h': GetPattern := [1, 5, 6, 10, 11, 12, 13, 14, 15, 16, 20, 21, 25];
    'T', 't': GetPattern := [1, 2, 3, 4, 5, 8, 13, 18, 23];
  ELSE
    GetPattern := []
  END
END;

FUNCTION IsValidChar(C: CHAR): BOOLEAN;
BEGIN
  IsValidChar := (C IN ['M', 'm', 'A', 'a', 'H', 'h', 'T', 't'])
END;

PROCEDURE PrintChar(Pattern: CharPattern);
VAR
  Row, Col, Pos: INTEGER;
BEGIN
  FOR Row := 1 TO 5 DO
    BEGIN
      FOR Col := 1 TO 5 DO
        BEGIN
          Pos := (Row - 1) * 5 + Col;
          IF Pos IN Pattern THEN
            WRITE('X')
          ELSE
            WRITE(' ')
        END;
      WRITELN
    END
END;

BEGIN {GraphicPrint}
  Continue := TRUE;
  WRITELN('Pseudo-graphic character printer');
  WRITELN('Available characters: M, A, H, T');
  WRITELN('Enter "0" to exit');
  WRITELN;
  
  WHILE Continue DO
    BEGIN
      WRITE('Enter a character: ');
      READLN(Ch);
      
      IF Ch = '0' THEN
        Continue := FALSE
      ELSE IF IsValidChar(Ch) THEN
        BEGIN
          WRITELN;
          PrintChar(GetPattern(Ch));
          WRITELN
        END
      ELSE
        BEGIN
          WRITELN('ERROR: Character "', Ch, '" is not supported!');
          WRITELN('Please use: M, A, H, or T');
          WRITELN
        END
    END;
  
  WRITELN('Program terminated.')
END. {GraphicPrint}
