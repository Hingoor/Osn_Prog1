PROGRAM BubbleSort(INPUT, OUTPUT);
  { Сортируем первую строку INPUT в OUTPUT }
VAR
  Sorted, Ch: CHAR;
  F1, F2: TEXT;

PROCEDURE CopyFile(VAR InFile, OutFile: TEXT);
  { Копирует содержимое InFile в OutFile }
VAR
  Ch: CHAR;
BEGIN
  WHILE NOT EOLN(InFile) DO
  BEGIN
    READ(InFile, Ch);
    WRITE(OutFile, Ch);
  END;
  WRITELN(OutFile);
END;

BEGIN { BubbleSort }
  { Копируем INPUT в F1 }
  REWRITE(F1);
  CopyFile(INPUT, F1);
  CLOSE(F1);
  
  { Копируем F1 в OUTPUT }
  RESET(F1);
  CopyFile(F1, OUTPUT);
  CLOSE(F1);
END. { BubbleSort }
