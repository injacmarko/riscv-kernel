#include "../h/syscall_c.hpp"
#include "../h/kernel/MemoryAllocator.h"
#include "kernel/KConsole.h"

extern "C" uint64 syscall(uint64 a0, uint64 a1 = 0, uint64 a2 = 0, uint64 a3 = 0, uint64 a4 = 0, uint64 a5 = 0, uint64 a6 = 0, uint64 a7 = 0) {
    asm volatile("ecall");
    return a0;
}

void* mem_alloc(size_t size) {
    return (void*)syscall(0x1, MemoryAllocator::blockify(size));
}

int mem_free(void* start) {
    return (int)syscall(0x2, (uint64)start);
}

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg);
}

int thread_exit() {
    return (int)syscall(0x12);
}

void thread_dispatch() {
    syscall(0x13);
}

int sem_open(sem_t *handle, unsigned init) {
    return (int)syscall(0x21, (uint64)handle, (uint64)init);
}

int sem_close(sem_t handle) {
    return (int)syscall(0x22, (uint64)handle);
}

int sem_wait(sem_t id) {
    return (int)syscall(0x23, (uint64)id);
}

int sem_signal(sem_t id) {
    return (int)syscall(0x24, (uint64)id);
}

int sem_wait_n(sem_t id, unsigned n) {
    return (int)syscall(0x25, (uint64)id, (uint64)n);
}

int sem_signal_n(sem_t id, unsigned n) {
    return (int)syscall(0x26, (uint64)id, (uint64)n);
}

int time_sleep(time_t time) {
    return (int)syscall(0x31, time);
}

char getc() {
    char c = KConsole::getc();
    syscall(0x41);
    return c;
}

void putc(char c) {
    KConsole::putc(c);
    syscall(0x42);
}
