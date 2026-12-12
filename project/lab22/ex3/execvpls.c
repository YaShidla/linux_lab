#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main(void)
{
    pid_t result;
    char *ls_args[] = { "ls", "-l", "/", NULL };

    result = fork();

    if (result == 0) {
        /* Child */
        execvp("ls", ls_args);
        fprintf(stderr, "execvp error\n");
        return 1;
    }

    /* Parent */
    return 0;
}
