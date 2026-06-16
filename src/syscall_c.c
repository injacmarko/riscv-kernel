#include "../h/syscall_c.h"

uint64 syscall(uint64 a0, uint64 a1, uint64 a2, uint64 a3, uint64 a4, uint64 a5, uint64 a6, uint64 a7) {
    asm volatile("ecall");
    uint64 ret;
    asm volatile("mv %0, a0" : "=r"(ret));

    return ret;
}

void* mem_alloc(size_t size) {
    size += 8; // dodaje se 8 bajtova za header
    size_t mbsize = (size % MEM_BLOCK_SIZE == 0) ? size / MEM_BLOCK_SIZE : size / MEM_BLOCK_SIZE + 1;

    return (void*)syscall(1, mbsize, 0, 0, 0, 0, 0, 0);
}

int mem_free(void* start) {
    return (int)syscall(2, (uint64)start, 0, 0, 0, 0, 0, 0);
}