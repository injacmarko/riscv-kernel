#include "../h/kernel/KSemaphore.h"
#include "../h/kernel/MemoryAllocator.h"
#include "../h/kernel/KThread.h"
#include "../h/kernel/Scheduler.h"
#include "../lib/hw.h"
#include "../lib/console.h"
#include "kernel/KConsole.h"

struct trap_frame {
    uint64 scause;
    uint64 a0;
    uint64 a1;
    uint64 a2;
    uint64 a3;
    uint64 a4;
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    if (KThread::running) return KThread::running->getSp();
    else return KThread::idle->getSp();
}

extern "C" void set_sp(uint64 new_sp) {
    if (KThread::running) KThread::running->setSp(new_sp);
}

extern "C" void trap_dispatch(trap_frame* tf) {
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;

    if (tf->scause >> 63 == 0) {
        asm volatile("li t0, 0x200");
        asm volatile("csrc sip, t0");
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
        sepc += 4;
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));

        switch (cause) {
            case 9:
            case 8:
                switch (tf->a0) {
                case 0x1:
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
                        break;
                case 0x2:
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
                        break;
                case 0x11:
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, MemoryAllocator::allocateStack());
                        break;
                case 0x12:
                        tf->a0 = KThread::threadExit();
                        break;
                case 0x13:
                        Scheduler::yield();
                        break;
                case 0x21:
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
                        break;
                case 0x22:
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
                        break;
                case 0x23:
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
                        else {
                            KSemaphore* sem = (KSemaphore*)tf->a1;
                            tf->a0 = sem->wait();
                        }
                        break;
                case 0x24:
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
                        else {
                            KSemaphore* sem = (KSemaphore*)tf->a1;
                            tf->a0 = sem->signal();
                        }
                        break;
                case 0x25:
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
                        else {
                            KSemaphore* sem = (KSemaphore*)tf->a1;
                            tf->a0 = sem->waitN(tf->a2);
                        }
                        break;
                case 0x26:
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
                        else {
                            KSemaphore* sem = (KSemaphore*)tf->a1;
                            tf->a0 = sem->signalN(tf->a2);
                        }
                        break;
                case 0x31:
                        tf->a0 = KThread::sleep(tf->a1);
                        break;
                case 0x41:
                case 0x42:
                        break;
                }
                break;
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
                break;
            default:
                __putc('d');
        }
    } else {
        if (cause == 1) {
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
            KThread::tryWake();
        }
        if (cause == 9) {
            asm volatile("li t0, 0x200");
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            if (id == CONSOLE_IRQ) {
                uint8 cstatus = *(uint8*)CONSOLE_STATUS;
                KSemaphore* cr;
                if (cstatus & CONSOLE_TX_STATUS_BIT) {
                    cr = (KSemaphore*)KConsole::txReady;
                    cr->signal();
                }
                else if (cstatus & CONSOLE_RX_STATUS_BIT) {
                    cr = (KSemaphore*)KConsole::rxReady;
                    cr->signal();
                }
            }
            plic_complete(id);
        }
    }
}