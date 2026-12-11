int get_str_length(const char *text) {
    int length = 0;

    for (unsigned long i = 0; text[i] != '\0'; i++) {
        length++;
    }

    return length;
}

int get_int_length(int integer) {
    int intLength = 0;
    
    while (integer > 0) {
        intLength++;

        integer = integer / 10;
    }

    return intLength;
}
