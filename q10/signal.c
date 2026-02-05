#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/types.h>
#include <sys/wait.h>

void handle_sigterm(int sig) {
    printf("\nParent received SIGTERM (Signal %d)\n", sig);
    printf("Performing cleanup for SIGTERM...\n");
}

void handle_sigint(int sig) {
    printf("\nParent received SIGINT (Signal %d)\n", sig);
    printf("Exiting gracefully after SIGINT...\n");
    exit(0);
}

int main() {
    pid_t child1, child2;

    signal(SIGTERM, handle_sigterm);
    signal(SIGINT, handle_sigint);

    printf("Parent process started. PID = %d\n", getpid());

    child1 = fork();

    if (child1 == 0) {
        sleep(5);
        printf("Child 1 sending SIGTERM to parent\n");
        kill(getppid(), SIGTERM);
        exit(0);
    }

    child2 = fork();

    if (child2 == 0) {
        sleep(10);
        printf("Child 2 sending SIGINT to parent\n");
        kill(getppid(), SIGINT);
        exit(0);
    }

    /* Parent runs indefinitely */
    while (1) {
        printf("Parent running...\n");
        sleep(2);
    }

    /* Wait for child processes */
    wait(NULL);
    wait(NULL);

    return 0;
}
