#include <stdio.h>
#include <unistd.h>

int main(void)
{
    pid_t result = fork();

    if (result == 0) {
        printf("Child:  PID=%d, PPID=%d\n", getpid(), getppid());
    } else {
        sleep(2);
        printf("Parent: PID=%d, child PID=%d\n", getpid(), result);
    }

    return 0;
}
