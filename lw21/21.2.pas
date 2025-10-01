PROGRAM Encryption(INPUT, OUTPUT);
CONST
  Len = 20;
  SpaceCode = '_';  {Во что шифруем пробел}
  CipherFileName = 'cipher.txt';  {Имя файла с шифром}
TYPE
  TLen = 0 .. Len;
  Str = ARRAY [1 .. Len] OF CHAR;
  Chiper = ARRAY ['A' .. 'Z'] OF CHAR;
VAR
  Msg: Str;
  Code: Chiper;
  L: TLen;    {Фактическая длина прочитанной части строки}
  I: TLen;
  CipherFile: TEXT;

PROCEDURE Initialize(VAR Code: Chiper);
VAR
  Ch1, Ch2: CHAR;
BEGIN
  ASSIGN(CipherFile, CipherFileName);
  {$I-}  {Отключаем проверку ошибок ввода-вывода}
  RESET(CipherFile);
  {$I+}  {Включаем обратно}
  
  IF IOResult <> 0 THEN
  BEGIN
    WRITELN('Ошибка: не удалось открыть файл ', CipherFileName);
    HALT(1)
  END;
  
  {Читаем пары символов из файла}
  WHILE NOT EOF(CipherFile) DO
  BEGIN
    IF NOT EOLN(CipherFile) THEN
    BEGIN
      READ(CipherFile, Ch1);
      IF NOT EOLN(CipherFile) THEN
      BEGIN
        READ(CipherFile, Ch2);
        {Проверяем, что первый символ - буква A..Z}
        IF Ch1 IN ['A' .. 'Z'] THEN
          Code[Ch1] := Ch2
      END
    END;
    READLN(CipherFile);
  END;
  
  CLOSE(CipherFile);
END;

PROCEDURE Encode(VAR S: Str);
VAR
  Index: 1 .. Len;
BEGIN
  FOR Index := 1 TO L DO
    IF S[Index] IN ['A' .. 'Z'] THEN
      WRITE(Code[S[Index]])
    ELSE IF S[Index] = ' ' THEN
      WRITE(SpaceCode)
    ELSE
      WRITE(S[Index]);
  WRITELN
END;

BEGIN
  Initialize(Code);
  WHILE NOT EOF DO
  BEGIN
    L := 0;
    WHILE (NOT EOLN) AND (L < Len) DO
    BEGIN
      L := L + 1;
      READ(Msg[L])
    END;
    READLN;

    {Исходная строка}
    FOR I := 1 TO L DO
      WRITE(Msg[I]);
    WRITELN;

    {Зашифрованная}
    Encode(Msg)
  END
END.
