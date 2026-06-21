#pragma once
#include "KThread.h"

class Scheduler {
public:
    static KThread* get();
    static void put(KThread* t);
    static void yield();
    static KThread* idle;

private:
    Scheduler();
    static KThread* readyHead;
    static KThread* readyTail;
};
