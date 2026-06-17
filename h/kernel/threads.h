#pragma once
#include "../../lib/hw.h"

class _thread {
public:
    uint64 sp;
    uint64 stack;

    time_t time_slice;

    void (*start_routine)(void*);
    void* arg;

    _thread* nextS;

    static _thread* running;

    static void wrapper(_thread*);
};
typedef _thread* thread_t;

extern "C" int sys_thread_create(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);