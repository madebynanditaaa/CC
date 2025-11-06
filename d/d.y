%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex();
int yyerror(const char *s);

int temp = 1;   // Temporary variable counter
%}

/* Define token value types */
%union {
    char *str;
}

/* Tokens with types */
%token <str> ID NUM
%type  <str> E S

%left '+' '-'
%left '*' '/'
%right '='

%%

S : ID '=' E    { printf("%s = t%d\n", $1, temp - 1); }
  ;

E : E '+' E     { printf("t%d = t%d + t%d\n", temp, temp - 2, temp - 1); temp++; }
  | E '-' E     { printf("t%d = t%d - t%d\n", temp, temp - 2, temp - 1); temp++; }
  | E '*' E     { printf("t%d = t%d * t%d\n", temp, temp - 2, temp - 1); temp++; }
  | E '/' E     { printf("t%d = t%d / t%d\n", temp, temp - 2, temp - 1); temp++; }
  | ID          { printf("t%d = %s\n", temp, $1); temp++; }
  | NUM         { printf("t%d = %s\n", temp, $1); temp++; }
  ;

%%

int main()
{
    printf("Enter an arithmetic expression (e.g. a = b + c * d):\n");
    yyparse();
    return 0;
}

int yyerror(const char *s)
{
    printf("Error: %s\n", s);
    return 0;
}
