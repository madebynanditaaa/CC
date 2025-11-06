%{
#include <stdio.h>
#include <string.h>

int comments = 0, keywords = 0, identifiers = 0, words = 0, lines = 0, spaces = 0;

// C keywords list
char *keyword[] = {
    "auto","break","case","char","const","continue","default","do","double",
    "else","enum","extern","float","for","goto","if","int","long",
    "register","return","short","signed","sizeof","static","struct",
    "switch","typedef","union","unsigned","void","volatile","while"
};
%}

%%
"//".*                  { comments++; }                     // Single-line comment
"/*"([^*]|\*+[^*/])*"*/" { comments++; }                    // Multi-line comment
[ \t]+                  { spaces++; }                       // Space or tab
\n                      { lines++; }                        // New line
[a-zA-Z_][a-zA-Z0-9_]*  {
                            int i, flag=0;
                            for(i=0;i<32;i++){
                                if(strcmp(keyword[i],yytext)==0){
                                    keywords++; flag=1; break;
                                }
                            }
                            if(!flag) identifiers++;
                            words++;
                        }
.                       ;                                   // Ignore others
%%

int main(int argc, char *argv[])
{
    if(argc < 2){
        printf("Usage: %s <filename>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1],"r");
    yylex();
    fclose(yyin);

    printf("Lines: %d\nSpaces: %d\nWords: %d\nKeywords: %d\nIdentifiers: %d\nComments: %d\n",
           lines, spaces, words, keywords, identifiers, comments);
    return 0;
}

int yywrap(void) {
    return 1;
}
