#include "../../h/kernel/BoundedBuffer.h"

BoundedBuffer* BoundedBuffer::create() {
    BoundedBuffer* bb = (BoundedBuffer*)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(BoundedBuffer)));

    if (bb) {
        bb->head = 0;
        bb->tail = 0;
        if (KSemaphore::semOpen((sem_t*)&bb->mutex, 1) ||
        KSemaphore::semOpen((sem_t*)&bb->itemAvailable, 0) ||
        KSemaphore::semOpen((sem_t*)&bb->spaceAvailable, BUFFER_SIZE)) {
            MemoryAllocator::memFree(bb);
            bb = nullptr;
        }
    }
    return bb;
}

int BoundedBuffer::destroy(BoundedBuffer* bb) {
    if (!bb) return -1;
    if (KSemaphore::semClose((sem_t)bb->mutex) || KSemaphore::semClose((sem_t)bb->itemAvailable) || KSemaphore::semClose((sem_t)bb->spaceAvailable)) return -3;

    if (MemoryAllocator::memFree(bb)) return -2;
    return 0;
}

void BoundedBuffer::add(uint8 data) {
    spaceAvailable->wait();
    mutex->wait();
    buffer[tail] = data;
    tail = (tail+1)%BUFFER_SIZE;
    mutex->signal();
    itemAvailable->signal();
}

uint8 BoundedBuffer::take() {
    itemAvailable->wait();
    mutex->wait();
    uint8 d = buffer[head];
    head = (head+1)%BUFFER_SIZE;
    mutex->signal();
    spaceAvailable->signal();
    return d;
}
