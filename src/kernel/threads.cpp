#include "../../h/kernel/threads.h"
#include "../../h/kernel/Scheduler.h"
#include "../../h/kernel/MemoryAllocator.h"

void _thread::wrapper(_thread *) {

}

int sys_thread_create(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    size_t size = (sizeof(_thread) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    (*handle) = (thread_t)MemoryAllocator::memAlloc(size);

    (*handle)->sp = (uint64)stack_space;
    (*handle)->stack = (uint64)stack_space - (uint64)DEFAULT_STACK_SIZE + 1;
    (*handle)->start_routine = start_routine;
    (*handle)->arg = arg;
    (*handle)->time_slice = DEFAULT_TIME_SLICE;

    asm volatile("mv s0, %0" : : "r" ((*handle)->sp));
    asm volatile("mv s1, %0" : : "r" (&(_thread::wrapper)));
    asm volatile("mv s2, %0" : : "r" (*handle));
    asm volatile("addi s0, s0, 16");
    asm volatile("sd s1, (s0)");
    asm volatile("sd s2, 8(s0)");

    //Scheduler::put(*handle);
    return 0;
}
