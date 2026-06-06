#include "syscall_kernel.c"
#include "../lib/console.h"

void int_dispatch() {
    int a;
    asm volatile("mv %0, a0" : "=r" (a));
    switch (a) {
        case 0x1:
            a = 0x1;
            size_t size;
            asm volatile("mv %0, a1" : "=r" (size));
            sys_mem_alloc(size);
            break;
    }
}

void main() {
    asm volatile("la t0, int_handler");
    asm volatile("csrw stvec, t0");
    asm volatile("addi a0, zero, 0x1");
    asm volatile("ecall");
    void* r;
    asm volatile("mv %0, a0" : "=r" (r));
    __putc((uint64)r+48);
}