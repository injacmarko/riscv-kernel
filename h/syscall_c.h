#pragma once
#include "../lib/hw.h"

extern "C" void* mem_alloc(size_t size);

extern "C" int mem_free(void*);

class _thread;
typedef _thread* thread_t;

extern "C" int thread_create(thread_t* handle, void(*start_routine)(void*), void* arg);

extern "C" int thread_exit();

extern "C" void thread_dispatch();

class _sem;
typedef _sem* sem_t;

extern "C" int sem_open(sem_t* handle, unsigned init);