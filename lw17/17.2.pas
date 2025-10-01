PROGRAM ReadNumberTest(INPUT, OUTPUT);
{ Тестовая программа для ReadNumber с контролем переполнения }

CONST
  MAXINT = 32767; { Максимальное значение INTEGER (обычно 2^15 - 1) }

PROCEDURE ReadDigit(VAR F: TEXT; VAR D: INTEGER);
{ Считывает текущий символ из файла F.
  Если он цифра — возвращает его числовое значение в D (0..9).
  Если не цифра или конец строки — возвращает -1. }
VAR
  Ch: CHAR;
BEGIN
  IF NOT EOLN(F) AND NOT EOF(F) THEN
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

PROCEDURE ReadNumber(VAR F: TEXT; VAR N: INTEGER);
{ Преобразует строку цифр из файла в целое число N.
  Возвращает:
    N >= 0 — успешно считанное число
    N = -1 — не встретилась ни одна цифра
    N = -2 — переполнение (число больше MAXINT) }
VAR
  Digit: INTEGER;
  HasDigits: BOOLEAN;
BEGIN
  N := 0;
  HasDigits := FALSE;
  ReadDigit(F, Digit);
  
  WHILE Digit >= 0 DO
    BEGIN
      HasDigits := TRUE;
      
      { Контроль переполнения ДО добавления цифры:
        Проверяем, что N * 10 + Digit <= MAXINT
        Преобразуем: N <= (MAXINT - Digit) DIV 10 }
      IF N > (MAXINT - Digit) DIV 10 THEN
        BEGIN
          N := -2; { Переполнение }
          EXIT
        END;
      
      N := N * 10 + Digit;
      ReadDigit(F, Digit)
    END;
  
  { Если ни одной цифры не было }
  IF NOT HasDigits THEN
    N := -1
END;

VAR
  Number: INTEGER;

BEGIN
  ReadNumber(INPUT, Number);
  
  IF Number = -1 THEN
    WRITELN('Ошибка: не встретилась ни одна цифра')
  ELSE IF Number = -2 THEN
    WRITELN('Ошибка: переполнение (число больше MAXINT)')
  ELSE
    WRITELN('Считанное число: ', Number)
END.
