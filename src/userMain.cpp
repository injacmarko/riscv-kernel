#include "../h/syscall_c.h"
#include "../lib/console.h"

void a(void*) {
    for (int i = 0; i < 100000; i++) {
        __putc('a');
        __putc(' ');
    }
}

void b(void*) {
    for (int i = 0; i < 100000; i++) {
        __putc('b');
        __putc(' ');
    }
}

extern "C" void userMain() {
    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    thread_create(&t2, &b, 0);

    __putc('m');
}
