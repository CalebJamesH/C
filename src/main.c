#include "./print/print.h"
#include "./length/length.h"

int main() {
    char string[] = "This is using print_string";

    print_string(string);

    int length = get_str_length(string);

    print_int(length);

    return 0;
}
