#include "../converter/converter.h"
#include "../length/length.h"

int print_string(const char *text) {
    int length = 0;

    for (unsigned long i = 0; text[i] != '\0'; i++) {
        length++;
    }

    int code = 1;

    __asm__ volatile (
        "syscall"
        : "+a"(code)
        : "D"(1), "S"(text), "d"(length)
        : "rcx", "r11", "memory"
    );

    __asm__ volatile (
        "syscall"
        :
        : "a"(1), "D"(1), "S"("\n"), "d"(1)
        : "rcx", "r11", "memory"
    );

    return code;
}

void print_int(const int integer) {
    int length = get_int_length(integer);

    char charArray[length + 1];

    int_to_string(charArray, integer);

    print_string(charArray);
}