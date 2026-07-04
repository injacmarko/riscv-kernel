#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    if (*handle == nullptr) return -1;

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    s->blockedHead = nullptr;
    s->blockedTail = nullptr;
    return 0;
}

int KSemaphore::semClose(sem_t handle) {
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    *(uint64*)handle = 0xDEAD;
    return 0;
}

int KSemaphore::wait() {
    if (val <= 0) {
        KThread::running->blockedWaiting = 1;
        block();
    }
    else val--;
    return 0;
}

int KSemaphore::signal() {
    val++;
    unblock();
    return 0;
}

int KSemaphore::waitN(unsigned n) {
    if (val < (int)n) {
        KThread::running->blockedWaiting = n;
        block();
    }
    else val -= n;
    return 0;
}

int KSemaphore::signalN(unsigned n) {
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    if (blockedHead == nullptr) {
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
        blockedTail = blockedTail->nextBlocked;
    }
    KThread::running = nullptr;
    Scheduler::yield();
}

void KSemaphore::unblock() {
    KThread* tek = blockedHead;
    KThread* ptek = nullptr;
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
            Scheduler::put(tek);
            if (!ptek) blockedHead = tek->nextBlocked;
            else ptek->nextBlocked = tek->nextBlocked;
            KThread* t = tek;
            tek = tek->nextBlocked;
            t->nextBlocked = nullptr;
            t->blockedWaiting = 0;
            if (!blockedHead) blockedTail = nullptr;
        }
        else {
            ptek = tek;
            tek = tek->nextBlocked;
        }
    }
}
