ASM = nasm
ASMFLAGS = -f elf64
CC = gcc
LDFLAGS = -no-pie

TARGETS = Colleen Grace Sully
OBJECTS = Colleen.o Grace.o Sully.o

all: $(TARGETS)

Colleen: Colleen.o
	$(CC) $(LDFLAGS) Colleen.o -o Colleen

Colleen.o: Colleen.s
	$(ASM) $(ASMFLAGS) Colleen.s -o Colleen.o

Grace: Grace.o
	$(CC) $(LDFLAGS) Grace.o -o Grace

Grace.o: Grace.s
	$(ASM) $(ASMFLAGS) Grace.s -o Grace.o

Sully: Sully.o
	$(CC) $(LDFLAGS) Sully.o -o Sully

Sully.o: Sully.s
	$(ASM) $(ASMFLAGS) Sully.s -o Sully.o

clean:
	rm -f $(OBJECTS)
	rm -f Grace_kid.s
	rm -f Sully_*.s Sully_*.o Sully_[0-9]
	rm -f tmp_*

fclean: clean
	rm -f $(TARGETS)

re: fclean all

.PHONY: all clean fclean re