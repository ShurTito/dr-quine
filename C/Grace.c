/*
	Grace se replica en Grace_kid.c
*/
#include <stdio.h>
#define FILE_NAME "Grace_kid.c"
#define CODE "/*%c%cGrace se replica en Grace_kid.c%c*/%c#include <stdio.h>%c#define FILE_NAME %cGrace_kid.c%c%c#define CODE %c%s%c%c#define FT() int main(){FILE*f=fopen(FILE_NAME,%cw%c);fprintf(f,CODE,10,9,10,10,10,34,34,10,34,CODE,34,10,34,34,10);fclose(f);return 0;}%cFT()"
#define FT() int main(){FILE*f=fopen(FILE_NAME,"w");fprintf(f,CODE,10,9,10,10,10,34,34,10,34,CODE,34,10,34,34,10);fclose(f);return 0;}
FT()