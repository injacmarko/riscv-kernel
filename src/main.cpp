#include "../lib/console.h"

void int_dispatch() {
    int a;
    asm volatile("mv a0, %0" : "=r" (a));
    switch (a) {
        case 0x1:
            asm volatile("call mem_alloc");
            break;
    }
}

void main() {
    asm volatile("csrw stvec, %0" : : "r" (int_dispatch));
    asm volatile("addi a0, zero, 0x11");
    asm volatile("ecall");
}