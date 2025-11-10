/*
	Este comentario está fuera de las funciones
*/
#include <stdio.h>

void print_code(char *s)
{
	printf("%s%c%s%c%c\n", s, 34, s, 34, 41);
}

int main()
{
	/*
		Este comentario está dentro del main
	*/
	char *s = "/*%c%cEste comentario está fuera de las funciones%c*/%c#include <stdio.h>%c%cvoid print_code(char *s)%c{%c%cprintf(\"%cs%c%cs%c%c%c%cn\", s, 34, s, 34, 41);%c}%c%cint main()%c{%c%c/*%c%c%cEste comentario está dentro del main%c%c*/%c%cchar *s = %c%s%c;%c%cprint_code(s);%c%creturn (0);%c}";
	print_code(s);
	return (0);
}