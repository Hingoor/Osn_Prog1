PROGRAM Encryption(INPUT, OUTPUT);
CONST
  Len = 20;
  SpaceCode = '_';  {Во что шифруем пробел}
TYPE
  TLen = 0 .. Len;
  Str = ARRAY [1 .. Len] OF CHAR;
  Chiper = ARRAY ['A' .. 'Z'] OF CHAR;
VAR
  Msg: Str;
  Code: Chiper;
  L: TLen;    {Фактическая длина прочитанной части строки}
  I: TLen;

PROCEDURE Initialize(VAR Code: Chiper);
BEGIN
  Code['A'] := 'Z';
  Code['B'] := 'Y';
  Code['C'] := 'X';
  Code['D'] := '#';
  Code['E'] := 'V';
  Code['F'] := 'U';
  Code['G'] := 'T';
  Code['H'] := 'S';
  Code['I'] := 'I';
  Code['J'] := 'Q';
  Code['K'] := 'P';
  Code['L'] := '!';
  Code['M'] := 'N';
  Code['N'] := 'M';
  Code['O'] := '2';
  Code['P'] := 'K';
  Code['Q'] := '$';
  Code['R'] := 'D';
  Code['S'] := 'H';
  Code['T'] := '*';
  Code['U'] := 'F';
  Code['V'] := 'E';
  Code['W'] := 'T';
  Code['X'] := 'C';
  Code['Y'] := 'B';
  Code['Z'] := 'A';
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
      READ(Msg[L]);
    END;
    READLN;

    {Исходная строка}
    FOR I := 1 TO L DO
      WRITE(Msg[I]);
    WRITELN;

    {Зашифрованная}
    Encode(Msg);
  END;
END.
