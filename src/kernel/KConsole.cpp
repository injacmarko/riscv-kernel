#include "../../h/kernel/KConsole.h"

BoundedBuffer* KConsole::in = nullptr;
BoundedBuffer* KConsole::out = nullptr;
sem_t KConsole::consoleReady = nullptr;

void KConsole::init() {
    in = BoundedBuffer::create();
    out = BoundedBuffer::create();

    KSemaphore::semOpen(&consoleReady, 0);
}

void KConsole::putc(char c) {
    out->add(c);
}

char KConsole::getc() {
    return in->take();
}


void KConsole::consolePut(char c) {
    in->add(c);
}

char KConsole::consoleGet() {
    return out->take();
}
