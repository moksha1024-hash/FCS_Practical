/* Practical 5 (B): exec_demo.c - replacing the process image using execlp() */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        execlp("ls", "ls", "-l", NULL);
        perror("execlp failed");   /* runs only if execlp fails */
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child spawned. Parent continuing execution...\n");
    }
    return 0;
}
