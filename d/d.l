%{
#include "y.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// strdup() compatibility for Windows
#ifndef strdup
char *strdup(const char *s) {
    char *d = malloc(strlen(s) + 1);
    if (d) strcpy(d, s);
    return d;
}
#endif
%}

%%

[a-zA-Z][a-zA-Z0-9]*   { yylval.str = strdup(yytext); return ID; }
[0-9]+                 { yylval.str = strdup(yytext); return NUM; }
[=+\-*/]               { return yytext[0]; }   // only operators and '='
[ \t\r\n]+             ;                       // ignore whitespace
.                      ;

%%

int yywrap() { return 1; }
