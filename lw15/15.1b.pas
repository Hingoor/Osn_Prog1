PROGRAM CountReverses;
USES Count3;

VAR
  c1, c2, c3, ch: CHAR;
  h, t, o: CHAR;
  step: CHAR;

BEGIN
  Start;         { Сбросить счетчик }
  step := '0';   { Шаг: считает количество прочитанных символов ('0', '1', '2', ...) }

  WHILE NOT EOLN DO
    BEGIN
      READ(ch);
      IF step = '0' THEN
        BEGIN
          c1 := ch;
          step := '1';
        END
      ELSE IF step = '1' THEN
        BEGIN
          c2 := ch;
          step := '2';
        END
      ELSE
        BEGIN
          c3 := ch;
          { Проверяем реверс: средний больше или меньше крайних }
          IF ((c2 > c1) AND (c2 > c3)) OR ((c2 < c1) AND (c2 < c3)) THEN
            Bump;
          { Сдвигаем окно }
          c1 := c2;
          c2 := c3;
        END;
    END;

  Value(h, t, o);
  WRITELN('Количество реверсов: ', h, t, o);
END.
