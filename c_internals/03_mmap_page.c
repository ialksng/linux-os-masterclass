#define _DEFAULT_SOURCE
#include <assert.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

int main(void) {
    long page = sysconf(_SC_PAGESIZE);
    assert(page > 0);

    // Map 1 anonymous read-write virtual page directly from the kernel
    int *mem = mmap(NULL, (size_t)page, PROT_READ | PROT_WRITE,
                    MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    assert(mem != MAP_FAILED);

    mem[0] = 2026; // First write triggers a minor page fault -> allocates RAM frame
    mem[1] = 42;
    assert(mem[0] == 2026 && mem[1] == 42);
    printf("pageSize=%ldB mapped[0]=%d mapped[1]=%d\n", page, mem[0], mem[1]);

    assert(munmap(mem, (size_t)page) == 0);
    return 0;
}
