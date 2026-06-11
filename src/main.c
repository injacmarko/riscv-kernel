#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/syscall_kernel.h"

void main() {
    init_fm();

    asm volatile("la t0, trap_handler");
    asm volatile("csrw stvec, t0");
    asm volatile("addi a0, zero, 0x1");
    asm volatile("addi a1, zero, 2");
    asm volatile("ecall");
    void* r;
    asm volatile("mv %0, a0": "=r" (r));
    __putc((r == HEAP_START_ADDR)+48);
    __putc((fm_head == (void*)((size_t)HEAP_START_ADDR+2*MEM_BLOCK_SIZE))+48);
}