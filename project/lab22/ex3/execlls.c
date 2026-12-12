#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main(void)
{
    pid_t result;

    result = fork();

    if (result == 0) {
        /* Child */
        execl("/bin/ls", "ls", "-l", "/", NULL);
        fprintf(stderr, "execl error\n");
        return 1;
    }

    /* Parent */
    return 0;
}
