#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

extern char **environ;

int main(void)
{
    pid_t result;

    result = fork();

    if (result == 0) {
        /* Child */
        execle("/bin/ls", "ls", "-l", "/", NULL, environ);
        fprintf(stderr, "execle error\n");
        return 1;
    }

    /* Parent */
    return 0;
}
