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

PROCEDURE CopyAndSwap(VAR F1, F2: TEXT; VAR Sorted: CHAR);
  { Копируем F1 в F2, проверяя отсортированность
    и переставляя первые соседние символы по порядку }
VAR
  Ch1, Ch2: CHAR;
BEGIN
  Sorted := 'Y';  { Предполагаем, что отсортировано }
  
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
        Ch1 := Ch2;
      END
      ELSE
      BEGIN
        WRITE(F2, Ch2);
        Sorted := 'N'  { Была перестановка }
      END
    END;
    
    { Записываем последний символ }
    WRITE(F2, Ch1)
  END;
  
  WRITELN(F2)
END;

BEGIN { BubbleSort }
  { Копируем INPUT в F1 }
  REWRITE(F1);
  CopyFile(INPUT, F1);
  CLOSE(F1);
  
  { Сортируем пузырьком }
  Sorted := 'N';
  WHILE Sorted = 'N' DO
  BEGIN
    { Копируем F1 в F2, проверяя отсортированность }
    RESET(F1);
    REWRITE(F2);
    CopyAndSwap(F1, F2, Sorted);
    CLOSE(F1);
    CLOSE(F2);
    
    { Копируем F2 в F1 }
    RESET(F2);
    REWRITE(F1);
    CopyFile(F2, F1);
    CLOSE(F2);
    CLOSE(F1)
  END;
  
  { Копируем F1 в OUTPUT }
  RESET(F1);
  CopyFile(F1, OUTPUT);
  CLOSE(F1)
END. { BubbleSort }
