#include "../h/syscall_kernel.h"
#include "../lib/console.h"

void* fm_head = 0;

void init_fm() {
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    fm_head = fm;
}

void* sys_mem_alloc(size_t size) {
    size_t bsize = size*MEM_BLOCK_SIZE;
    FreeMem* fm = (FreeMem*)fm_head;
    FreeMem* fm_prev = 0;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    FreeMem* best_fit = 0;
    FreeMem* bf_prev = 0;
    while (fm) {
        if (fm->size - bsize < diff && fm->size >= bsize) {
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
        remainder->next = best_fit->next;
        if (bf_prev) bf_prev->next = remainder;
        else fm_head = remainder;
    }
    return alloc;
}