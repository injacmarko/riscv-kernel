#pragma once
#include "BoundedBuffer.h"

class KConsole {
public:
    static void init();
    static void putc(char c);
    static char getc();
    static void consolePut(char c);
    static char consoleGet();

    static unsigned consoleWaiting;
    static sem_t rxReady, txReady;
private:
    static BoundedBuffer* in;
    static BoundedBuffer* out;
};
