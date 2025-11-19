#include <stdio.h>

/*
   Comentario externo
*/

char *get_str()
{
	return "#include <stdio.h>%1$c%1$c/*%1$c   Comentario externo%1$c*/%1$c%1$cchar *get_str()%1$c{%1$c%2$creturn %3$c%4$s%3$c;%1$c}%1$c%1$cint main(void)%1$c{%1$c%2$c/*%1$c%2$c   Comentario interno%1$c%2$c*/%1$c%2$cchar *str = get_str();%1$c%2$cprintf(str, 10, 9, 34, str);%1$c}%1$c";
}

int main(void)
{
	/*
	   Comentario interno
	*/
	char *str = get_str();
	printf(str, 10, 9, 34, str);
}
