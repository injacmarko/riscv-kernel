#pragma once
#include "../syscall_c.h"

class Scheduler {
public:
    static _thread* get();
    static void put(_thread* t);

private:
    Scheduler();
    static _thread* ready;
};
