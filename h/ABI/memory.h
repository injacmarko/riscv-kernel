#pragma once
#include "../../lib/hw.h"

typedef struct freemem {
    size_t size;
    struct freemem* next;
} FreeMem;

extern void* fm_head;

void init_memory();

void* sys_mem_alloc(size_t size);

int sys_mem_free(void*);