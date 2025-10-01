PROGRAM TestLexico(INPUT, OUTPUT);

VAR
  F1, F2: TEXT;
  Result: CHAR;

PROCEDURE Lexico(VAR F1, F2: TEXT; VAR Result: CHAR);
{ Result '0', '1', '2' если лексикографический порядок F1 =, <, > чем F2       
  соответственно. Фактические параметры, соответствующие F1 и F2,
  должны быть различными }

VAR
  Ch1, Ch2: CHAR;
BEGIN { Lexico }
  RESET(F1);
  RESET(F2);
  Result := '0';
  
  { ОШИБКА 1 ИСПРАВЛЕНА: заменили AND на OR }
  WHILE (NOT EOLN(F1)) AND (NOT EOLN(F2)) AND (Result = '0') DO
  BEGIN
    READ(F1, Ch1);
    READ(F2, Ch2);
    IF Ch1 < Ch2 THEN
      Result := '1'
    ELSE
      IF Ch1 > Ch2 THEN
        Result := '2'
  END; { WHILE }
  
  { ОШИБКА 2 ИСПРАВЛЕНА: добавлена проверка после цикла }
  { Если символы равны, но одна строка короче - она меньше }
  IF Result = '0' THEN
  BEGIN
    IF EOLN(F1) AND NOT EOLN(F2) THEN
      Result := '1'  { F1 короче, значит F1 < F2 }
    ELSE
      IF NOT EOLN(F1) AND EOLN(F2) THEN
        Result := '2'  { F2 короче, значит F1 > F2 }
  END;
  
  CLOSE(F1);
  CLOSE(F2)
END; { Lexico }

BEGIN
  { Читаем две строки из INPUT в файлы F1 и F2 }
  REWRITE(F1);
  WHILE NOT EOLN DO
  BEGIN
    WRITE(F1, INPUT^);
    GET(INPUT)
  END;
  WRITELN(F1);
  READLN;
  
  REWRITE(F2);
  WHILE NOT EOLN DO
  BEGIN
    WRITE(F2, INPUT^);
    GET(INPUT)
  END;
  WRITELN(F2);
  
  { Вызываем Lexico }
  Lexico(F1, F2, Result);
  
  { Выводим результат }
  CASE Result OF
    '0': WRITELN('Строки равны');
    '1': WRITELN('Первая строка меньше');
    '2': WRITELN('Первая строка больше')
  END
END.
