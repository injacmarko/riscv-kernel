#pragma once
#include "KSemaphore.h"
#include "../../lib/hw.h"

const int BUFFER_SIZE = 256;

class BoundedBuffer {
public:
    static BoundedBuffer* create();
    static int destroy(BoundedBuffer* bb);
    void add(uint8 data);
    uint8 take();

    void sysAdd(uint8 data);
    uint8 sysTake();

private:
    BoundedBuffer();
    sem_t mutex, itemAvailable, spaceAvailable;

    uint8 buffer[BUFFER_SIZE];
    int head, tail;
};