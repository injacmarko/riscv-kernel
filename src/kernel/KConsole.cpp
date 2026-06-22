#include "../../h/kernel/KConsole.h"

BoundedBuffer* KConsole::in = nullptr;
BoundedBuffer* KConsole::out = nullptr;

void KConsole::init() {
    in = BoundedBuffer::create();
    out = BoundedBuffer::create();
}

void KConsole::putc(char c) {
    out->add(c);
}

char KConsole::getc() {
    return in->take();
}
