#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>

void clrscr() {

    printf("\x1B[2J\x1B[H");
}

int main() {

    clrscr();

    printf("> ");

    return EXIT_SUCCESS;
}
