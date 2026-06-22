#include "../../h/kernel/BoundedBuffer.h"

BoundedBuffer* BoundedBuffer::create() {
    BoundedBuffer* bb = (BoundedBuffer*)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(BoundedBuffer)));

    if (bb) {
        bb->head = 0;
        bb->tail = 0;
        if (KSemaphore::semOpen(&bb->mutex, 1) ||
        KSemaphore::semOpen(&bb->itemAvailable, 0) ||
        KSemaphore::semOpen(&bb->spaceAvailable, BUFFER_SIZE)) {
            MemoryAllocator::memFree(bb);
            bb = nullptr;
        }
    }
    return bb;
}

int BoundedBuffer::destroy(BoundedBuffer* bb) {
    if (!bb) return -1;
    if (KSemaphore::semClose(bb->mutex) || KSemaphore::semClose(bb->itemAvailable) || KSemaphore::semClose(bb->spaceAvailable)) return -3;

    if (MemoryAllocator::memFree(bb)) return -2;
    return 0;
}

void BoundedBuffer::add(uint8 data) {
    sem_wait(spaceAvailable);
    sem_wait(mutex);
    buffer[tail] = data;
    tail = (tail+1)%BUFFER_SIZE;
    sem_signal(mutex);
    sem_signal(itemAvailable);
}

uint8 BoundedBuffer::take() {
    sem_wait(itemAvailable);
    sem_wait(mutex);
    uint8 d = buffer[head];
    head = (head+1)%BUFFER_SIZE;
    sem_signal(mutex);
    sem_signal(spaceAvailable);
    return d;
}

void BoundedBuffer::sysAdd(uint8 data) {
    KSemaphore *ia = (KSemaphore*)itemAvailable, *sa = (KSemaphore*)spaceAvailable, *m = (KSemaphore*)mutex;
    sa->wait();
    m->wait();
    buffer[tail] = data;
    tail = (tail+1)%BUFFER_SIZE;
    m->signal();
    ia->signal();
}

uint8 BoundedBuffer::sysTake() {
    KSemaphore *ia = (KSemaphore*)itemAvailable, *sa = (KSemaphore*)spaceAvailable, *m = (KSemaphore*)mutex;
    ia->wait();
    m->wait();
    uint8 d = buffer[head];
    head = (head+1)%BUFFER_SIZE;
    m->signal();
    sa->signal();
    return d;
}