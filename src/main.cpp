#include "../h/kernel/KThread.h"
#include "../h/kernel/MemoryAllocator.h"
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"
#include "kernel/KConsole.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    putc('h');
    putc('i');
    putc('\n');

    userMain();
}

extern "C" void idle(void*) {
    while (1);
}

extern "C" void console_writer(void*) {
    while (1) {
        sem_wait(KConsole::consoleReady);

        uint8 cstatus = *(uint8*)CONSOLE_STATUS;
        while (cstatus & CONSOLE_RX_STATUS_BIT) {
            *(uint8*)CONSOLE_RX_DATA = KConsole::out->take();
            cstatus = *(uint8*)CONSOLE_STATUS;
        }

        while (cstatus & CONSOLE_TX_STATUS_BIT) {
            KConsole::in->add(*(uint8*)CONSOLE_TX_DATA);
            cstatus = *(uint8*)CONSOLE_STATUS;
        }
    }
}

extern "C" void main() {
    MemoryAllocator::initMemory();
    KConsole::init();

    thread_t idleThread;
    KThread::threadCreate(&idleThread, &idle, nullptr, MemoryAllocator::allocateStack());
    KThread::idle = Scheduler::get();

    thread_t consoleThread;
    KThread::threadCreate(&consoleThread, &console_writer, nullptr, MemoryAllocator::allocateStack());
    KThread::console = (KThread*)consoleThread;
    asm volatile("mv t0, %0" : : "r"(KThread::console->getSp()));
    asm volatile("li t1, 0x100");
    asm volatile("sd t1, 232(t0)");

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    asm volatile("csrw stvec, t0");

    // prelazak u korisnicki rezim
    thread_t t;
    KThread::threadCreate(&t, &user_entry, nullptr, MemoryAllocator::allocateStack());

    // poziv za promenu konteksta
    thread_dispatch();
}