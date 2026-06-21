#include "../h/syscall_c.h"
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    for (int i = 0; i < 20; i++) {
        sem_wait(zReady);
        sem_wait(mutex);
        x = i;
        y = 10;
        __putc('x');
        __putc(x+48);
        __putc('\n');
        sem_signal(mutex);
        sem_signal(xyReady);
        //time_sleep(10);
    }
    sem_signal_n(finished, 2);
}

void b(void*) {
    for (int i = 0; i < 20; i++) {
        sem_wait(xyReady);
        sem_wait(mutex);
        z = x + y;
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
        __putc('\n');
        sem_signal(mutex);
        sem_signal(zReady);
        //time_sleep(10);
    }
    sem_signal_n(finished, 2);
}

extern "C" void userMain() {
    sem_open(&mutex, 1);
    sem_open(&xyReady, 0);
    sem_open(&zReady, 1);
    sem_open(&finished, 0);

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    thread_create(&t2, &b, 0);

    sem_wait_n(finished, 4);
    __putc('f');
    __putc('i');
    __putc('n');
    __putc('\n');

    sem_close(mutex);
    sem_close(xyReady);
    sem_close(zReady);
}
