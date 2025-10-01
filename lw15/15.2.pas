PROGRAM TestRemove(INPUT, OUTPUT);
{ Читает строку из входа, пропускает ее через RemoveExtraBlanks }

USES Queue;

VAR
  Ch: CHAR;

PROCEDURE RemoveExtraBlanks;
{ Удаляет лишние пробелы между словами на одной строке }
VAR
  Ch, Blank, LineEnd: CHAR;
BEGIN
  Blank := ' ';
  LineEnd := '$';
  AddQ(LineEnd);       { Помечаем конец текста в очереди }
  HeadQ(Ch);
  
  WHILE Ch <> LineEnd DO
    BEGIN
      { Удаляем пробелы }
      WHILE Ch = Blank DO
        BEGIN
          DelQ;
          HeadQ(Ch)
        END;
      
      { Читаем слово }
      WHILE (Ch <> Blank) AND (Ch <> LineEnd) DO
        BEGIN
          AddQ(Ch);
          DelQ;
          HeadQ(Ch)
        END;
      
      { Вставляем пробел между словами }
      IF Ch <> LineEnd THEN
        AddQ(Blank)
    END;
  
  DelQ { Удаляем LineEnd из очереди }
END;

BEGIN
  EmptyQ;
  WRITE('Вход:');
  WHILE NOT EOLN DO
    BEGIN
      READ(Ch);
      WRITE(Ch);
      AddQ(Ch);
    END;
  WRITELN;
  
  RemoveExtraBlanks;
  
  WRITE('Выход:');
  HeadQ(Ch);
  WHILE Ch <> '#' DO
    BEGIN
      WRITE(Ch);
      DelQ;
      HeadQ(Ch)
    END;
  WRITELN
END.
