/*
	Grace se replica en Grace_kid.c
*/
#include <stdio.h>
#define FILE_NAME "Grace_kid.c"
#define CODE "/*%1$c%2$cGrace se replica en Grace_kid.c%1$c*/%1$c#include <stdio.h>%1$c#define FILE_NAME %3$cGrace_kid.c%3$c%1$c#define CODE %3$c%4$s%3$c%1$c#define FT() int main(void){FILE*f=fopen(FILE_NAME,%3$cw%3$c);fprintf(f,CODE,10,9,34,CODE);fclose(f);return 0;}%1$cFT()"
#define FT() int main(void){FILE*f=fopen(FILE_NAME,"w");fprintf(f,CODE,10,9,34,CODE);fclose(f);return 0;}
FT()