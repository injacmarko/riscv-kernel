#pragma once
#include "../../lib/hw.h"
#include "../syscall_c.h"


class KThread {
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static int sleep(time_t time);
    static void tryWake();
    uint64 getSp() { return sp; }
    void setSp(uint64 new_sp) { sp = new_sp; }

    static KThread* sleepingHead;
    static KThread* running;
    static KThread* idle;
    static KThread* console;
    static time_t timeLeft;
    friend class Scheduler;
    friend class KSemaphore;

private:
    KThread() {}
    uint64 sp;
    uint64 stackStart;
    void (*startRoutine)(void*);
    void* arg;
    KThread* nextReady;
    KThread* nextBlocked;
    KThread* nextSleeping;
    unsigned sleepTime;
    unsigned blockedWaiting = 0;

    static void wrapper(KThread* t);
    static int lockLevel;
};