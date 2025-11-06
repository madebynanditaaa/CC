%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
%}

%%
[0-9]+  {
            int num = atoi(yytext);
            printf("Decimal: %s → Hexadecimal: %X\n", yytext, num);
        }
\n       ;
.        ;
%%

int main()
{
    printf("Enter decimal numbers (Ctrl+Z to end):\n");
    yylex();
    return 0;
}
