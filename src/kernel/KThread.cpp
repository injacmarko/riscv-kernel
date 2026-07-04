#include "../../h/kernel/KThread.h"
#include "../../h/kernel/Scheduler.h"
#include "../../h/kernel/MemoryAllocator.h"

KThread* KThread::sleepingHead = nullptr;
KThread* KThread::running = nullptr;
KThread* KThread::idle = nullptr;
int KThread::activeThreads = 0;
int KThread::lockLevel = 0;

int KThread::sleep(time_t time) {
    if (time == 0) return -1;
    KThread* tek = sleepingHead;
    KThread* ptek = nullptr;
    while (tek && tek->sleepTime < time) {
        time -= tek->sleepTime;
        ptek = tek;
        tek = tek->nextSleeping;
    }

    if (!ptek) sleepingHead = running;
    else ptek->nextSleeping = running;
    running->nextSleeping = tek;

    running->sleepTime = time;
    if (tek) tek->sleepTime -= time;

    running = nullptr;
    Scheduler::yield();
    return 0;
}

void KThread::tryWake() {
    if (!sleepingHead) return;
    sleepingHead->sleepTime--;
    while (sleepingHead && sleepingHead->sleepTime == 0) {
        KThread* t = sleepingHead;
        sleepingHead = sleepingHead->nextSleeping;
        t->nextSleeping = nullptr;

        Scheduler::put(t);
    }
}

void KThread::wrapper(KThread* t) {
    t->startRoutine(t->arg);
    thread_exit();
}

int KThread::threadExit() {
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;

    running = nullptr;

    Scheduler::yield();
    activeThreads--;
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
    t->nextBlocked = nullptr;
    t->nextSleeping = nullptr;
    t->sleepTime = 0;
    t->finishSignal = false;
    t->blockedWaiting = 0;
    t->timeLeft = DEFAULT_TIME_SLICE;

    // kreiranje novog konteksta
    uint64 sstatus = (1 << 5);

    uint64 sp0 = (uint64)stack_space;
    *(uint64*)(sp0 - 8) = sp0;

    uint64 newSp = sp0 - 256;
    *(uint64*)(newSp + 240) = (uint64)&KThread::wrapper; // sepc na wrapper
    *(uint64*)(newSp + 232) = sstatus; // status u korisnicki rezim
    *(uint64*)(newSp + 8)   = (uint64)t; // arg ovaj objekat niti za wrapper

    t->sp = newSp;

    Scheduler::put(t);
    activeThreads++;
    return 0;
}