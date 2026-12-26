#define _POSIX_C_SOURCE 200809L
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
    int fds[2]; // fds[0] = read end, fds[1] = write end
    assert(pipe(fds) == 0);

    pid_t pid = fork();
    assert(pid >= 0);

    if (pid == 0) {
        close(fds[1]); // Child only reads
        char buf[64] = {0};
        ssize_t n = read(fds[0], buf, sizeof(buf) - 1);
        assert(n > 0);
        printf("child received (%zd bytes): %s\n", n, buf);
        close(fds[0]);
        return 0;
    }

    close(fds[0]); // Parent only writes
    const char *msg = "hello via kernel pipe!";
    assert(write(fds[1], msg, strlen(msg)) == (ssize_t)strlen(msg));
    close(fds[1]); // Triggers EOF on reader!
    waitpid(pid, NULL, 0);
    printf("parent: sent & closed pipe cleanly\n");
    return 0;
}
