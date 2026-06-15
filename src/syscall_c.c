#include "../h/syscall_c.h"

void* mem_alloc(size_t size) {
    size += 8; // dodaje se 8 bajtova za header
    size /= MEM_BLOCK_SIZE;

    asm volatile("li a0, 1");
    asm volatile("mv a1, %0" : : "r"(size));
    asm volatile("ecall");
    void* ret;
    asm volatile("mv %0, a0" : "=r"(ret));

    return ret;
}

int mem_free(void* start) {
    asm volatile("li a0, 2");
    asm volatile("mv a1, %0" : : "r"(start));
    asm volatile("ecall");
    int ret;
    asm volatile("mv %0, a0" : "=r"(ret));

    return ret;
}