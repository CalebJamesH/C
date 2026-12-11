CC = gcc
CFLAGS = -Wall -Wextra -std=c11

program: build/main.o build/length/length.o build/print/print.o build/converter/converter.o
	$(CC) $(CFLAGS) build/main.o build/length/length.o build/print/print.o build/converter/converter.o -o program

build/main.o: main.c length/length.h print/print.h
	mkdir -p build && $(CC) $(CFLAGS) -c main.c -o build/main.o

build/length/length.o: length/length.c length/length.h
	mkdir -p build/length/ && $(CC) $(CFLAGS) -c length/length.c -o build/length/length.o

build/print/print.o: print/print.c print/print.h
	mkdir -p build/print/ && $(CC) $(CFLAGS) -c print/print.c -o build/print/print.o

build/converter/converter.o: converter/converter.c converter/converter.h
	mkdir -p build/converter/ && $(CC) $(CFLAGS) -c converter/converter.c -o build/converter/converter.o

clean:
	rm -rf build program

.PHONY: clean