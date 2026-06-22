#pragma once
#include "BoundedBuffer.h"

class KConsole {
public:
    static void init();
    static void putc(char c);
    static char getc();

    static sem_t consoleReady;
    static BoundedBuffer* in;
    static BoundedBuffer* out;
};
