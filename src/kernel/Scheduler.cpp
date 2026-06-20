#include "../../h/kernel/Scheduler.h"

KThread* Scheduler::readyHead = nullptr;
KThread* Scheduler::readyTail = nullptr;
uint64 Scheduler::bootSp = 0;

void Scheduler::yield() {
    KThread::lock();
    put(KThread::running);
    KThread::running = get();
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    KThread::unlock();
}

void Scheduler::put(KThread* t) {
    KThread::lock();
    if (t == nullptr) return;
    if (readyHead == nullptr) {
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
        readyTail = t;
    }
    KThread::unlock();
}

KThread *Scheduler::get() {
    KThread::lock();
    if (readyHead == nullptr) {
        KThread::unlock();
        return nullptr;
    }

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    ret->nextReady = nullptr;
    KThread::unlock();
    return ret;
}
