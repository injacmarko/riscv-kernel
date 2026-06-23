#include "../h/kernel/KThread.h"
#include "../h/kernel/MemoryAllocator.h"
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"
#include "kernel/KConsole.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    //char c = getc();
    //putc(c+1);
    //putc(' ');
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
        sem_wait(KConsole::txReady);

        uint8 cstatus = *(uint8*)CONSOLE_STATUS;
        while (cstatus & CONSOLE_TX_STATUS_BIT) {
            *(uint8*)CONSOLE_TX_DATA = KConsole::consoleGet();
            cstatus = *(uint8*)CONSOLE_STATUS;
        }
    }
}

extern "C" void console_reader(void*) {
    while (1) {
        sem_wait(KConsole::rxReady);

        uint8 cstatus = *(uint8*)CONSOLE_STATUS;
        while (cstatus & CONSOLE_RX_STATUS_BIT) {
            KConsole::consolePut(*(uint8*)CONSOLE_RX_DATA);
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

    thread_t consoleWriter, consoleReader;
    KThread::threadCreate(&consoleWriter, &console_writer, nullptr, MemoryAllocator::allocateStack());
    KThread::consoleWriter = (KThread*)consoleWriter;
    KThread::threadCreate(&consoleReader, &console_reader, nullptr, MemoryAllocator::allocateStack());
    KThread::consoleReader = (KThread*)consoleReader;

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    asm volatile("csrw stvec, t0");

    // prelazak u korisnicki rezim
    thread_t t;
    KThread::threadCreate(&t, &user_entry, nullptr, MemoryAllocator::allocateStack());

    // poziv za promenu konteksta
    thread_dispatch();
}