PROGRAM XPrint(INPUT, OUTPUT);
CONST
  GridSize = 25;
  MaxStringLength = 10;
  MaxChars = 26; {поддержка A-Z}
TYPE
  Position = 1..GridSize;
  PositionSet = SET OF Position;
  CharIndex = 1..MaxChars;
VAR
  CharPatterns: ARRAY[CharIndex] OF PositionSet;
  CharMap: ARRAY['A'..'Z'] OF INTEGER; {индекс в CharPatterns, 0 если не определен}
  InputString: STRING;
  PatternFile: TEXT;
  NumChars: INTEGER;
  
PROCEDURE InitCharMap;
VAR
  Ch: CHAR;
BEGIN
  FOR Ch := 'A' TO 'Z' DO
    CharMap[Ch] := 0;
END;

PROCEDURE LoadCharPatterns;
VAR
  Ch: CHAR;
  Pos, Count, i: INTEGER;
BEGIN
  ASSIGN(PatternFile, 'chars.txt');
  RESET(PatternFile);
  NumChars := 0;
  
  WHILE NOT EOF(PatternFile) DO
  BEGIN
    NumChars := NumChars + 1;
    READ(PatternFile, Ch);
    READLN(PatternFile);
    
    {инициализируем пустое множество}
    CharPatterns[NumChars] := [];
    
    {читаем количество позиций}
    READ(PatternFile, Count);
    READLN(PatternFile);
    
    {читаем позиции}
    FOR i := 1 TO Count DO
    BEGIN
      READ(PatternFile, Pos);
      CharPatterns[NumChars] := CharPatterns[NumChars] + [Pos];
    END;
    IF NOT EOF(PatternFile) THEN
      READLN(PatternFile);
    
    {сохраняем индекс для данного символа}
    CharMap[Ch] := NumChars;
  END;
  
  CLOSE(PatternFile);
END;

FUNCTION ValidateString(S: STRING): BOOLEAN;
VAR
  i, Idx: INTEGER;
  Ch: CHAR;
BEGIN
  ValidateString := TRUE;
  
  FOR i := 1 TO LENGTH(S) DO
  BEGIN
    Ch := UPCASE(S[i]);
    IF (Ch < 'A') OR (Ch > 'Z') THEN
    BEGIN
      WRITELN('Error: character "', S[i], '" is not supported');
      ValidateString := FALSE;
      EXIT;
    END;
    
    Idx := CharMap[Ch];
    IF Idx = 0 THEN
    BEGIN
      WRITELN('Error: character "', Ch, '" is not defined in pattern file');
      ValidateString := FALSE;
      EXIT;
    END;
  END;
END;

PROCEDURE PrintString(S: STRING);
VAR
  Row, Col, CharIdx, CharPos, Idx: INTEGER;
  Ch: CHAR;
BEGIN
  FOR Row := 1 TO 5 DO
  BEGIN
    FOR CharIdx := 1 TO LENGTH(S) DO
    BEGIN
      Ch := UPCASE(S[CharIdx]);
      Idx := CharMap[Ch];
      
      FOR Col := 1 TO 5 DO
      BEGIN
        CharPos := (Row - 1) * 5 + Col;
        IF CharPos IN CharPatterns[Idx] THEN
          WRITE('X')
        ELSE
          WRITE(' ');
      END;
      
      {пробел между буквами}
      IF CharIdx < LENGTH(S) THEN
        WRITE(' ');
    END;
    WRITELN;
  END;
END;

BEGIN {XPrint}
  InitCharMap;
  LoadCharPatterns;
  
  WRITELN('Enter a string (max ', MaxStringLength:1, ' characters):');
  READLN(InputString);
  
  IF LENGTH(InputString) > MaxStringLength THEN
  BEGIN
    WRITELN('Error: string is too long (max ', MaxStringLength:1, ' characters)');
    HALT;
  END;
  
  IF LENGTH(InputString) = 0 THEN
  BEGIN
    WRITELN('Error: empty string');
    HALT;
  END;
  
  {проверяем строку}
  IF NOT ValidateString(InputString) THEN
    HALT;
  
  WRITELN;
  WRITELN('Output:');
  PrintString(InputString);
END. {XPrint}
