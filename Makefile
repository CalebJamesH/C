CC = gcc
CFLAGS = -Wall -Wextra -std=c11

SRCS = $(shell find src -type f -name "*.c")
OBJS = $(SRCS:src/%.c=build/%.o)
DEPS = $(OBJS:.o=.d)

all: program

program: $(OBJS)
	$(CC) $(OBJS) -o $@

build/%.o: src/%.c
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

-include $(DEPS)

clean:
	rm -rf build program

.PHONY: clean