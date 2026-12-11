CC = gcc
CFLAGS = -Wall -Wextra -std=c11

program: main.o length/length.o print/print.o converter/converter.o
	$(CC) $(CFLAGS) main.o length/length.o print/print.o converter/converter.o -o program

main.o: main.c length/length.h print/print.h
	$(CC) $(CFLAGS) -c main.c -o main.o

length/length.o: length/length.c length/length.h
	$(CC) $(CFLAGS) -c length/length.c -o length/length.o

print/print.o: print/print.c print/print.h
	$(CC) $(CFLAGS) -c print/print.c -o print/print.o

converter/converter.o: converter/converter.c converter/converter.h
	$(CC) $(CFLAGS) -c converter/converter.c -o converter/converter.o

clean:
	rm -f main.o length/*.o print/*.o program

.PHONY: clean