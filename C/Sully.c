#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main()
{
	int i = 5;
	char filename[20];
	char compile[100];
	char execute[100];
	FILE *f;
	
	char *s = "#include <stdio.h>%c#include <stdlib.h>%c#include <string.h>%c%cint main()%c{%c%cint i = %d;%c%cchar filename[20];%c%cchar compile[100];%c%cchar execute[100];%c%cFILE *f;%c%c%c%cchar *s = %c%s%c;%c%c%cif (i < 0)%c%c%creturn (0);%c%cif (strcmp(__FILE__, %cSully.c%c) == 0)%c%c%ci--;%c%csprintf(filename, %cSully_%%d.c%c, i);%c%cf = fopen(filename, %cw%c);%c%cfprintf(f, s, 10,10,10,10,10,10,10,i-1,10,10,10,10,10,10,10,10,10,10,10,34,s,34,10,10,10,10,10,10,10,10,34,34,10,10,10,10,34,34,10,10,34,34,10,10,10,10,10,10,10,10,10,10,10);%c%cfclose(f);%c%csprintf(compile, %cclang -Wall -Wextra -Werror -o Sully_%%d %%s%c, i, filename);%c%csystem(compile);%c%csprintf(execute, %c./Sully_%%d%c, i);%c%csystem(execute);%c%creturn (0);%c}";
	
	if (i < 0)
		return (0);
	if (strcmp(__FILE__, "Sully.c") == 0)
		i--;
	sprintf(filename, "Sully_%d.c", i);
	f = fopen(filename, "w");
	fprintf(f, s, 10,10,10,10,10,10,10,i-1,10,10,10,10,10,10,10,10,10,10,10,34,s,34,10,10,10,10,10,10,10,10,34,34,10,10,10,10,34,34,10,10,34,34,10,10,10,10,10,10,10,10,10,10,10);
	fclose(f);
	sprintf(compile, "clang -Wall -Wextra -Werror -o Sully_%d %s", i, filename);
	system(compile);
	sprintf(execute, "./Sully_%d", i);
	system(execute);
	return (0);
}