#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>

extern FILE *yyin;
extern int yylex();
extern int fileCount;
extern int specialFileCount;
extern int totalSum;
extern void setCurrentFileType(bool isSpecial);

void processFile(const char *filename) {
    yyin = fopen(filename, "r");
    if (!yyin) {
        perror("fopen");
        return;
    }

    fileCount++;
    bool isSpecial = strstr(filename, ".itc") != NULL;
    if (isSpecial) {
        specialFileCount++;
    }
    setCurrentFileType(isSpecial);

    yylex();
    fclose(yyin);
}

int fileCount = 0;
int specialFileCount = 0;
int totalSum = 0;

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <file>
", argv[0]);
        return 1;
    }

    processFile(argv[1]);

    printf("\n--- Summary ---\n");
    printf("Total files parsed: %d\n", fileCount);
    printf("Special (.itc) files parsed: %d\n", specialFileCount);
    printf("Total sum in .itc files: %d\n", totalSum);

    return 0;
}
