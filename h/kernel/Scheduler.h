#pragma once
#include "KThread.h"

class Scheduler {
public:
    static KThread* get();
    static void put(KThread* t);

private:
    Scheduler();
    static KThread* readyHead;
    static KThread* readyTail;
};
