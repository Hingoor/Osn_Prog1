PROGRAM Prime(INPUT, OUTPUT);
CONST
  MaxNumber = 100;
  MinNumber = 2;
TYPE
  NumberRange = MinNumber .. MaxNumber;
  NumberSet = SET OF NumberRange;
VAR
  Sieve: NumberSet;           {решето - множество чисел}
  Primes: NumberSet;          {множество простых чисел}
  CurrentPrime: NumberRange;  {текущее простое число}
  Multiple: INTEGER;          {кратное число}
  Num: NumberRange;           {для вывода результата}
  
BEGIN {Prime}
  {Инициализация: заполняем решето всеми числами от 2 до 100}
  Sieve := [];
  FOR Num := MinNumber TO MaxNumber DO
    Sieve := Sieve + [Num];
  
  Primes := [];  {множество простых чисел пусто}
  
  WRITELN('Процесс поиска простых чисел (Решето Эратосфена):');
  WRITELN;
  
  {Основной алгоритм}
  WHILE Sieve <> [] DO
  BEGIN
    {Находим минимальное число в решете - оно простое}
    CurrentPrime := MinNumber;
    WHILE NOT (CurrentPrime IN Sieve) DO
      CurrentPrime := CurrentPrime + 1;
    
    {Добавляем его в множество простых чисел}
    Primes := Primes + [CurrentPrime];
    
    {Выводим информацию о текущем шаге}
    WRITE('Содержимое решета: {');
    FOR Num := MinNumber TO MaxNumber DO
      IF Num IN Sieve THEN
        WRITE(Num, ' ');
    WRITELN('}');
    
    WRITE('Удаляем кратные ', CurrentPrime, ': {');
    
    {Удаляем CurrentPrime и все кратные ему числа}
    Multiple := CurrentPrime;
    WHILE Multiple <= MaxNumber DO
    BEGIN
      IF Multiple IN Sieve THEN
      BEGIN
        WRITE(Multiple, ' ');
        Sieve := Sieve - [Multiple]
      END;
      Multiple := Multiple + CurrentPrime;
    END;
    WRITELN('}');
    WRITELN
  END;
  
  {Выводим результат}
  WRITELN('===========================================');
  WRITELN('Простые числа в диапазоне от ', MinNumber, ' до ', MaxNumber, ':');
  WRITELN;
  FOR Num := MinNumber TO MaxNumber DO
    IF Num IN Primes THEN
      WRITE(Num, ' ');
  WRITELN;
  
  {Подсчет количества простых чисел}
  Multiple := 0;
  FOR Num := MinNumber TO MaxNumber DO
    IF Num IN Primes THEN
      Multiple := Multiple + 1;
  WRITELN;
  WRITELN('Всего найдено простых чисел: ', Multiple) 
END. {Prime}
