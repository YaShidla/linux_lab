#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <string.h>

#define CHILDREN 5
#define EXCHANGE_FILE "exchange.txt"

/* Дочерний процесс-писатель: три раза пишет строку в текстовый файл */
static void writer(void)
{
    FILE *f = fopen(EXCHANGE_FILE, "w");
    int i;

    if (!f) {
        perror("fopen");
        _exit(1);
    }

    for (i = 1; i <= 3; i++) {
        fprintf(f, "Message %d from writer PID=%d\n", i, getpid());
        fflush(f);
        sleep(1);
    }

    fclose(f);
    printf("[writer PID=%d] wrote 3 messages to %s\n", getpid(), EXCHANGE_FILE);
    fflush(stdout);
    _exit(0);
}

/* Дочерний процесс-читатель: читает файл и выводит его содержимое */
static void reader(void)
{
    FILE *f;
    char line[256];

    sleep(4);

    f = fopen(EXCHANGE_FILE, "r");
    if (!f) {
        perror("fopen");
        _exit(1);
    }

    printf("[reader PID=%d] file content:\n", getpid());
    while (fgets(line, sizeof(line), f))
        fputs(line, stdout);
    fclose(f);

    fflush(stdout);
    _exit(0);
}

int main(void)
{
    pid_t pid;
    int i;

    /* Порождаем пять дочерних процессов в цикле */
    for (i = 0; i < CHILDREN; i++) {
        pid = fork();
        if (pid < 0) {
            perror("fork");
            return 1;
        }

        if (pid == 0) {
            if (i == 0)
                writer();
            if (i == 1)
                reader();
            if (i == 2) {
                char pid_list[64];

                sleep(6);
                printf("[child PID=%d] parent has finished, running ps:\n",
                       getpid());
                /* Показываем процесс init, пользовательский systemd и себя:
                   после завершения родителя PPID потомка изменился */
                snprintf(pid_list, sizeof(pid_list), "%d,1,%d",
                         getpid(), getppid());
                execlp("ps", "ps", "-o", "pid,ppid,stat,comm",
                       "-p", pid_list, NULL);
                perror("execlp");
                _exit(1);
            }

            sleep(1);
            printf("[child %d PID=%d] finished\n", i, getpid());
            fflush(stdout);
            _exit(0);
        }
    }

    /* Родитель работает ровно пять секунд и завершается */
    sleep(5);
    printf("[parent PID=%d] five seconds elapsed, parent exits\n", getpid());

    return 0;
}
