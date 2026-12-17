# Lab 3: Lex/YACC expression calculator

Синтаксичний аналізатор арифметичних виразів (flex + bison) з обчисленням: + - * /, унарний мінус, дужки, змінні та присвоєння.

## Збірка і запуск
bison -d -v parser.y

flex lexer.l

gcc parser.tab.c lex.yy.c -o calc

./calc

