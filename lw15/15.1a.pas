PROGRAM CountInput;
USES Count3;

VAR
  C: CHAR;
  H, T, O: CHAR;

BEGIN
  Start; { Сброс счетчика }
  WHILE NOT EOLN(INPUT) DO
    BEGIN
      READ(C);
      Bump;
    END;
  Value(H, T, O);
  WRITELN('Количество символов в строке: ', H, T, O);
END.
