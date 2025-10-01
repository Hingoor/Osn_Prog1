UNIT Count3;
INTERFACE

VAR
  Ones, Tens, Hundreds: CHAR;

{ Сбрасывает счетчик на 0 (000) }
PROCEDURE Start;

{ Увеличивает значение счетчика на 1, не превышая 999 }
PROCEDURE Bump;

{ Возвращает значение счетчика поразрядно: сотни, десятки, единицы }
PROCEDURE Value (VAR V100, V10, V1: CHAR);

IMPLEMENTATION

  { Сбрасывает все разряды счетчика }
  PROCEDURE Start;
    BEGIN
      Ones      := '0';
      Tens      := '0';
      Hundreds  := '0'
    END;

  { Увеличивает счетчик на 1 }
  PROCEDURE Bump;
    { Увеличивает одну цифру на 1, с переходом через 9 в 0 }
    PROCEDURE NextDigit(VAR Digit: CHAR);
      BEGIN
        IF Digit = '0' THEN Digit := '1' ELSE
        IF Digit = '1' THEN Digit := '2' ELSE
        IF Digit = '2' THEN Digit := '3' ELSE
        IF Digit = '3' THEN Digit := '4' ELSE
        IF Digit = '4' THEN Digit := '5' ELSE
        IF Digit = '5' THEN Digit := '6' ELSE
        IF Digit = '6' THEN Digit := '7' ELSE
        IF Digit = '7' THEN Digit := '8' ELSE
        IF Digit = '8' THEN Digit := '9' ELSE
        IF Digit = '9' THEN Digit := '0'
      END;
    BEGIN
      NextDigit(Ones);
      IF Ones = '0' THEN
        BEGIN
          NextDigit(Tens);
          IF Tens = '0' THEN
            BEGIN
              NextDigit(Hundreds);
              IF Hundreds = '0' THEN
                BEGIN
                  { Если счетчик превысил 999, возвращаем 999 }
                  Ones      := '9';
                  Tens      := '9';
                  Hundreds  := '9'
                END
            END
        END
    END;

  { Возвращает содержимое счетчика }
  PROCEDURE Value (VAR V100, V10, V1: CHAR);
    BEGIN
      V100 := Hundreds;
      V10  := Tens;
      V1   := Ones
    END;

BEGIN
END.
