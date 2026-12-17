%{
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"
%}

%option noyywrap

%%
[0-9]+(\.[0-9]+)?        { yylval.num = atof(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]*   { yylval.name = strdup(yytext); return IDENT; }
[ \t]+                   ;
\n                       { return '\n'; }
.                        { return yytext[0]; }
%%
