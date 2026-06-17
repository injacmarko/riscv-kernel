#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/kernel/MemoryAllocator.h"

extern "C" void main() {
    MemoryAllocator::initMemory();

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    asm volatile("csrw stvec, t0");

    // prelazenje u korisnicki rezim
    asm volatile("la t0, userMain");
    asm volatile("csrw sepc, t0");

    uint64 sstatus;
    asm volatile("csrr %0, sstatus" : "=r"(sstatus));
    sstatus &= ~(1 << 8);
    sstatus |= 1 << 5;
    asm volatile("csrw sstatus, %0" : : "r"(sstatus));

    asm volatile("ld ra, 8(sp)");

    asm volatile("sret");
}

extern "C" void userMain() {
    __putc('h');
    __putc('i');
    __putc('\n');
}