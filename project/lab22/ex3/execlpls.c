#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main(void)
{
    pid_t result;

    result = fork();

    if (result == 0) {
        /* Child */
        execlp("ls", "ls", "-l", "/", NULL);
        fprintf(stderr, "execlp error\n");
        return 1;
    }

    /* Parent */
    return 0;
}
