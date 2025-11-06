%{
#include "y.tab.h"
%}

%%

[0-9]+      { yylval.val = atoi(yytext); return NUMBER; }
[ \t\n]     ;       /* ignore whitespace */
.           { return yytext[0]; }   /* operators */

%%

int yywrap() { return 1; }
