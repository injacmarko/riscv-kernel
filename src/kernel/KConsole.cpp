#include "../../h/kernel/KConsole.h"

BoundedBuffer* KConsole::in = nullptr;
BoundedBuffer* KConsole::out = nullptr;
sem_t KConsole::rxReady = nullptr;
sem_t KConsole::txReady = nullptr;
unsigned KConsole::consoleWaiting = 0;

void KConsole::init() {
    in = BoundedBuffer::create();
    out = BoundedBuffer::create();

    KSemaphore::semOpen(&rxReady, 0);
    KSemaphore::semOpen(&txReady, 0);
}

void KConsole::putc(char c) {
    consoleWaiting++;
    out->add(c);
    consoleWaiting--;
}

char KConsole::getc() {
    consoleWaiting++;
    char c = in->take();
    consoleWaiting--;
    return c;
}


void KConsole::consolePut(char c) {
    in->add(c);
}

char KConsole::consoleGet() {
    return out->take();
}
