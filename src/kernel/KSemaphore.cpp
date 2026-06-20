#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    if (*handle == nullptr) return -1;

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    return 0;
}

int KSemaphore::semClose(sem_t *handle) {
    if (MemoryAllocator::memFree(*handle) != 0) return -1;
    *handle = nullptr;
    return 0;
}

int KSemaphore::wait() {
    KThread::lock();
    if (--val < 0) block();
    KThread::unlock();
    return 0;
}

int KSemaphore::signal() {
    KThread::lock();
    if (++val <= 0) unblock();
    KThread::unlock();
    return 0;
}

void KSemaphore::block() {
    if (!blockedHead) {
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
        blockedTail = blockedTail->nextBlocked;
    }
    Scheduler::yield();
}

void KSemaphore::unblock() {
    if (!blockedHead) return;

    Scheduler::put(blockedHead);
    KThread* t = blockedHead;
    blockedHead = blockedHead->nextBlocked;
    t->nextBlocked = nullptr;
}
