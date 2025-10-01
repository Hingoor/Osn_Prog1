PROGRAM ReadDigitTest(INPUT, OUTPUT);
{ Суммирует все цифры во входной строке до первого нецифрового символа или конца строки }

PROCEDURE ReadDigit(VAR F: TEXT; VAR D: INTEGER);
{ Считывает текущий символ из файла F.
  Если символ — цифра, возвращает его в D как число.
  Если не цифра — возвращает D = -1. }
VAR
  Ch: CHAR;
BEGIN
  IF NOT EOLN(F) THEN
    BEGIN
      READ(F, Ch);
      IF (Ch >= '0') AND (Ch <= '9') THEN
        D := ORD(Ch) - ORD('0')
      ELSE
        D := -1
    END
  ELSE
    D := -1
END;

VAR
  Digit, Sum: INTEGER;

BEGIN
  Sum := 0;
  ReadDigit(INPUT, Digit);
  WHILE (Digit >= 0) DO
    BEGIN
      Sum := Sum + Digit;
      ReadDigit(INPUT, Digit)
    END;
  WRITELN(Sum)
END.
