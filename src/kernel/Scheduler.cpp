#include "../../h/kernel/Scheduler.h"

KThread* Scheduler::readyHead = nullptr;
KThread* Scheduler::readyTail = nullptr;
uint64 Scheduler::bootSp = 0;

void Scheduler::yield() {
    put(KThread::running);
    if (!(KThread::running = get())) asm volatile("mv t6, %0" : : "r"(bootSp));
    else asm volatile("mv t6, %0" : : "r"(KThread::running->sp));
}

void Scheduler::put(KThread* t) {
    if (t == nullptr) return;
    if (readyHead == nullptr) {
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
        readyTail = t;
    }
}

KThread *Scheduler::get() {
    if (readyHead == nullptr) return nullptr;

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    return ret;
}
