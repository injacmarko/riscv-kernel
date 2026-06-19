#pragma once
#include "../../lib/hw.h"
#include "../syscall_c.h"


class KThread {
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static KThread* running;
    static time_t timeLeft;
    uint64 getSp() { return sp; }
    void setSp(uint64 new_sp) {sp = new_sp; }
    friend class Scheduler;

private:
    KThread() {}
    uint64 sp;
    uint64 stackStart;
    void (*startRoutine)(void*);
    void* arg;
    static void wrapper(KThread* t);
    KThread* nextReady;
};