#include "../lib/hw.h"

void int_dispatch() {
    asm volatile("addi sp, sp, -8");
    asm volatile("sd ra, (sp)");
    int a;
    asm volatile("mv %0, a0" : "=r" (a));
    switch (a) {
        case 0x1:
            asm volatile("mv a0, a1");
            asm volatile("call sys_mem_alloc");
            break;
    }
    asm volatile("ld ra, (sp)");
    asm volatile("addi sp, sp, 8");
}