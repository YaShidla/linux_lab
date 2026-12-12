#include <stdio.h>

// Это комментарий.

#define STRING "This is a test"
#define COUNT (5)

int main(void)
{
    int i;

    // Это ещё один комментарий.
    for (i = 0; i < COUNT; i++) {
        puts(STRING);
    }

    return 0;
}
