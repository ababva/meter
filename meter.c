#include <stdio.h>
#include <string.h>
int main(int argc, char **argv) {
    if (argc != 2 || strcmp(argv[1], "--help") == 0) {
        puts("Usage: meter <text>");
        return 0;
    }
    if (strcmp(argv[1], "--diag") == 0) {
        puts("meter 1.0 | mode=diagnostic | units=bytes");
        return 0;
    }
    printf("%zu bytes\n", strlen(argv[1]));
    return 0;
}
