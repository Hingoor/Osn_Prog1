PROGRAM Stat(INPUT, OUTPUT);
{ Программа для статистического анализа файла целых чисел:
  подсчет количества, минимум, максимум и среднее арифметическое }

CONST
  MAXINT = 32767; { Максимальное значение INTEGER }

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
  
  { Пропускаем пробелы }
  WHILE NOT EOLN(F) AND NOT EOF(F) DO
    BEGIN
      ReadDigit(F, Digit);
      IF Digit >= 0 THEN
        BEGIN
          HasDigits := TRUE;
          { Контроль переполнения ДО добавления цифры }
          IF N > (MAXINT - Digit) DIV 10 THEN
            BEGIN
              N := -2; { Переполнение }
              EXIT
            END;
          N := N * 10 + Digit
        END
      ELSE
        BEGIN
          IF HasDigits THEN
            EXIT
        END
    END;
  
  { Если ни одной цифры не было }
  IF NOT HasDigits THEN
    N := -1
END;

VAR
  Number, Count, Min, Max, Sum: INTEGER;
  IntegerPart, FractionalPart: INTEGER;
  OverflowReading, OverflowSum: BOOLEAN;

BEGIN
  Count := 0;
  Sum := 0;
  Min := MAXINT;
  Max := -MAXINT;
  OverflowReading := FALSE;
  OverflowSum := FALSE;
  
  { Читаем числа до конца строки }
  WHILE NOT EOLN AND NOT EOF DO
    BEGIN
      ReadNumber(INPUT, Number);
      
      IF Number = -2 THEN
        BEGIN
          OverflowReading := TRUE;
          WRITELN('Ошибка: переполнение при чтении числа');
          EXIT
        END
      ELSE IF Number >= 0 THEN
        BEGIN
          Count := Count + 1;
          
          { Обновляем минимум }
          IF Number < Min THEN
            Min := Number;
          
          { Обновляем максимум }
          IF Number > Max THEN
            Max := Number;
          
          { Контроль переполнения при суммировании }
          IF NOT OverflowSum THEN
            BEGIN
              IF (Number > 0) AND (Sum > MAXINT - Number) THEN
                OverflowSum := TRUE
              ELSE IF (Number < 0) AND (Sum < -MAXINT - Number) THEN
                OverflowSum := TRUE
              ELSE
                Sum := Sum + Number
            END
        END
    END;
  
  { Вывод результатов }
  IF OverflowReading THEN
    EXIT; { Уже вывели ошибку }
  
  IF Count = 0 THEN
    BEGIN
      WRITELN('Нет чисел для анализа');
      EXIT
    END;
  
  WRITELN('Количество чисел: ', Count);
  WRITELN('Минимальное: ', Min);
  WRITELN('Максимальное: ', Max);
  
  IF OverflowSum THEN
    WRITELN('Среднее арифметическое вычислить невозможно (переполнение при суммировании)')
  ELSE
    BEGIN
      { Вычисляем среднее с двумя знаками после запятой без округления }
      IntegerPart := Sum DIV Count;
      { Для дробной части: умножаем остаток на 100 и делим на Count }
      FractionalPart := ((Sum MOD Count) * 100) DIV Count;
      
      { Обработка отрицательного остатка }
      IF FractionalPart < 0 THEN
        FractionalPart := -FractionalPart;
      
      WRITE('Среднее арифметическое: ', IntegerPart, '.');
      IF FractionalPart < 10 THEN
        WRITE('0');
      WRITELN(FractionalPart)
    END
END.
