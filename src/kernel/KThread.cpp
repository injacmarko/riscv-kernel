#include "../../h/kernel/KThread.h"
#include "../../h/kernel/Scheduler.h"
#include "../../h/kernel/MemoryAllocator.h"

KThread* KThread::running = nullptr;
time_t KThread::timeLeft = 0;

int KThread::lockLevel = 0;

void KThread::wrapper(KThread* t) {
    t->startRoutine(t->arg);
    thread_exit();
}

int KThread::threadExit() {
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;

    running = nullptr;

    Scheduler::yield();
    return 0;
}

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    if (*handle == nullptr) return -1;

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    t->startRoutine = start_routine;
    t->arg = arg;
    t->nextReady = nullptr;

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    asm volatile("mv s2, %0" : : "r"(sstatus));
    asm volatile("mv s3, %0" : : "r" (t));
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    asm volatile("mv %0, s0" : "=r"(t->sp));

    Scheduler::put(t);
    return 0;
}

void KThread::lock() {
    // Maskiranje prekida omogucava atomicnost operacije
    lockLevel++;
    asm volatile("csrci sstatus, 2");
}

void KThread::unlock() {
    if (--lockLevel) asm volatile("csrsi sstatus, 2");
}