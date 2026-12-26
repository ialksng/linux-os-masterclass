#define _POSIX_C_SOURCE 200809L
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <unistd.h>

int main(void) {
    char dir[] = "/tmp/vfs_demo_XXXXXX";
    assert(mkdtemp(dir) != NULL);
    char orig[128], hard[128], sym[128];
    snprintf(orig, sizeof(orig), "%s/a.txt", dir);
    snprintf(hard, sizeof(hard), "%s/hard.txt", dir);
    snprintf(sym, sizeof(sym), "%s/sym.txt", dir);

    FILE *fp = fopen(orig, "w"); assert(fp);
    fputs("Hello Linux VFS!\n", fp); fclose(fp);
    assert(link(orig, hard) == 0);
    assert(symlink(orig, sym) == 0);

    struct stat sa, sh, sl;
    assert(stat(orig, &sa) == 0 && stat(hard, &sh) == 0 && lstat(sym, &sl) == 0);
    assert(sa.st_ino == sh.st_ino && sa.st_nlink == 2);
    assert(sl.st_ino != sa.st_ino && S_ISLNK(sl.st_mode));
    printf("sameInode(hard)=1 nlink=%lu symDistinct=1\n", (unsigned long)sa.st_nlink);

    unlink(sym); unlink(hard); unlink(orig); rmdir(dir);
    return 0;
}
