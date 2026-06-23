#pragma once
#include "BoundedBuffer.h"

class KConsole {
public:
    static void init();
    static void putc(char c);
    static char getc();
    static void consolePut(char c);
    static char consoleGet();

    static sem_t consoleReady;
private:
    static BoundedBuffer* in;
    static BoundedBuffer* out;
};
