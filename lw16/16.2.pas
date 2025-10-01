PROGRAM SarahRevere(INPUT, OUTPUT);
{ Программа ищет слова "land" или "sea" во входном потоке }

VAR
  W1, W2, W3, W4: CHAR;
  Looking, Land, Sea: BOOLEAN;

PROCEDURE InitWindow;
{ Инициализирует окно первыми четырьмя символами }
BEGIN
  IF NOT EOF THEN
    BEGIN
      IF NOT EOLN THEN READ(W1) ELSE W1 := ' ';
      IF NOT EOLN THEN READ(W2) ELSE W2 := ' ';
      IF NOT EOLN THEN READ(W3) ELSE W3 := ' ';
      IF NOT EOLN THEN READ(W4) ELSE W4 := ' ';
      Looking := NOT EOF
    END
  ELSE
    Looking := FALSE
END;

PROCEDURE MoveWindow;
{ Сдвигает окно на один символ влево, читает новый символ }
BEGIN
  W1 := W2;
  W2 := W3;
  W3 := W4;
  IF NOT EOLN THEN
    READ(W4)
  ELSE
    BEGIN
      READLN;
      IF NOT EOF THEN
        BEGIN
          IF NOT EOLN THEN
            READ(W4)
          ELSE
            W4 := ' '
        END
      ELSE
        Looking := FALSE
    END
END;

PROCEDURE CheckLand;
{ Проверяет окно на слово "land" }
BEGIN
  Land := (W1 = 'l') AND (W2 = 'a') AND (W3 = 'n') AND (W4 = 'd')
END;

PROCEDURE CheckSea;
{ Проверяет окно на слово "sea" }
BEGIN
  Sea := (W1 = 's') AND (W2 = 'e') AND (W3 = 'a')
END;

PROCEDURE PrintMessage;
{ Выводит сообщение Sarah в зависимости от найденного слова }
BEGIN
  IF Land THEN
    WRITELN('One by land')
  ELSE IF Sea THEN
    WRITELN('Two by sea')
  ELSE
    WRITELN('Nothing found')
END;

BEGIN {SarahRevere}
  { Инициализация }
  Land := FALSE;
  Sea := FALSE;
  InitWindow;
  
  WHILE Looking AND NOT (Land OR Sea) DO
    BEGIN
      { Проверка окна на land }
      CheckLand;
      
      { Проверка окна на sea }
      CheckSea;
      
      { Движение окна }
      IF NOT (Land OR Sea) THEN
        MoveWindow
    END;
  
  { Создание сообщения Sarah }
  PrintMessage
END. {SarahRevere}
