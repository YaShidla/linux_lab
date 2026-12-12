#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void)
{
    int status;

    /* Запускаем внешнюю программу-календарь через командную оболочку */
    status = system("zenity --calendar &");
    printf("system() returned %d\n", status);

    sleep(2);
    return 0;
}
