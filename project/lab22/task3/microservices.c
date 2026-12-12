#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

extern char **environ;

int main(void)
{
    pid_t pid;
    char *browser_args[]  = { "firefox", "https://www.bsuir.by", NULL };
    char *files_args[]    = { "nautilus",
                              "/home/beablodd/Desktop/lab22", NULL };

    /* Календарь: execlp ищет программу по переменной PATH */
    pid = fork();
    if (pid == 0) {
        execlp("zenity", "zenity", "--calendar", NULL);
        perror("execlp zenity");
        return 1;
    }
    printf("calendar      (execlp) PID=%d\n", pid);

    /* Браузер: execvp ищет программу по переменной PATH */
    pid = fork();
    if (pid == 0) {
        execvp("firefox", browser_args);
        perror("execvp firefox");
        return 1;
    }
    printf("browser       (execvp) PID=%d\n", pid);

    /* Проводник: execve получает полный путь */
    pid = fork();
    if (pid == 0) {
        execve("/usr/bin/nautilus", files_args, environ);
        perror("execve nautilus");
        return 1;
    }
    printf("file manager  (execve) PID=%d\n", pid);

    /* Текстовый редактор: execl с полным путём */
    pid = fork();
    if (pid == 0) {
        execl("/usr/bin/gnome-text-editor", "gnome-text-editor",
              "/home/beablodd/Desktop/lab22/task3/notes.txt", NULL);
        perror("execl editor");
        return 1;
    }
    printf("text editor   (execl)  PID=%d\n", pid);

    printf("microservices launched, parent PID=%d\n", getpid());
    return 0;
}
