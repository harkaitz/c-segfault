#include <stdio.h>

static int lol(void) {
     return 0;
}

static void f3(void) {
     int *p = (void*)lol;
     *p = 1; /* Segfault */
}
static void f2(void) {
     f3();
}
static void f1(void) {
     f2();
}

int main(int _argc, char *_argv[]) {
     printf("Executing a program with a segfault...\n");
     f1();
}
