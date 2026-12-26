#define _POSIX_C_SOURCE 200809L
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
    int shared = 10; // Demonstrates Copy-on-Write (COW) isolation!
    pid_t pid = fork();
    assert(pid >= 0);

    if (pid == 0) {
        shared = 99; // Writes ONLY to child's copied page
        printf("child: shared=%d (running echo)\n", shared);
        fflush(stdout);
        execlp("echo", "echo", "exec: replaced process image!", (char *)NULL);
        perror("exec failed");
        _exit(127);
    }

    int status = 0;
    waitpid(pid, &status, 0);
    assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
    printf("parent: shared=%d (COW isolated!) exit=%d\n", shared, WEXITSTATUS(status));
    return 0;
}
