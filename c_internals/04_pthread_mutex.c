#include <assert.h>
#include <pthread.h>
#include <stdio.h>

static long counter = 0;
static pthread_mutex_t mtx = PTHREAD_MUTEX_INITIALIZER;

static void *worker(void *arg) {
    (void)arg;
    for (int i = 0; i < 100000; ++i) {
        pthread_mutex_lock(&mtx);
        ++counter; // Critical section — protected against data race!
        pthread_mutex_unlock(&mtx);
    }
    return NULL;
}

int main(void) {
    pthread_t t1, t2;
    assert(pthread_create(&t1, NULL, worker, NULL) == 0);
    assert(pthread_create(&t2, NULL, worker, NULL) == 0);
    pthread_join(t1, NULL);
    pthread_join(t2, NULL);
    assert(counter == 200000L);
    printf("threads=2 expected=200000 actual=%ld (race-free!)\n", counter);
    return 0;
}
