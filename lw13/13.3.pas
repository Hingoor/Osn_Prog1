PROGRAM Split(INPUT, OUTPUT);
{Копирует INPUT в OUTPUT, сначала нечетные, а затем четные элементы}
VAR
  Ch, Next: CHAR;
  Odds, Evens: TEXT;

PROCEDURE CopyOut(VAR F1: TEXT; VAR Ch1: CHAR);
{Копирует F1 в OUTPUT, игнорируя маркеры конца строк}
BEGIN
  RESET(F1);
  WHILE NOT EOF(F1) DO
  BEGIN
    WHILE NOT EOLN(F1) DO
    BEGIN
      READ(F1, Ch1);
      WRITE(Ch1)
    END;
    READLN(F1)
  END
END;

BEGIN {Split}
  {Разделяет INPUT в Odds и Evens}
  REWRITE(Odds);
  REWRITE(Evens);
  Next := 'O';
  WHILE NOT EOF DO
  BEGIN
    WHILE NOT EOLN DO
    BEGIN
      {Прочитать Ch, записать в файл, выбранный через Next, переключить Next}
      READ(Ch);
      IF Next = 'O' THEN
      BEGIN
        WRITE(Odds, Ch);
        Next := 'E'
      END
      ELSE
      BEGIN
        WRITE(Evens, Ch);
        Next := 'O'
      END
    END;
    READLN;
    WRITELN(Odds);
    WRITELN(Evens)
  END;
  WRITELN(Odds);
  WRITELN(Evens);
  
  CopyOut(Odds, Ch);
  CopyOut(Evens, Ch);
  WRITELN
END.
