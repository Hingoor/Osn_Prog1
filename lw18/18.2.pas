PROGRAM AverageScore(INPUT, OUTPUT);
CONST
  NumberOfScores = 4;
  ClassSize = 4;
TYPE
  Score = 1 .. 5;  {5-балльная шкала}
VAR
  WhichScore: 1 .. NumberOfScores;
  Student: 1 .. ClassSize;
  NextScore: Score;
  Ave, TotalScore, ClassTotal: INTEGER;
  StudentName: STRING;  {фамилия студента}
BEGIN {AverageScore}
  ClassTotal := 0;
  WRITELN('Student averages:');
  Student := 1;
  WHILE Student <= ClassSize DO  {Цикл по всем 4 студентам}
    BEGIN
      TotalScore := 0;
      READ(StudentName);  {Читаем фамилию студента}
      WhichScore := 1;
      WHILE WhichScore <= NumberOfScores DO  {Цикл по всем 4 оценкам}
        BEGIN
          READ(NextScore);
          TotalScore := TotalScore + NextScore;
          WhichScore := WhichScore + 1
        END;
      READLN;  {ВАЖНО: переход на следующую строку после чтения всех данных студента}
      TotalScore := TotalScore * 10;
      Ave := TotalScore DIV NumberOfScores;
      WRITE(StudentName, ': ');
      {Округление и вывод среднего}
      IF Ave MOD 10 >= 5
      THEN
        WRITELN((Ave DIV 10 + 1):1)
      ELSE
        WRITELN((Ave DIV 10):1);
      ClassTotal := ClassTotal + TotalScore;
      Student := Student + 1
    END;
  WRITELN;
  WRITELN('Class average:');
  ClassTotal := ClassTotal DIV (ClassSize * NumberOfScores);
  WRITELN(ClassTotal DIV 10, '.', ClassTotal MOD 10:1)
END.  {AverageScore}
