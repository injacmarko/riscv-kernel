#include "../h/syscall_kernel.h"
#include "../lib/hw.h"
#include "../lib/console.h"

struct trap_frame {
    uint64 a0;
    uint64 a1;
    uint64 a2;
    uint64 a3;
    uint64 a4;
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

void trap_dispatch(struct trap_frame* tf) {
    switch (tf->a0) {
        case 0x1:
            tf->a0 = (uint64)sys_mem_alloc(tf->a1);
            break;
    }

    uint64 sepc;
    asm volatile("csrr %0, sepc" : "=r" (sepc));
    sepc += 4;
    asm volatile("csrw sepc, %0" : : "r" (sepc));
}