#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

extern char **environ;

int main(void)
{
    pid_t pid;
    char *browser_args[] = { "firefox", "https://www.bsuir.by", NULL };
    char *editor_args[]  = { "gnome-text-editor",
                             "/home/beablodd/Desktop/lab22/task2/notes.txt", NULL };
    char *files_args[]   = { "nautilus",
                             "/home/beablodd/Desktop/lab22", NULL };

    /* Браузер */
    pid = fork();
    if (pid == 0) {
        execve("/usr/bin/firefox", browser_args, environ);
        fprintf(stderr, "firefox execve error\n");
        return 1;
    }
    printf("firefox         started, PID=%d\n", pid);

    /* Текстовый редактор */
    pid = fork();
    if (pid == 0) {
        execve("/usr/bin/gnome-text-editor", editor_args, environ);
        fprintf(stderr, "editor execve error\n");
        return 1;
    }
    printf("text editor     started, PID=%d\n", pid);

    /* Проводник */
    pid = fork();
    if (pid == 0) {
        execve("/usr/bin/nautilus", files_args, environ);
        fprintf(stderr, "nautilus execve error\n");
        return 1;
    }
    printf("file manager    started, PID=%d\n", pid);

    printf("parent PID=%d finished, children keep working\n", getpid());
    return 0;
}
