%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
int yyerror(const char *s);
int result; // store final result
%}

%union {
    int val;
}

%token <val> NUMBER
%type <val> E

%%

input: E { result = $1; };   /* top-level rule stores result */

E : E E '+'   { $$ = $1 + $2; }
  | E E '-'   { $$ = $1 - $2; }
  | E E '*'   { $$ = $1 * $2; }
  | E E '/'   { $$ = $1 / $2; }
  | NUMBER    { $$ = $1; }
  ;

%%

int main()
{
    printf("Enter postfix expression (space separated):\n");
    if (yyparse() == 0) {
        printf("Result = %d\n", result);
    }
    return 0;
}

int yyerror(const char *s)
{
    fprintf(stderr, "Error: %s\n", s);
    exit(1);
}
