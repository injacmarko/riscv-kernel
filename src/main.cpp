#include "../h/kernel/KThread.h"
#include "../h/kernel/MemoryAllocator.h"
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    __putc('h');
    __putc('i');
    __putc('\n');

    userMain();
}

extern "C" void idle(void*) {
    while (1);
}

extern "C" void main() {
    MemoryAllocator::initMemory();

    thread_t idleThread;
    void* idleStack = MemoryAllocator::allocateStack();
    KThread::threadCreate(&idleThread, &idle, nullptr, idleStack);
    Scheduler::idle = Scheduler::get();

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    asm volatile("csrw stvec, t0");

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);

    // poziv za promenu konteksta
    thread_dispatch();
}