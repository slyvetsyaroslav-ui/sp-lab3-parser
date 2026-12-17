%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
void yyerror(const char *s);

#define MAX_VARS 100
char *var_names[MAX_VARS];
double var_values[MAX_VARS];
int var_count = 0;

double get_var(const char *name) {
    for (int i = 0; i < var_count; i++)
        if (strcmp(var_names[i], name) == 0) return var_values[i];
    fprintf(stderr, "warning: undefined variable '%s', using 0\n", name);
    return 0;
}

void set_var(const char *name, double val) {
    for (int i = 0; i < var_count; i++)
        if (strcmp(var_names[i], name) == 0) { var_values[i] = val; return; }
    if (var_count < MAX_VARS) {
        var_names[var_count] = strdup(name);
        var_values[var_count++] = val;
    }
}
%}

%union {
    double num;
    char *name;
}

%token <num> NUMBER
%token <name> IDENT
%type <num> expr

%left '+' '-'
%left '*' '/'
%right UMINUS

%%
input:
      /* порожньо */
    | input line
    ;

line:
      '\n'
    | expr '\n'            { printf("= %g\n", $1); }
    | IDENT '=' expr '\n'  { set_var($1, $3); printf("%s = %g\n", $1, $3); free($1); }
    | error '\n'           { yyerrok; }
    ;

expr:
      NUMBER
    | IDENT                { $$ = get_var($1); free($1); }
    | expr '+' expr        { $$ = $1 + $3; }
    | expr '-' expr        { $$ = $1 - $3; }
    | expr '*' expr        { $$ = $1 * $3; }
    | expr '/' expr        { if ($3 == 0) { yyerror("division by zero"); YYERROR; }
                             $$ = $1 / $3; }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | '(' expr ')'         { $$ = $2; }
    ;
%%

void yyerror(const char *s) {
    fprintf(stderr, "error: %s\n", s);
}

int main(void) {
    return yyparse();
}
