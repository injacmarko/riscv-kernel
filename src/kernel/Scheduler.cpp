#include "../../h/kernel/Scheduler.h"

KThread* Scheduler::readyHead = nullptr;
KThread* Scheduler::readyTail = nullptr;

void Scheduler::put(KThread* t) {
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
