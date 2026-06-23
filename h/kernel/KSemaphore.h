#pragma once
#include "KThread.h"
#include "MemoryAllocator.h"
#include "Scheduler.h"
#include "../syscall_c.hpp"

class KSemaphore {
public:
    static int semOpen(sem_t* handle, unsigned init);
    static int semClose(sem_t handle);

    int wait();
    int signal();

    int waitN(unsigned n);
    int signalN(unsigned n);

private:
    void block();
    void unblock();
    int val = 0;
    KThread* blockedHead;
    KThread* blockedTail;
};
