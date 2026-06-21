#pragma once
#include "../../lib/hw.h"

class MemoryAllocator {
public:
    static void initMemory();
    static void* memAlloc(size_t size);
    static int memFree(void*);
    // za pretvaranje size u bajtovima u size u blokovima
    static size_t blockify(size_t size);
    // korisna operacija pa je nudim kao vec upakovanu metodu
    static void* allocateStack();

private:
    MemoryAllocator() {};
    struct FreeMem {
        size_t size;
        FreeMem* next;
    };
    static void tryMerge(FreeMem* fm1, FreeMem* fm2);
    static FreeMem* fmHead;
    static const uint64 headerId = 0xDEADDEADDEADDEAD;
};