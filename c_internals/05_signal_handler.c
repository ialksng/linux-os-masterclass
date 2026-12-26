#define _POSIX_C_SOURCE 200809L
#include <assert.h>
#include <signal.h>
#include <stdio.h>
#include <unistd.h>

static volatile sig_atomic_t got_sig = 0;

static void on_sig(int sig) {
    (void)sig;
    got_sig = 1; // Async-signal-safe: only touch volatile sig_atomic_t!
}

int main(void) {
    struct sigaction sa = {0};
    sa.sa_handler = on_sig;
    assert(sigaction(SIGUSR1, &sa, NULL) == 0);
    assert(raise(SIGUSR1) == 0);
    assert(got_sig == 1);
    printf("SIGUSR1 caught safely! flag=%d\n", (int)got_sig);
    return 0;
}
