#include "../../h/kernel/Scheduler.h"

#include "kernel/KConsole.h"

KThread* Scheduler::readyHead = nullptr;
KThread* Scheduler::readyTail = nullptr;

void Scheduler::yield() {
    if (KThread::running != KThread::idle) put(KThread::running);
    KThread::running = get();
    if ((!KThread::running && !KConsole::consoleWaiting) || ((KThread::running == KThread::consoleReader || KThread::running == KThread::consoleWriter) && !readyHead && !KConsole::consoleWaiting)) {
        if (!KThread::sleepingHead) {
            asm volatile("li t0, 0x100000\n"
                         "li t1, 0x5555\n"
                         "sw t1, (t0)");
        }
        else KThread::running = KThread::idle;
    }
    KThread::timeLeft = DEFAULT_TIME_SLICE;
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
    ret->nextReady = nullptr;
    return ret;
}
