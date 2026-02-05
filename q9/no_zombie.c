#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

int main() {
    int i;
    pid_t pid;
    int status;

    printf("Parent PID: %d\n", getpid());

    for (i = 0; i < 3; i++) {
        pid = fork();

        if (pid == 0) {
            printf("Child %d created with PID: %d\n", i + 1, getpid());
            sleep(2);
            exit(0);
        }
    }

    /* Clean up of terminated child processes */
    while ((pid = wait(&status)) > 0) {
        printf("Parent cleaned up child with PID: %d\n", pid);
    }

    printf("No Zombie, child processes cleaned.\n");
    return 0;
}
