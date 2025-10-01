PROGRAM RunRCopy(INPUT, OUTPUT);
{ Копирует первую строку из INPUT в OUTPUT с помощью рекурсивной процедуры }

PROCEDURE RCopy(VAR F: TEXT);
VAR
  Ch: CHAR;
BEGIN
  IF NOT EOLN(F)
  THEN
    BEGIN
      READ(F, Ch);
      WRITE(OUTPUT, Ch);
      RCopy(F)
    END
END;

BEGIN
  WRITELN('Введите строку для копирования:');
  RCopy(INPUT);
  WRITELN
END.

