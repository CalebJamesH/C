void int_to_string(char charArray[], int integer) {
    int i = 0;

    do {
        charArray[i] = (integer % 10) + '0';

        integer /= 10;

        i++;
    }
    while (integer > 0);

    charArray[i] = '\0';
}

void reverseArray(char charArray[]) {
    
}