#pragma once
#include "../../lib/hw.h"

class MemoryAllocator {
public:
    static void initMemory();
    static void* memAlloc(size_t size);
    static int memFree(void*);
    static size_t blockify(size_t size);
    static void* allocateStack();

private:
    MemoryAllocator() {};
    typedef struct freemem {
        size_t size;
        struct freemem* next;
    } FreeMem;
    static void tryMerge(FreeMem* fm1, FreeMem* fm2);
    static FreeMem* fmHead;
};