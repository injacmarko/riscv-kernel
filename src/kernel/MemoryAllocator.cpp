#include "../../h/kernel/MemoryAllocator.h"

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    if (size == 0) return 0;
    return (size + 16 + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE; // 16 bajtova dodatnih za header
}

void* MemoryAllocator::allocateStack() {
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    fm->next = nullptr;
    fmHead = fm;
}

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    if (!fm1 || !fm2) return;
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;

    fm1->next = fm2->next;
    fm1->size += fm2->size;
}

void* MemoryAllocator::memAlloc(size_t size) {
    if (size == 0) return nullptr;
    size_t bsize = size*MEM_BLOCK_SIZE;
    FreeMem* fm = fmHead;
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;

    while (fm) {
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
        fm = fm->next;
    }

    if (!best_fit) return nullptr;

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
        if (bf_prev) bf_prev->next = best_fit->next;
        else fmHead = best_fit->next;
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
        remainder->size = diff;
        if (bf_prev) bf_prev->next = remainder;
        else fmHead = remainder;
        remainder->next = best_fit->next;

        tryMerge(bf_prev, remainder);
        tryMerge(remainder, remainder->next);
    }
    *(size_t*)alloc = bsize;
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    alloc = (uint64*)alloc + 1;
    return alloc;
}

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    start = (size_t*)start - 1;
    size_t size = *(size_t*)start;

    FreeMem* fm = fmHead;
    FreeMem* fm_prev = 0;

    while (fm && (size_t)fm < (size_t)start) {
        fm_prev = fm;
        fm = fm->next;
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (fm != nullptr && (size_t)start + size > (size_t)fm)) return -3;

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    else fmHead = new_fm;
    new_fm->next = fm;

    tryMerge(new_fm, fm);
    tryMerge(fm_prev, new_fm);

    return 0;
}