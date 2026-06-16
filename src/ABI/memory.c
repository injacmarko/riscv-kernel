#include "../../h/ABI/memory.h"
#include "../../lib/console.h"

void* fm_head = 0;

void init_memory() {
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    fm_head = fm;
}

void try_merge(FreeMem* fm1, FreeMem* fm2) {
    if (!fm1 || !fm2) return;
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;

    fm1->next = fm2->next;
    fm1->size += fm2->size;
}

void* sys_mem_alloc(size_t size) {
    if (size == 0) return 0;
    size_t bsize = size*MEM_BLOCK_SIZE;
    FreeMem* fm = (FreeMem*)fm_head;
    FreeMem* fm_prev = 0;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    FreeMem* best_fit = 0;
    FreeMem* bf_prev = 0;
    while (fm) {
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
        fm = fm->next;
    }

    if (!best_fit) return 0;

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
        if (bf_prev) bf_prev->next = best_fit->next;
        else fm_head = best_fit->next;
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
        remainder->size = diff;
        if (bf_prev) bf_prev->next = remainder;
        else fm_head = remainder;
        remainder->next = best_fit->next;

        try_merge(bf_prev, remainder);
        try_merge(remainder, remainder->next);
    }
    *(size_t*)alloc = bsize;
    alloc = (size_t*)alloc + 1;
    return alloc;
}

int sys_mem_free(void* start) {
    if (!start) return -1;
    start = (size_t*)start - 1;
    size_t size = *(size_t*)start;

    FreeMem* fm = (FreeMem*)fm_head;
    FreeMem* fm_prev = 0;

    while (fm && (size_t)fm < (size_t)start) {
        fm_prev = fm;
        fm = fm->next;
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    else fm_head = new_fm;
    new_fm->next = fm;

    try_merge(fm_prev, new_fm);
    try_merge(new_fm, fm);

    return 0;
}