PROGRAM RunBubbleSort(INPUT, OUTPUT);
{ Сортируем первую строку INPUT в OUTPUT }

VAR
  Ch: CHAR;
  InFile, OutFile: TEXT;

{ Процедура копирования файла }
PROCEDURE CopyFile(VAR InFile, OutFile: TEXT);
VAR
  Ch: CHAR;
BEGIN
  RESET(InFile);
  REWRITE(OutFile);
  WHILE NOT EOLN(InFile) DO
  BEGIN
    READ(InFile, Ch);
    WRITE(OutFile, Ch)
  END;
  WRITELN(OutFile);
  CLOSE(InFile);
  CLOSE(OutFile)
END; { CopyFile }

{ Процедура копирования с проверкой и обменом }
PROCEDURE CopyAndSwap(VAR F1, F2: TEXT; VAR Sorted: CHAR);
VAR
  Ch1, Ch2: CHAR;
BEGIN
  RESET(F1);
  REWRITE(F2);
  Sorted := 'Y';
  
  IF NOT EOLN(F1) THEN
  BEGIN
    READ(F1, Ch1);
    
    WHILE NOT EOLN(F1) DO
    BEGIN
      READ(F1, Ch2);
      
      { Выводим min(Ch1, Ch2) в F2 }
      IF Ch1 <= Ch2 THEN
      BEGIN
        WRITE(F2, Ch1);
        Ch1 := Ch2
      END
      ELSE
      BEGIN
        WRITE(F2, Ch2);
        Sorted := 'N'
      END
    END;
    
    { Записываем последний символ }
    WRITE(F2, Ch1)
  END;
  
  WRITELN(F2);
  CLOSE(F1);
  CLOSE(F2)
END; { CopyAndSwap }

{ Главная процедура сортировки }
PROCEDURE BubbleSort(VAR InFile, OutFile: TEXT);
VAR
  Sorted: CHAR;
  F1, F2: TEXT;
BEGIN
  ASSIGN(F1, 'temp1.txt');
  ASSIGN(F2, 'temp2.txt');
  
  { Копируем InFile в F1 }
  REWRITE(F1);
  RESET(InFile);
  WHILE NOT EOLN(InFile) DO
  BEGIN
    READ(InFile, Ch);
    WRITE(F1, Ch)
  END;
  WRITELN(F1);
  CLOSE(F1);
  CLOSE(InFile);
  
  { Основной цикл сортировки }
  Sorted := 'N';
  WHILE Sorted = 'N' DO
  BEGIN
    { Копируем F1 в F2 с обменом }
    CopyAndSwap(F1, F2, Sorted);
    
    { Копируем F2 обратно в F1 }
    CopyFile(F2, F1)
  END;
  
  { Копируем F1 в OutFile }
  RESET(F1);
  REWRITE(OutFile);
  WHILE NOT EOLN(F1) DO
  BEGIN
    READ(F1, Ch);
    WRITE(OutFile, Ch)
  END;
  WRITELN(OutFile);
  CLOSE(F1);
  CLOSE(OutFile)
END; { BubbleSort }

BEGIN { RunBubbleSort }
  ASSIGN(InFile, 'input.txt');
  ASSIGN(OutFile, 'output.txt');
  
  { Читаем INPUT и записываем в файл }
  REWRITE(InFile);
  WHILE NOT EOLN DO
  BEGIN
    READ(Ch);
    WRITE(InFile, Ch)
  END;
  WRITELN(InFile);
  CLOSE(InFile);
  
  { Выполняем сортировку }
  ASSIGN(InFile, 'input.txt');
  ASSIGN(OutFile, 'output.txt');
  BubbleSort(InFile, OutFile);
  
  { Выводим результат в OUTPUT }
  ASSIGN(OutFile, 'output.txt');
  RESET(OutFile);
  WHILE NOT EOLN(OutFile) DO
  BEGIN
    READ(OutFile, Ch);
    WRITE(Ch)
  END;
  WRITELN;
  CLOSE(OutFile)
END. { RunBubbleSort }
