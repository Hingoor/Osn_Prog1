PROGRAM RunReverse(INPUT, OUTPUT);
{ –еверсирует первую строку INPUT в OUTPUT рекурсивно }

PROCEDURE Reverse(VAR File1: TEXT);
VAR
  Ch: CHAR;
BEGIN
  IF NOT EOLN(File1)
  THEN
    BEGIN
      READ(File1, Ch);
      Reverse(File1);
      WRITE(OUTPUT, Ch)
    END
END;

BEGIN
  WRITELN('¬ведите строку дл€ реверса:');
  Reverse(INPUT);
  WRITELN
END.

