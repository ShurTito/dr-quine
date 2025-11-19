CC = clang
CFLAGS = -Wall -Wextra -Werror

TARGETS = Colleen 

NOCOMPILAARREGLAR = Grace Sully

all: $(TARGETS)

Colleen: Colleen.c
	$(CC) $(CFLAGS) -o Colleen Colleen.c

Grace: Grace.c
	$(CC) $(CFLAGS) -o Grace Grace.c

Sully: Sully.c
	$(CC) $(CFLAGS) -o Sully Sully.c

clean:
	rm -f *.o
	rm -f Grace_kid.c
	rm -f Sully_*.c Sully_*
	rm -f tmp_*

fclean: clean
	rm -f $(TARGETS)

re: fclean all

.PHONY: all clean fclean re