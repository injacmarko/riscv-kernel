#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/ABI/memory.h"
#include "userMain.c"

void main() {
    init_fm();

    asm volatile("la t0, trap_handler");
    asm volatile("csrw stvec, t0");
    asm volatile("la t0, userMain");
    asm volatile("csrw sepc, t0");
    uint64 sstatus;
    asm volatile("csrr %0, sstatus" : "=r"(sstatus));
    sstatus &= ~(1 << 8);
    sstatus |= 1 << 5;
    asm volatile("csrw sstatus, %0" : : "r"(sstatus));
    asm volatile("sret");
}