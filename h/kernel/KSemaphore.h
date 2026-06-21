#pragma once
#include "KThread.h"
#include "MemoryAllocator.h"
#include "Scheduler.h"
#include "../syscall_c.h"

class KSemaphore {
public:
    static int semOpen(sem_t* handle, unsigned init);
    static int semClose(sem_t handle);

    int wait();
    int signal();

    int waitN(unsigned n);
    int signalN(unsigned n);

    int val = 0;

private:
    void block();
    void unblock();
    KThread* blockedHead;
    KThread* blockedTail;
};
