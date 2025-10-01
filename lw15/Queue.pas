UNIT Queue;
{ Модуль очереди символов на базе файлов типа TEXT }

INTERFACE

PROCEDURE EmptyQ;                    { Очищает очередь }
PROCEDURE AddQ (VAR Elt : CHAR);     { Добавляет элемент в конец очереди }
PROCEDURE DelQ;                      { Удаляет первый элемент из очереди }
PROCEDURE HeadQ(VAR Elt: CHAR);      { Возвращает первый элемент без удаления }
PROCEDURE WriteQ;                    { Выводит очередь в OUTPUT }

IMPLEMENTATION

VAR
  Q, TEMP: TEXT;

PROCEDURE CopyOpen (VAR F1, F2 :TEXT);
{ Копирует строку из F1 в F2 }
VAR
  Ch: CHAR;
BEGIN
  WHILE NOT EOLN (F1) DO
    BEGIN
      READ(F1,Ch);
      WRITE(F2,Ch)
    END
END;

PROCEDURE EmptyQ;
{ Делает очередь пустой }
BEGIN
  REWRITE(Q);
  WRITELN(Q);
  RESET(Q)
END;

PROCEDURE AddQ (VAR Elt : CHAR);
{ Добавляет символ Elt в конец очереди }
BEGIN
  REWRITE(TEMP);
  CopyOpen(Q, TEMP);
  WRITE(TEMP, Elt);
  WRITELN(TEMP);
  RESET(TEMP);
  REWRITE(Q);
  CopyOpen(TEMP, Q);
  WRITELN(Q);
  RESET(Q)
END;

PROCEDURE DelQ;
{ Удаляет первый элемент из очереди }
VAR
  Ch: CHAR;
BEGIN
  READ(Q,Ch);
  IF NOT EOF (Q) THEN
    BEGIN
      REWRITE(TEMP);
      CopyOpen(Q,TEMP);
      WRITELN(TEMP);
      RESET(TEMP);
      REWRITE(Q);
      CopyOpen(TEMP,Q);
      WRITELN(Q)
    END;
  RESET(Q)
END;

PROCEDURE HeadQ(VAR Elt: CHAR);
{ Возвращает первый элемент очереди; если пусто — '#' }
BEGIN
  IF NOT EOLN(Q) THEN
    READ(Q,Elt)
  ELSE
    Elt := '#';
  RESET(Q)
END;

PROCEDURE WriteQ;
{ Выводит содержимое очереди в OUTPUT }
BEGIN
  CopyOpen(Q,OUTPUT);
  WRITELN(OUTPUT);
  RESET(Q)
END;

BEGIN
END.
