#include "../h/syscall_cpp.hpp"
#include "../h/kernel/KThread.h"

void threadRun(void* arg) {
    Thread* t = (Thread*)arg;
    t->run();
}

void* operator new(size_t size) {
    return mem_alloc(size);
}

void operator delete(void *p) {
    mem_free(p);
}

Thread::Thread(void (*body)(void *), void *arg) {
    this->body = body;
    this->arg = arg;
    myHandle = nullptr;
    thread_create(&myHandle, this->body, this->arg);
}

Thread::Thread() {
    arg = this;
    body = &threadRun;
    myHandle = nullptr;
}

Thread::~Thread() {
    KThread* kt = (KThread*)myHandle;
    kt->finishSignal = true;
}

int Thread::start() {
    return thread_create(&myHandle, body, arg);
}

void Thread::dispatch() {
    thread_dispatch();
}

int Thread::sleep(time_t time) {
    return time_sleep(time);
}

Semaphore::Semaphore(unsigned init) {
    myHandle = nullptr;
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore() {
    sem_close(myHandle);
}

int Semaphore::wait() {
    return sem_wait(myHandle);
}

int Semaphore::signal() {
    return sem_signal(myHandle);
}


PeriodicThread::PeriodicThread(time_t period) {
    this->period = period;
}

void PeriodicThread::terminate() {
    delete this;
}

void PeriodicThread::run() {
    while (1) {
        periodicActivation();
        sleep(period);
    }
}

void Console::putc(char c) {
    ::putc(c);
}

char Console::getc() {
    return ::getc();
}
