%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>

extern int fileCount;
extern int specialFileCount;
extern int totalSum;

bool inSpecialFile = false;
int lineLength = 0;

void setCurrentFileType(bool isSpecial) {
    inSpecialFile = isSpecial;
}
%}

%x COMMENT

%%

"/*"            BEGIN(COMMENT);
"//".*          { if (lineLength > 132) fprintf(stderr, "Warning: long line\n"); lineLength = 0; }
<COMMENT>[^*\n]*        ;
<COMMENT>"*"+[^*/\n]*   ;
<COMMENT>"*"+"/"         BEGIN(INITIAL);

[0-9]+         {
                    if (inSpecialFile) {
                        totalSum += atoi(yytext);
                    }
                }

.*\n          {
                    lineLength = strlen(yytext);
                    if (lineLength > 132) {
                        fprintf(stderr, "Warning: long line\n");
                    }
                }

.              ;

%%
