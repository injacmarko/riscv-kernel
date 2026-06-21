#pragma once
#include "KThread.h"

class Scheduler {
public:
    static KThread* get();
    static void put(KThread* t);
    static void yield();
    static uint64 bootSp;

private:
    Scheduler();
    static KThread* readyHead;
    static KThread* readyTail;
};
