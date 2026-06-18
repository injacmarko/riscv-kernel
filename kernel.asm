
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00004117          	auipc	sp,0x4
    80000004:	6a813103          	ld	sp,1704(sp) # 800046a8 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	28d010ef          	jal	ra,80001aa8 <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <trap_handler>:
.globl trap_handler
.globl trap_dispatch

trap_handler:
    #save context
    sd sp, -8(sp)
    80001000:	fe213c23          	sd	sp,-8(sp)
    addi sp, sp, -256
    80001004:	f0010113          	addi	sp,sp,-256
    sd ra, 224(sp)
    80001008:	0e113023          	sd	ra,224(sp)
    sd s11, 216(sp)
    8000100c:	0db13c23          	sd	s11,216(sp)
    sd s10, 208(sp)
    80001010:	0da13823          	sd	s10,208(sp)
    sd s9, 200(sp)
    80001014:	0d913423          	sd	s9,200(sp)
    sd s8, 192(sp)
    80001018:	0d813023          	sd	s8,192(sp)
    sd s7, 184(sp)
    8000101c:	0b713c23          	sd	s7,184(sp)
    sd s6, 176(sp)
    80001020:	0b613823          	sd	s6,176(sp)
    sd s5, 168(sp)
    80001024:	0b513423          	sd	s5,168(sp)
    sd s4, 160(sp)
    80001028:	0b413023          	sd	s4,160(sp)
    sd s3, 152(sp)
    8000102c:	09313c23          	sd	s3,152(sp)
    sd s2, 144(sp)
    80001030:	09213823          	sd	s2,144(sp)
    sd s1, 136(sp)
    80001034:	08913423          	sd	s1,136(sp)
    sd s0, 128(sp)
    80001038:	08813023          	sd	s0,128(sp)
    sd t6, 120(sp)
    8000103c:	07f13c23          	sd	t6,120(sp)
    sd t5, 112(sp)
    80001040:	07e13823          	sd	t5,112(sp)
    sd t4, 104(sp)
    80001044:	07d13423          	sd	t4,104(sp)
    sd t3, 96(sp)
    80001048:	07c13023          	sd	t3,96(sp)
    sd t2, 88(sp)
    8000104c:	04713c23          	sd	t2,88(sp)
    sd t1, 80(sp)
    80001050:	04613823          	sd	t1,80(sp)
    sd t0, 72(sp)
    80001054:	04513423          	sd	t0,72(sp)
    sd a7, 64(sp)
    80001058:	05113023          	sd	a7,64(sp)
    sd a6, 56(sp)
    8000105c:	03013c23          	sd	a6,56(sp)
    sd a5, 48(sp)
    80001060:	02f13823          	sd	a5,48(sp)
    sd a4, 40(sp)
    80001064:	02e13423          	sd	a4,40(sp)
    sd a3, 32(sp)
    80001068:	02d13023          	sd	a3,32(sp)
    sd a2, 24(sp)
    8000106c:	00c13c23          	sd	a2,24(sp)
    sd a1, 16(sp)
    80001070:	00b13823          	sd	a1,16(sp)
    sd a0, 8(sp)
    80001074:	00a13423          	sd	a0,8(sp)
    csrr t0, scause
    80001078:	142022f3          	csrr	t0,scause
    csrr t1, sepc
    8000107c:	14102373          	csrr	t1,sepc
    csrr t2, sstatus
    80001080:	100023f3          	csrr	t2,sstatus
    sd t0, (sp)
    80001084:	00513023          	sd	t0,0(sp)
    sd t1, 240(sp)
    80001088:	0e613823          	sd	t1,240(sp)
    sd t2, 232(sp)
    8000108c:	0e713423          	sd	t2,232(sp)

    #azuriraj sp u trenutnoj niti
    mv a0, sp
    80001090:	00010513          	mv	a0,sp
    call set_sp
    80001094:	075000ef          	jal	ra,80001908 <set_sp>

    call trap_dispatch
    80001098:	09d000ef          	jal	ra,80001934 <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	045000ef          	jal	ra,800018e0 <get_sp>
    mv sp, a0
    800010a0:	00050113          	mv	sp,a0

    #load context
    ld t1, 240(sp)
    800010a4:	0f013303          	ld	t1,240(sp)
    ld t2, 232(sp)
    800010a8:	0e813383          	ld	t2,232(sp)
    csrw sstatus, t2
    800010ac:	10039073          	csrw	sstatus,t2
    csrw sepc, t1
    800010b0:	14131073          	csrw	sepc,t1
    ld ra, 224(sp)
    800010b4:	0e013083          	ld	ra,224(sp)
    ld s11, 216(sp)
    800010b8:	0d813d83          	ld	s11,216(sp)
    ld s10, 208(sp)
    800010bc:	0d013d03          	ld	s10,208(sp)
    ld s9, 200(sp)
    800010c0:	0c813c83          	ld	s9,200(sp)
    ld s8, 192(sp)
    800010c4:	0c013c03          	ld	s8,192(sp)
    ld s7, 184(sp)
    800010c8:	0b813b83          	ld	s7,184(sp)
    ld s6, 176(sp)
    800010cc:	0b013b03          	ld	s6,176(sp)
    ld s5, 168(sp)
    800010d0:	0a813a83          	ld	s5,168(sp)
    ld s4, 160(sp)
    800010d4:	0a013a03          	ld	s4,160(sp)
    ld s3, 152(sp)
    800010d8:	09813983          	ld	s3,152(sp)
    ld s2, 144(sp)
    800010dc:	09013903          	ld	s2,144(sp)
    ld s1, 136(sp)
    800010e0:	08813483          	ld	s1,136(sp)
    ld s0, 128(sp)
    800010e4:	08013403          	ld	s0,128(sp)
    ld t6, 120(sp)
    800010e8:	07813f83          	ld	t6,120(sp)
    ld t5, 112(sp)
    800010ec:	07013f03          	ld	t5,112(sp)
    ld t4, 104(sp)
    800010f0:	06813e83          	ld	t4,104(sp)
    ld t3, 96(sp)
    800010f4:	06013e03          	ld	t3,96(sp)
    ld t2, 88(sp)
    800010f8:	05813383          	ld	t2,88(sp)
    ld t1, 80(sp)
    800010fc:	05013303          	ld	t1,80(sp)
    ld t0, 72(sp)
    80001100:	04813283          	ld	t0,72(sp)
    ld a7, 64(sp)
    80001104:	04013883          	ld	a7,64(sp)
    ld a6, 56(sp)
    80001108:	03813803          	ld	a6,56(sp)
    ld a5, 48(sp)
    8000110c:	03013783          	ld	a5,48(sp)
    ld a4, 40(sp)
    80001110:	02813703          	ld	a4,40(sp)
    ld a3, 32(sp)
    80001114:	02013683          	ld	a3,32(sp)
    ld a2, 24(sp)
    80001118:	01813603          	ld	a2,24(sp)
    ld a1, 16(sp)
    8000111c:	01013583          	ld	a1,16(sp)
    ld a0, 8(sp)
    80001120:	00813503          	ld	a0,8(sp)
    addi sp, sp, 256
    80001124:	10010113          	addi	sp,sp,256
    80001128:	10200073          	sret

000000008000112c <syscall>:
#include "../h/syscall_c.h"
#include "../h/kernel/MemoryAllocator.h"

extern "C" uint64 syscall(uint64 a0, uint64 a1 = 0, uint64 a2 = 0, uint64 a3 = 0, uint64 a4 = 0, uint64 a5 = 0, uint64 a6 = 0, uint64 a7 = 0) {
    8000112c:	ff010113          	addi	sp,sp,-16
    80001130:	00813423          	sd	s0,8(sp)
    80001134:	01010413          	addi	s0,sp,16
    asm volatile("ecall");
    80001138:	00000073          	ecall
    return a0;
}
    8000113c:	00813403          	ld	s0,8(sp)
    80001140:	01010113          	addi	sp,sp,16
    80001144:	00008067          	ret

0000000080001148 <mem_alloc>:

void* mem_alloc(size_t size) {
    80001148:	ff010113          	addi	sp,sp,-16
    8000114c:	00113423          	sd	ra,8(sp)
    80001150:	00813023          	sd	s0,0(sp)
    80001154:	01010413          	addi	s0,sp,16
    return (void*)syscall(0x1, MemoryAllocator::blockify(size + 16)); // +16 se dodaje zbog header-a
    80001158:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    8000115c:	00000097          	auipc	ra,0x0
    80001160:	3ec080e7          	jalr	1004(ra) # 80001548 <_ZN15MemoryAllocator8blockifyEm>
    80001164:	00050593          	mv	a1,a0
    80001168:	00000893          	li	a7,0
    8000116c:	00000813          	li	a6,0
    80001170:	00000793          	li	a5,0
    80001174:	00000713          	li	a4,0
    80001178:	00000693          	li	a3,0
    8000117c:	00000613          	li	a2,0
    80001180:	00100513          	li	a0,1
    80001184:	00000097          	auipc	ra,0x0
    80001188:	fa8080e7          	jalr	-88(ra) # 8000112c <syscall>
}
    8000118c:	00813083          	ld	ra,8(sp)
    80001190:	00013403          	ld	s0,0(sp)
    80001194:	01010113          	addi	sp,sp,16
    80001198:	00008067          	ret

000000008000119c <mem_free>:

int mem_free(void* start) {
    8000119c:	ff010113          	addi	sp,sp,-16
    800011a0:	00113423          	sd	ra,8(sp)
    800011a4:	00813023          	sd	s0,0(sp)
    800011a8:	01010413          	addi	s0,sp,16
    800011ac:	00050593          	mv	a1,a0
    return (int)syscall(0x2, (uint64)start);
    800011b0:	00000893          	li	a7,0
    800011b4:	00000813          	li	a6,0
    800011b8:	00000793          	li	a5,0
    800011bc:	00000713          	li	a4,0
    800011c0:	00000693          	li	a3,0
    800011c4:	00000613          	li	a2,0
    800011c8:	00200513          	li	a0,2
    800011cc:	00000097          	auipc	ra,0x0
    800011d0:	f60080e7          	jalr	-160(ra) # 8000112c <syscall>
}
    800011d4:	0005051b          	sext.w	a0,a0
    800011d8:	00813083          	ld	ra,8(sp)
    800011dc:	00013403          	ld	s0,0(sp)
    800011e0:	01010113          	addi	sp,sp,16
    800011e4:	00008067          	ret

00000000800011e8 <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    800011e8:	fd010113          	addi	sp,sp,-48
    800011ec:	02113423          	sd	ra,40(sp)
    800011f0:	02813023          	sd	s0,32(sp)
    800011f4:	00913c23          	sd	s1,24(sp)
    800011f8:	01213823          	sd	s2,16(sp)
    800011fc:	01313423          	sd	s3,8(sp)
    80001200:	03010413          	addi	s0,sp,48
    80001204:	00050493          	mv	s1,a0
    80001208:	00058913          	mv	s2,a1
    8000120c:	00060993          	mv	s3,a2
    void* stack = MemoryAllocator::allocateStack();
    80001210:	00000097          	auipc	ra,0x0
    80001214:	500080e7          	jalr	1280(ra) # 80001710 <_ZN15MemoryAllocator13allocateStackEv>
    80001218:	00050713          	mv	a4,a0
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg, (uint64)stack);
    8000121c:	00000893          	li	a7,0
    80001220:	00000813          	li	a6,0
    80001224:	00000793          	li	a5,0
    80001228:	00098693          	mv	a3,s3
    8000122c:	00090613          	mv	a2,s2
    80001230:	00048593          	mv	a1,s1
    80001234:	01100513          	li	a0,17
    80001238:	00000097          	auipc	ra,0x0
    8000123c:	ef4080e7          	jalr	-268(ra) # 8000112c <syscall>
}
    80001240:	0005051b          	sext.w	a0,a0
    80001244:	02813083          	ld	ra,40(sp)
    80001248:	02013403          	ld	s0,32(sp)
    8000124c:	01813483          	ld	s1,24(sp)
    80001250:	01013903          	ld	s2,16(sp)
    80001254:	00813983          	ld	s3,8(sp)
    80001258:	03010113          	addi	sp,sp,48
    8000125c:	00008067          	ret

0000000080001260 <thread_exit>:

int thread_exit() {
    80001260:	ff010113          	addi	sp,sp,-16
    80001264:	00113423          	sd	ra,8(sp)
    80001268:	00813023          	sd	s0,0(sp)
    8000126c:	01010413          	addi	s0,sp,16
    return (int)syscall(0x12);
    80001270:	00000893          	li	a7,0
    80001274:	00000813          	li	a6,0
    80001278:	00000793          	li	a5,0
    8000127c:	00000713          	li	a4,0
    80001280:	00000693          	li	a3,0
    80001284:	00000613          	li	a2,0
    80001288:	00000593          	li	a1,0
    8000128c:	01200513          	li	a0,18
    80001290:	00000097          	auipc	ra,0x0
    80001294:	e9c080e7          	jalr	-356(ra) # 8000112c <syscall>
}
    80001298:	0005051b          	sext.w	a0,a0
    8000129c:	00813083          	ld	ra,8(sp)
    800012a0:	00013403          	ld	s0,0(sp)
    800012a4:	01010113          	addi	sp,sp,16
    800012a8:	00008067          	ret

00000000800012ac <thread_dispatch>:

void thread_dispatch() {
    800012ac:	ff010113          	addi	sp,sp,-16
    800012b0:	00113423          	sd	ra,8(sp)
    800012b4:	00813023          	sd	s0,0(sp)
    800012b8:	01010413          	addi	s0,sp,16
    syscall(0x13);
    800012bc:	00000893          	li	a7,0
    800012c0:	00000813          	li	a6,0
    800012c4:	00000793          	li	a5,0
    800012c8:	00000713          	li	a4,0
    800012cc:	00000693          	li	a3,0
    800012d0:	00000613          	li	a2,0
    800012d4:	00000593          	li	a1,0
    800012d8:	01300513          	li	a0,19
    800012dc:	00000097          	auipc	ra,0x0
    800012e0:	e50080e7          	jalr	-432(ra) # 8000112c <syscall>
}
    800012e4:	00813083          	ld	ra,8(sp)
    800012e8:	00013403          	ld	s0,0(sp)
    800012ec:	01010113          	addi	sp,sp,16
    800012f0:	00008067          	ret

00000000800012f4 <_ZN7KThread10threadExitEv>:
void KThread::wrapper(KThread* t) {
    t->startRoutine(t->arg);
    threadExit();
}

int KThread::threadExit() {
    800012f4:	fe010113          	addi	sp,sp,-32
    800012f8:	00113c23          	sd	ra,24(sp)
    800012fc:	00813823          	sd	s0,16(sp)
    80001300:	00913423          	sd	s1,8(sp)
    80001304:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001308:	00003797          	auipc	a5,0x3
    8000130c:	4087b783          	ld	a5,1032(a5) # 80004710 <_ZN7KThread7runningE>
    80001310:	0087b503          	ld	a0,8(a5)
    80001314:	00000097          	auipc	ra,0x0
    80001318:	43c080e7          	jalr	1084(ra) # 80001750 <_ZN15MemoryAllocator7memFreeEPv>
    8000131c:	04051263          	bnez	a0,80001360 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001320:	00003517          	auipc	a0,0x3
    80001324:	3f053503          	ld	a0,1008(a0) # 80004710 <_ZN7KThread7runningE>
    80001328:	00000097          	auipc	ra,0x0
    8000132c:	428080e7          	jalr	1064(ra) # 80001750 <_ZN15MemoryAllocator7memFreeEPv>
    80001330:	00050493          	mv	s1,a0
    80001334:	02051a63          	bnez	a0,80001368 <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    80001338:	00003797          	auipc	a5,0x3
    8000133c:	3c07bc23          	sd	zero,984(a5) # 80004710 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001340:	00000097          	auipc	ra,0x0
    80001344:	1c0080e7          	jalr	448(ra) # 80001500 <_ZN9Scheduler5yieldEv>
    return 0;
}
    80001348:	00048513          	mv	a0,s1
    8000134c:	01813083          	ld	ra,24(sp)
    80001350:	01013403          	ld	s0,16(sp)
    80001354:	00813483          	ld	s1,8(sp)
    80001358:	02010113          	addi	sp,sp,32
    8000135c:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001360:	fff00493          	li	s1,-1
    80001364:	fe5ff06f          	j	80001348 <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001368:	ffe00493          	li	s1,-2
    8000136c:	fddff06f          	j	80001348 <_ZN7KThread10threadExitEv+0x54>

0000000080001370 <_ZN7KThread7wrapperEPS_>:
void KThread::wrapper(KThread* t) {
    80001370:	ff010113          	addi	sp,sp,-16
    80001374:	00113423          	sd	ra,8(sp)
    80001378:	00813023          	sd	s0,0(sp)
    8000137c:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    80001380:	01853783          	ld	a5,24(a0)
    80001384:	02053503          	ld	a0,32(a0)
    80001388:	000780e7          	jalr	a5
    threadExit();
    8000138c:	00000097          	auipc	ra,0x0
    80001390:	f68080e7          	jalr	-152(ra) # 800012f4 <_ZN7KThread10threadExitEv>
}
    80001394:	00813083          	ld	ra,8(sp)
    80001398:	00013403          	ld	s0,0(sp)
    8000139c:	01010113          	addi	sp,sp,16
    800013a0:	00008067          	ret

00000000800013a4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    800013a4:	fd010113          	addi	sp,sp,-48
    800013a8:	02113423          	sd	ra,40(sp)
    800013ac:	02813023          	sd	s0,32(sp)
    800013b0:	00913c23          	sd	s1,24(sp)
    800013b4:	01213823          	sd	s2,16(sp)
    800013b8:	01313423          	sd	s3,8(sp)
    800013bc:	01413023          	sd	s4,0(sp)
    800013c0:	03010413          	addi	s0,sp,48
    800013c4:	00050913          	mv	s2,a0
    800013c8:	00058a13          	mv	s4,a1
    800013cc:	00060993          	mv	s3,a2
    800013d0:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    800013d4:	03000513          	li	a0,48
    800013d8:	00000097          	auipc	ra,0x0
    800013dc:	170080e7          	jalr	368(ra) # 80001548 <_ZN15MemoryAllocator8blockifyEm>
    800013e0:	00000097          	auipc	ra,0x0
    800013e4:	20c080e7          	jalr	524(ra) # 800015ec <_ZN15MemoryAllocator8memAllocEm>
    800013e8:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    800013ec:	08050663          	beqz	a0,80001478 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xd4>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    800013f0:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - (uint64)DEFAULT_STACK_SIZE;
    800013f4:	fffff7b7          	lui	a5,0xfffff
    800013f8:	00f487b3          	add	a5,s1,a5
    800013fc:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    80001400:	01453c23          	sd	s4,24(a0)
    t->arg = arg;
    80001404:	03353023          	sd	s3,32(a0)
    t->timeSlice = DEFAULT_TIME_SLICE;
    80001408:	00200793          	li	a5,2
    8000140c:	00f53823          	sd	a5,16(a0)
    t->nextReady = nullptr;
    80001410:	02053423          	sd	zero,40(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    80001414:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    80001418:	00000797          	auipc	a5,0x0
    8000141c:	f5878793          	addi	a5,a5,-168 # 80001370 <_ZN7KThread7wrapperEPS_>
    80001420:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    80001424:	02000793          	li	a5,32
    80001428:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    8000142c:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    80001430:	fe843c23          	sd	s0,-8(s0)
    80001434:	f0040413          	addi	s0,s0,-256
    80001438:	0e943823          	sd	s1,240(s0)
    8000143c:	0f243423          	sd	s2,232(s0)
    80001440:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    80001444:	00040793          	mv	a5,s0
    80001448:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    8000144c:	00000097          	auipc	ra,0x0
    80001450:	034080e7          	jalr	52(ra) # 80001480 <_ZN9Scheduler3putEP7KThread>
    return 0;
    80001454:	00000513          	li	a0,0
}
    80001458:	02813083          	ld	ra,40(sp)
    8000145c:	02013403          	ld	s0,32(sp)
    80001460:	01813483          	ld	s1,24(sp)
    80001464:	01013903          	ld	s2,16(sp)
    80001468:	00813983          	ld	s3,8(sp)
    8000146c:	00013a03          	ld	s4,0(sp)
    80001470:	03010113          	addi	sp,sp,48
    80001474:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001478:	fff00513          	li	a0,-1
    8000147c:	fddff06f          	j	80001458 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xb4>

0000000080001480 <_ZN9Scheduler3putEP7KThread>:
void Scheduler::yield() {
    put(KThread::running);
    KThread::running = get();
}

void Scheduler::put(KThread* t) {
    80001480:	ff010113          	addi	sp,sp,-16
    80001484:	00813423          	sd	s0,8(sp)
    80001488:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    8000148c:	02050263          	beqz	a0,800014b0 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    80001490:	00003797          	auipc	a5,0x3
    80001494:	2887b783          	ld	a5,648(a5) # 80004718 <_ZN9Scheduler9readyHeadE>
    80001498:	02078263          	beqz	a5,800014bc <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    8000149c:	00003797          	auipc	a5,0x3
    800014a0:	27c78793          	addi	a5,a5,636 # 80004718 <_ZN9Scheduler9readyHeadE>
    800014a4:	0087b703          	ld	a4,8(a5)
    800014a8:	02a73423          	sd	a0,40(a4)
        readyTail = t;
    800014ac:	00a7b423          	sd	a0,8(a5)
    }
}
    800014b0:	00813403          	ld	s0,8(sp)
    800014b4:	01010113          	addi	sp,sp,16
    800014b8:	00008067          	ret
        readyHead = readyTail = t;
    800014bc:	00003797          	auipc	a5,0x3
    800014c0:	25c78793          	addi	a5,a5,604 # 80004718 <_ZN9Scheduler9readyHeadE>
    800014c4:	00a7b423          	sd	a0,8(a5)
    800014c8:	00a7b023          	sd	a0,0(a5)
    800014cc:	fe5ff06f          	j	800014b0 <_ZN9Scheduler3putEP7KThread+0x30>

00000000800014d0 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800014d0:	ff010113          	addi	sp,sp,-16
    800014d4:	00813423          	sd	s0,8(sp)
    800014d8:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    800014dc:	00003517          	auipc	a0,0x3
    800014e0:	23c53503          	ld	a0,572(a0) # 80004718 <_ZN9Scheduler9readyHeadE>
    800014e4:	00050863          	beqz	a0,800014f4 <_ZN9Scheduler3getEv+0x24>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    800014e8:	02853783          	ld	a5,40(a0)
    800014ec:	00003717          	auipc	a4,0x3
    800014f0:	22f73623          	sd	a5,556(a4) # 80004718 <_ZN9Scheduler9readyHeadE>
    return ret;
}
    800014f4:	00813403          	ld	s0,8(sp)
    800014f8:	01010113          	addi	sp,sp,16
    800014fc:	00008067          	ret

0000000080001500 <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    80001500:	fe010113          	addi	sp,sp,-32
    80001504:	00113c23          	sd	ra,24(sp)
    80001508:	00813823          	sd	s0,16(sp)
    8000150c:	00913423          	sd	s1,8(sp)
    80001510:	02010413          	addi	s0,sp,32
    put(KThread::running);
    80001514:	00003497          	auipc	s1,0x3
    80001518:	1ac4b483          	ld	s1,428(s1) # 800046c0 <_GLOBAL_OFFSET_TABLE_+0x30>
    8000151c:	0004b503          	ld	a0,0(s1)
    80001520:	00000097          	auipc	ra,0x0
    80001524:	f60080e7          	jalr	-160(ra) # 80001480 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001528:	00000097          	auipc	ra,0x0
    8000152c:	fa8080e7          	jalr	-88(ra) # 800014d0 <_ZN9Scheduler3getEv>
    80001530:	00a4b023          	sd	a0,0(s1)
}
    80001534:	01813083          	ld	ra,24(sp)
    80001538:	01013403          	ld	s0,16(sp)
    8000153c:	00813483          	ld	s1,8(sp)
    80001540:	02010113          	addi	sp,sp,32
    80001544:	00008067          	ret

0000000080001548 <_ZN15MemoryAllocator8blockifyEm>:
#include "../../h/kernel/MemoryAllocator.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001548:	ff010113          	addi	sp,sp,-16
    8000154c:	00813423          	sd	s0,8(sp)
    80001550:	01010413          	addi	s0,sp,16
    return (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80001554:	03f50513          	addi	a0,a0,63
}
    80001558:	00655513          	srli	a0,a0,0x6
    8000155c:	00813403          	ld	s0,8(sp)
    80001560:	01010113          	addi	sp,sp,16
    80001564:	00008067          	ret

0000000080001568 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2));
}

void MemoryAllocator::initMemory() {
    80001568:	ff010113          	addi	sp,sp,-16
    8000156c:	00813423          	sd	s0,8(sp)
    80001570:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001574:	00003797          	auipc	a5,0x3
    80001578:	1247b783          	ld	a5,292(a5) # 80004698 <_GLOBAL_OFFSET_TABLE_+0x8>
    8000157c:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001580:	00003717          	auipc	a4,0x3
    80001584:	13873703          	ld	a4,312(a4) # 800046b8 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001588:	00073703          	ld	a4,0(a4)
    8000158c:	40f70733          	sub	a4,a4,a5
    80001590:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    80001594:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    80001598:	00003717          	auipc	a4,0x3
    8000159c:	18f73c23          	sd	a5,408(a4) # 80004730 <_ZN15MemoryAllocator6fmHeadE>
}
    800015a0:	00813403          	ld	s0,8(sp)
    800015a4:	01010113          	addi	sp,sp,16
    800015a8:	00008067          	ret

00000000800015ac <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    800015ac:	ff010113          	addi	sp,sp,-16
    800015b0:	00813423          	sd	s0,8(sp)
    800015b4:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    800015b8:	02050463          	beqz	a0,800015e0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    800015bc:	02058263          	beqz	a1,800015e0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    800015c0:	00053783          	ld	a5,0(a0)
    800015c4:	00f50733          	add	a4,a0,a5
    800015c8:	00b71c63          	bne	a4,a1,800015e0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    800015cc:	0085b703          	ld	a4,8(a1)
    800015d0:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    800015d4:	0005b703          	ld	a4,0(a1)
    800015d8:	00e787b3          	add	a5,a5,a4
    800015dc:	00f53023          	sd	a5,0(a0)
}
    800015e0:	00813403          	ld	s0,8(sp)
    800015e4:	01010113          	addi	sp,sp,16
    800015e8:	00008067          	ret

00000000800015ec <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    800015ec:	fd010113          	addi	sp,sp,-48
    800015f0:	02113423          	sd	ra,40(sp)
    800015f4:	02813023          	sd	s0,32(sp)
    800015f8:	00913c23          	sd	s1,24(sp)
    800015fc:	01213823          	sd	s2,16(sp)
    80001600:	01313423          	sd	s3,8(sp)
    80001604:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001608:	10050063          	beqz	a0,80001708 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    size_t bsize = size*MEM_BLOCK_SIZE;
    8000160c:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    80001610:	00003797          	auipc	a5,0x3
    80001614:	1207b783          	ld	a5,288(a5) # 80004730 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001618:	00003717          	auipc	a4,0x3
    8000161c:	0a073703          	ld	a4,160(a4) # 800046b8 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001620:	00073683          	ld	a3,0(a4)
    80001624:	00003717          	auipc	a4,0x3
    80001628:	07473703          	ld	a4,116(a4) # 80004698 <_GLOBAL_OFFSET_TABLE_+0x8>
    8000162c:	00073703          	ld	a4,0(a4)
    80001630:	40e686b3          	sub	a3,a3,a4
    80001634:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001638:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    8000163c:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001640:	00000613          	li	a2,0
    80001644:	00c0006f          	j	80001650 <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001648:	00078613          	mv	a2,a5
        fm = fm->next;
    8000164c:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001650:	02078263          	beqz	a5,80001674 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001654:	0007b703          	ld	a4,0(a5)
    80001658:	fe9768e3          	bltu	a4,s1,80001648 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    8000165c:	40970733          	sub	a4,a4,s1
    80001660:	fed774e3          	bgeu	a4,a3,80001648 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    80001664:	00060513          	mv	a0,a2
            best_fit = fm;
    80001668:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    8000166c:	00070693          	mv	a3,a4
    80001670:	fd9ff06f          	j	80001648 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    80001674:	06090463          	beqz	s2,800016dc <_ZN15MemoryAllocator8memAllocEm+0xf0>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001678:	00f00793          	li	a5,15
    8000167c:	02d7e263          	bltu	a5,a3,800016a0 <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    80001680:	00050863          	beqz	a0,80001690 <_ZN15MemoryAllocator8memAllocEm+0xa4>
    80001684:	00893783          	ld	a5,8(s2)
    80001688:	00f53423          	sd	a5,8(a0)
    8000168c:	0480006f          	j	800016d4 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    80001690:	00893783          	ld	a5,8(s2)
    80001694:	00003717          	auipc	a4,0x3
    80001698:	08f73e23          	sd	a5,156(a4) # 80004730 <_ZN15MemoryAllocator6fmHeadE>
    8000169c:	0380006f          	j	800016d4 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800016a0:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    800016a4:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    800016a8:	04050a63          	beqz	a0,800016fc <_ZN15MemoryAllocator8memAllocEm+0x110>
    800016ac:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    800016b0:	00893783          	ld	a5,8(s2)
    800016b4:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    800016b8:	00098593          	mv	a1,s3
    800016bc:	00000097          	auipc	ra,0x0
    800016c0:	ef0080e7          	jalr	-272(ra) # 800015ac <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    800016c4:	0089b583          	ld	a1,8(s3)
    800016c8:	00098513          	mv	a0,s3
    800016cc:	00000097          	auipc	ra,0x0
    800016d0:	ee0080e7          	jalr	-288(ra) # 800015ac <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    800016d4:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 2;
    800016d8:	01090913          	addi	s2,s2,16
    return alloc;
}
    800016dc:	00090513          	mv	a0,s2
    800016e0:	02813083          	ld	ra,40(sp)
    800016e4:	02013403          	ld	s0,32(sp)
    800016e8:	01813483          	ld	s1,24(sp)
    800016ec:	01013903          	ld	s2,16(sp)
    800016f0:	00813983          	ld	s3,8(sp)
    800016f4:	03010113          	addi	sp,sp,48
    800016f8:	00008067          	ret
        else fmHead = remainder;
    800016fc:	00003797          	auipc	a5,0x3
    80001700:	0337ba23          	sd	s3,52(a5) # 80004730 <_ZN15MemoryAllocator6fmHeadE>
    80001704:	fadff06f          	j	800016b0 <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001708:	00000913          	li	s2,0
    8000170c:	fd1ff06f          	j	800016dc <_ZN15MemoryAllocator8memAllocEm+0xf0>

0000000080001710 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001710:	ff010113          	addi	sp,sp,-16
    80001714:	00113423          	sd	ra,8(sp)
    80001718:	00813023          	sd	s0,0(sp)
    8000171c:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    80001720:	00001537          	lui	a0,0x1
    80001724:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001728:	00000097          	auipc	ra,0x0
    8000172c:	e20080e7          	jalr	-480(ra) # 80001548 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001730:	00000097          	auipc	ra,0x0
    80001734:	ebc080e7          	jalr	-324(ra) # 800015ec <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2));
    80001738:	ff053783          	ld	a5,-16(a0)
}
    8000173c:	00f50533          	add	a0,a0,a5
    80001740:	00813083          	ld	ra,8(sp)
    80001744:	00013403          	ld	s0,0(sp)
    80001748:	01010113          	addi	sp,sp,16
    8000174c:	00008067          	ret

0000000080001750 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001750:	0a050863          	beqz	a0,80001800 <_ZN15MemoryAllocator7memFreeEPv+0xb0>
int MemoryAllocator::memFree(void* start) {
    80001754:	fe010113          	addi	sp,sp,-32
    80001758:	00113c23          	sd	ra,24(sp)
    8000175c:	00813823          	sd	s0,16(sp)
    80001760:	00913423          	sd	s1,8(sp)
    80001764:	01213023          	sd	s2,0(sp)
    80001768:	02010413          	addi	s0,sp,32
    8000176c:	00050793          	mv	a5,a0
    start = (size_t*)start - 1;
    80001770:	ff850913          	addi	s2,a0,-8
    size_t size = *(size_t*)start;
    80001774:	ff853703          	ld	a4,-8(a0)

    FreeMem* fm = fmHead;
    80001778:	00003497          	auipc	s1,0x3
    8000177c:	fb84b483          	ld	s1,-72(s1) # 80004730 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001780:	00000513          	li	a0,0

    while (fm && (size_t)fm < (size_t)start) {
    80001784:	00048a63          	beqz	s1,80001798 <_ZN15MemoryAllocator7memFreeEPv+0x48>
    80001788:	0124f863          	bgeu	s1,s2,80001798 <_ZN15MemoryAllocator7memFreeEPv+0x48>
        fm_prev = fm;
    8000178c:	00048513          	mv	a0,s1
        fm = fm->next;
    80001790:	0084b483          	ld	s1,8(s1)
    while (fm && (size_t)fm < (size_t)start) {
    80001794:	ff1ff06f          	j	80001784 <_ZN15MemoryAllocator7memFreeEPv+0x34>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    80001798:	00e90733          	add	a4,s2,a4
    8000179c:	00003697          	auipc	a3,0x3
    800017a0:	f1c6b683          	ld	a3,-228(a3) # 800046b8 <_GLOBAL_OFFSET_TABLE_+0x28>
    800017a4:	0006b683          	ld	a3,0(a3)
    800017a8:	06e6e063          	bltu	a3,a4,80001808 <_ZN15MemoryAllocator7memFreeEPv+0xb8>
    800017ac:	06e4e263          	bltu	s1,a4,80001810 <_ZN15MemoryAllocator7memFreeEPv+0xc0>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    800017b0:	04050263          	beqz	a0,800017f4 <_ZN15MemoryAllocator7memFreeEPv+0xa4>
    800017b4:	01253423          	sd	s2,8(a0)
    else fmHead = new_fm;
    new_fm->next = fm;
    800017b8:	0097b023          	sd	s1,0(a5)

    tryMerge(fm_prev, new_fm);
    800017bc:	00090593          	mv	a1,s2
    800017c0:	00000097          	auipc	ra,0x0
    800017c4:	dec080e7          	jalr	-532(ra) # 800015ac <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(new_fm, fm);
    800017c8:	00048593          	mv	a1,s1
    800017cc:	00090513          	mv	a0,s2
    800017d0:	00000097          	auipc	ra,0x0
    800017d4:	ddc080e7          	jalr	-548(ra) # 800015ac <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    800017d8:	00000513          	li	a0,0
    800017dc:	01813083          	ld	ra,24(sp)
    800017e0:	01013403          	ld	s0,16(sp)
    800017e4:	00813483          	ld	s1,8(sp)
    800017e8:	00013903          	ld	s2,0(sp)
    800017ec:	02010113          	addi	sp,sp,32
    800017f0:	00008067          	ret
    else fmHead = new_fm;
    800017f4:	00003717          	auipc	a4,0x3
    800017f8:	f3273e23          	sd	s2,-196(a4) # 80004730 <_ZN15MemoryAllocator6fmHeadE>
    800017fc:	fbdff06f          	j	800017b8 <_ZN15MemoryAllocator7memFreeEPv+0x68>
    if (!start) return -1;
    80001800:	fff00513          	li	a0,-1
    80001804:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    80001808:	ffe00513          	li	a0,-2
    8000180c:	fd1ff06f          	j	800017dc <_ZN15MemoryAllocator7memFreeEPv+0x8c>
    80001810:	ffe00513          	li	a0,-2
    80001814:	fc9ff06f          	j	800017dc <_ZN15MemoryAllocator7memFreeEPv+0x8c>

0000000080001818 <user_entry>:
#include "../h/kernel/KThread.h"
#include "../h/kernel/MemoryAllocator.h"
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void user_entry(void*) {
    80001818:	ff010113          	addi	sp,sp,-16
    8000181c:	00113423          	sd	ra,8(sp)
    80001820:	00813023          	sd	s0,0(sp)
    80001824:	01010413          	addi	s0,sp,16
    __putc('h');
    80001828:	06800513          	li	a0,104
    8000182c:	00002097          	auipc	ra,0x2
    80001830:	340080e7          	jalr	832(ra) # 80003b6c <__putc>
    __putc('i');
    80001834:	06900513          	li	a0,105
    80001838:	00002097          	auipc	ra,0x2
    8000183c:	334080e7          	jalr	820(ra) # 80003b6c <__putc>
    __putc('\n');
    80001840:	00a00513          	li	a0,10
    80001844:	00002097          	auipc	ra,0x2
    80001848:	328080e7          	jalr	808(ra) # 80003b6c <__putc>

    //userMain();
}
    8000184c:	00813083          	ld	ra,8(sp)
    80001850:	00013403          	ld	s0,0(sp)
    80001854:	01010113          	addi	sp,sp,16
    80001858:	00008067          	ret

000000008000185c <main>:

extern "C" void main() {
    8000185c:	fd010113          	addi	sp,sp,-48
    80001860:	02113423          	sd	ra,40(sp)
    80001864:	02813023          	sd	s0,32(sp)
    80001868:	00913c23          	sd	s1,24(sp)
    8000186c:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    80001870:	00000097          	auipc	ra,0x0
    80001874:	cf8080e7          	jalr	-776(ra) # 80001568 <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    80001878:	00003297          	auipc	t0,0x3
    8000187c:	e382b283          	ld	t0,-456(t0) # 800046b0 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    80001880:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    80001884:	00000097          	auipc	ra,0x0
    80001888:	e8c080e7          	jalr	-372(ra) # 80001710 <_ZN15MemoryAllocator13allocateStackEv>
    8000188c:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    80001890:	00048693          	mv	a3,s1
    80001894:	00000613          	li	a2,0
    80001898:	00000597          	auipc	a1,0x0
    8000189c:	f8058593          	addi	a1,a1,-128 # 80001818 <user_entry>
    800018a0:	fd840513          	addi	a0,s0,-40
    800018a4:	00000097          	auipc	ra,0x0
    800018a8:	b00080e7          	jalr	-1280(ra) # 800013a4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    800018ac:	fe0512e3          	bnez	a0,80001890 <main+0x34>

    // poziv za promenu konteksta
    asm volatile("mv %0, sp": "=r"(Scheduler::bootSp));
    800018b0:	00010793          	mv	a5,sp
    Scheduler::bootSp -= 256;
    800018b4:	f0078793          	addi	a5,a5,-256
    800018b8:	00003717          	auipc	a4,0x3
    800018bc:	de873703          	ld	a4,-536(a4) # 800046a0 <_GLOBAL_OFFSET_TABLE_+0x10>
    800018c0:	00f73023          	sd	a5,0(a4)
    thread_dispatch();
    800018c4:	00000097          	auipc	ra,0x0
    800018c8:	9e8080e7          	jalr	-1560(ra) # 800012ac <thread_dispatch>
    800018cc:	02813083          	ld	ra,40(sp)
    800018d0:	02013403          	ld	s0,32(sp)
    800018d4:	01813483          	ld	s1,24(sp)
    800018d8:	03010113          	addi	sp,sp,48
    800018dc:	00008067          	ret

00000000800018e0 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    800018e0:	ff010113          	addi	sp,sp,-16
    800018e4:	00813423          	sd	s0,8(sp)
    800018e8:	01010413          	addi	s0,sp,16
    return KThread::running->getSp();
    800018ec:	00003797          	auipc	a5,0x3
    800018f0:	dd47b783          	ld	a5,-556(a5) # 800046c0 <_GLOBAL_OFFSET_TABLE_+0x30>
    800018f4:	0007b783          	ld	a5,0(a5)
}
    800018f8:	0007b503          	ld	a0,0(a5)
    800018fc:	00813403          	ld	s0,8(sp)
    80001900:	01010113          	addi	sp,sp,16
    80001904:	00008067          	ret

0000000080001908 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    80001908:	ff010113          	addi	sp,sp,-16
    8000190c:	00813423          	sd	s0,8(sp)
    80001910:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    80001914:	00003797          	auipc	a5,0x3
    80001918:	dac7b783          	ld	a5,-596(a5) # 800046c0 <_GLOBAL_OFFSET_TABLE_+0x30>
    8000191c:	0007b783          	ld	a5,0(a5)
    80001920:	00078463          	beqz	a5,80001928 <set_sp+0x20>
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static KThread* running;
    uint64 getSp() { return sp; }
    void setSp(uint64 new_sp) {sp = new_sp; }
    80001924:	00a7b023          	sd	a0,0(a5)
}
    80001928:	00813403          	ld	s0,8(sp)
    8000192c:	01010113          	addi	sp,sp,16
    80001930:	00008067          	ret

0000000080001934 <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    80001934:	fe010113          	addi	sp,sp,-32
    80001938:	00113c23          	sd	ra,24(sp)
    8000193c:	00813823          	sd	s0,16(sp)
    80001940:	00913423          	sd	s1,8(sp)
    80001944:	01213023          	sd	s2,0(sp)
    80001948:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    8000194c:	00053703          	ld	a4,0(a0)
    80001950:	fff00793          	li	a5,-1
    80001954:	0017d793          	srli	a5,a5,0x1
    80001958:	00f777b3          	and	a5,a4,a5
    uint64 sip;
    asm volatile("csrr %0, sip" : "=r" (sip));
    8000195c:	14402973          	csrr	s2,sip

    if (tf->scause >> 63 == 0) {
    80001960:	0e074e63          	bltz	a4,80001a5c <trap_dispatch+0x128>
    80001964:	00050493          	mv	s1,a0
        sip &= ~(1 << 1);
    80001968:	ffd97913          	andi	s2,s2,-3
        uint64 sepc;
        asm volatile("ld %0, 256(sp)" : "=r" (sepc));
    8000196c:	10013703          	ld	a4,256(sp)
        sepc += 4;
    80001970:	00470713          	addi	a4,a4,4
        asm volatile("sd %0, 256(sp)" : : "r" (sepc));
    80001974:	10e13023          	sd	a4,256(sp)

        switch (cause) {
    80001978:	00700713          	li	a4,7
    8000197c:	00e78c63          	beq	a5,a4,80001994 <trap_dispatch+0x60>
    80001980:	02f76263          	bltu	a4,a5,800019a4 <trap_dispatch+0x70>
    80001984:	00200713          	li	a4,2
    80001988:	0ae78a63          	beq	a5,a4,80001a3c <trap_dispatch+0x108>
    8000198c:	00500713          	li	a4,5
    80001990:	0ae79e63          	bne	a5,a4,80001a4c <trap_dispatch+0x118>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80001994:	06e00513          	li	a0,110
    80001998:	00002097          	auipc	ra,0x2
    8000199c:	1d4080e7          	jalr	468(ra) # 80003b6c <__putc>
                break;
    800019a0:	0cc0006f          	j	80001a6c <trap_dispatch+0x138>
        switch (cause) {
    800019a4:	ff878793          	addi	a5,a5,-8
    800019a8:	00100713          	li	a4,1
    800019ac:	0af76063          	bltu	a4,a5,80001a4c <trap_dispatch+0x118>
                switch (tf->a0) {
    800019b0:	00853783          	ld	a5,8(a0)
    800019b4:	01300713          	li	a4,19
    800019b8:	0af76a63          	bltu	a4,a5,80001a6c <trap_dispatch+0x138>
    800019bc:	00279793          	slli	a5,a5,0x2
    800019c0:	00002717          	auipc	a4,0x2
    800019c4:	66070713          	addi	a4,a4,1632 # 80004020 <CONSOLE_STATUS+0x10>
    800019c8:	00e787b3          	add	a5,a5,a4
    800019cc:	0007a783          	lw	a5,0(a5)
    800019d0:	00e787b3          	add	a5,a5,a4
    800019d4:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    800019d8:	01053503          	ld	a0,16(a0)
    800019dc:	00000097          	auipc	ra,0x0
    800019e0:	c10080e7          	jalr	-1008(ra) # 800015ec <_ZN15MemoryAllocator8memAllocEm>
    800019e4:	00a4b423          	sd	a0,8(s1)
                        break;
    800019e8:	0840006f          	j	80001a6c <trap_dispatch+0x138>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    800019ec:	01053503          	ld	a0,16(a0)
    800019f0:	00000097          	auipc	ra,0x0
    800019f4:	d60080e7          	jalr	-672(ra) # 80001750 <_ZN15MemoryAllocator7memFreeEPv>
    800019f8:	00a4b423          	sd	a0,8(s1)
                        break;
    800019fc:	0700006f          	j	80001a6c <trap_dispatch+0x138>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, (void*)tf->a4);
    80001a00:	02853683          	ld	a3,40(a0)
    80001a04:	02053603          	ld	a2,32(a0)
    80001a08:	01853583          	ld	a1,24(a0)
    80001a0c:	01053503          	ld	a0,16(a0)
    80001a10:	00000097          	auipc	ra,0x0
    80001a14:	994080e7          	jalr	-1644(ra) # 800013a4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80001a18:	00a4b423          	sd	a0,8(s1)
                        break;
    80001a1c:	0500006f          	j	80001a6c <trap_dispatch+0x138>
                        tf->a0 = KThread::threadExit();
    80001a20:	00000097          	auipc	ra,0x0
    80001a24:	8d4080e7          	jalr	-1836(ra) # 800012f4 <_ZN7KThread10threadExitEv>
    80001a28:	00a4b423          	sd	a0,8(s1)
                        break;
    80001a2c:	0400006f          	j	80001a6c <trap_dispatch+0x138>
                        Scheduler::yield();
    80001a30:	00000097          	auipc	ra,0x0
    80001a34:	ad0080e7          	jalr	-1328(ra) # 80001500 <_ZN9Scheduler5yieldEv>
                        break;
    80001a38:	0340006f          	j	80001a6c <trap_dispatch+0x138>
                __putc('f');
    80001a3c:	06600513          	li	a0,102
    80001a40:	00002097          	auipc	ra,0x2
    80001a44:	12c080e7          	jalr	300(ra) # 80003b6c <__putc>
                break;
    80001a48:	0240006f          	j	80001a6c <trap_dispatch+0x138>
            default:
                __putc('d');
    80001a4c:	06400513          	li	a0,100
    80001a50:	00002097          	auipc	ra,0x2
    80001a54:	11c080e7          	jalr	284(ra) # 80003b6c <__putc>
    80001a58:	0140006f          	j	80001a6c <trap_dispatch+0x138>
        }
    } else {
        if (cause == 1) {
    80001a5c:	00100713          	li	a4,1
    80001a60:	02e78463          	beq	a5,a4,80001a88 <trap_dispatch+0x154>
            sip &= ~(1 << 1);
        }
        if (cause == 9) {
    80001a64:	00900713          	li	a4,9
    80001a68:	02e78463          	beq	a5,a4,80001a90 <trap_dispatch+0x15c>
            int id = plic_claim();
            plic_complete(id);
        }
    }

    asm volatile("csrw sip, %0" : : "r" (sip));
    80001a6c:	14491073          	csrw	sip,s2
    80001a70:	01813083          	ld	ra,24(sp)
    80001a74:	01013403          	ld	s0,16(sp)
    80001a78:	00813483          	ld	s1,8(sp)
    80001a7c:	00013903          	ld	s2,0(sp)
    80001a80:	02010113          	addi	sp,sp,32
    80001a84:	00008067          	ret
            sip &= ~(1 << 1);
    80001a88:	ffd97913          	andi	s2,s2,-3
    80001a8c:	fd9ff06f          	j	80001a64 <trap_dispatch+0x130>
            sip &= ~(1 << 9);
    80001a90:	dff97913          	andi	s2,s2,-513
            int id = plic_claim();
    80001a94:	00001097          	auipc	ra,0x1
    80001a98:	870080e7          	jalr	-1936(ra) # 80002304 <plic_claim>
            plic_complete(id);
    80001a9c:	00001097          	auipc	ra,0x1
    80001aa0:	8a0080e7          	jalr	-1888(ra) # 8000233c <plic_complete>
    80001aa4:	fc9ff06f          	j	80001a6c <trap_dispatch+0x138>

0000000080001aa8 <start>:
    80001aa8:	ff010113          	addi	sp,sp,-16
    80001aac:	00813423          	sd	s0,8(sp)
    80001ab0:	01010413          	addi	s0,sp,16
    80001ab4:	300027f3          	csrr	a5,mstatus
    80001ab8:	ffffe737          	lui	a4,0xffffe
    80001abc:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff8e6f>
    80001ac0:	00e7f7b3          	and	a5,a5,a4
    80001ac4:	00001737          	lui	a4,0x1
    80001ac8:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001acc:	00e7e7b3          	or	a5,a5,a4
    80001ad0:	30079073          	csrw	mstatus,a5
    80001ad4:	00000797          	auipc	a5,0x0
    80001ad8:	16078793          	addi	a5,a5,352 # 80001c34 <system_main>
    80001adc:	34179073          	csrw	mepc,a5
    80001ae0:	00000793          	li	a5,0
    80001ae4:	18079073          	csrw	satp,a5
    80001ae8:	000107b7          	lui	a5,0x10
    80001aec:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001af0:	30279073          	csrw	medeleg,a5
    80001af4:	30379073          	csrw	mideleg,a5
    80001af8:	104027f3          	csrr	a5,sie
    80001afc:	2227e793          	ori	a5,a5,546
    80001b00:	10479073          	csrw	sie,a5
    80001b04:	fff00793          	li	a5,-1
    80001b08:	00a7d793          	srli	a5,a5,0xa
    80001b0c:	3b079073          	csrw	pmpaddr0,a5
    80001b10:	00f00793          	li	a5,15
    80001b14:	3a079073          	csrw	pmpcfg0,a5
    80001b18:	f14027f3          	csrr	a5,mhartid
    80001b1c:	0200c737          	lui	a4,0x200c
    80001b20:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001b24:	0007869b          	sext.w	a3,a5
    80001b28:	00269713          	slli	a4,a3,0x2
    80001b2c:	000f4637          	lui	a2,0xf4
    80001b30:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001b34:	00d70733          	add	a4,a4,a3
    80001b38:	0037979b          	slliw	a5,a5,0x3
    80001b3c:	020046b7          	lui	a3,0x2004
    80001b40:	00d787b3          	add	a5,a5,a3
    80001b44:	00c585b3          	add	a1,a1,a2
    80001b48:	00371693          	slli	a3,a4,0x3
    80001b4c:	00003717          	auipc	a4,0x3
    80001b50:	bf470713          	addi	a4,a4,-1036 # 80004740 <timer_scratch>
    80001b54:	00b7b023          	sd	a1,0(a5)
    80001b58:	00d70733          	add	a4,a4,a3
    80001b5c:	00f73c23          	sd	a5,24(a4)
    80001b60:	02c73023          	sd	a2,32(a4)
    80001b64:	34071073          	csrw	mscratch,a4
    80001b68:	00000797          	auipc	a5,0x0
    80001b6c:	6e878793          	addi	a5,a5,1768 # 80002250 <timervec>
    80001b70:	30579073          	csrw	mtvec,a5
    80001b74:	300027f3          	csrr	a5,mstatus
    80001b78:	0087e793          	ori	a5,a5,8
    80001b7c:	30079073          	csrw	mstatus,a5
    80001b80:	304027f3          	csrr	a5,mie
    80001b84:	0807e793          	ori	a5,a5,128
    80001b88:	30479073          	csrw	mie,a5
    80001b8c:	f14027f3          	csrr	a5,mhartid
    80001b90:	0007879b          	sext.w	a5,a5
    80001b94:	00078213          	mv	tp,a5
    80001b98:	30200073          	mret
    80001b9c:	00813403          	ld	s0,8(sp)
    80001ba0:	01010113          	addi	sp,sp,16
    80001ba4:	00008067          	ret

0000000080001ba8 <timerinit>:
    80001ba8:	ff010113          	addi	sp,sp,-16
    80001bac:	00813423          	sd	s0,8(sp)
    80001bb0:	01010413          	addi	s0,sp,16
    80001bb4:	f14027f3          	csrr	a5,mhartid
    80001bb8:	0200c737          	lui	a4,0x200c
    80001bbc:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001bc0:	0007869b          	sext.w	a3,a5
    80001bc4:	00269713          	slli	a4,a3,0x2
    80001bc8:	000f4637          	lui	a2,0xf4
    80001bcc:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001bd0:	00d70733          	add	a4,a4,a3
    80001bd4:	0037979b          	slliw	a5,a5,0x3
    80001bd8:	020046b7          	lui	a3,0x2004
    80001bdc:	00d787b3          	add	a5,a5,a3
    80001be0:	00c585b3          	add	a1,a1,a2
    80001be4:	00371693          	slli	a3,a4,0x3
    80001be8:	00003717          	auipc	a4,0x3
    80001bec:	b5870713          	addi	a4,a4,-1192 # 80004740 <timer_scratch>
    80001bf0:	00b7b023          	sd	a1,0(a5)
    80001bf4:	00d70733          	add	a4,a4,a3
    80001bf8:	00f73c23          	sd	a5,24(a4)
    80001bfc:	02c73023          	sd	a2,32(a4)
    80001c00:	34071073          	csrw	mscratch,a4
    80001c04:	00000797          	auipc	a5,0x0
    80001c08:	64c78793          	addi	a5,a5,1612 # 80002250 <timervec>
    80001c0c:	30579073          	csrw	mtvec,a5
    80001c10:	300027f3          	csrr	a5,mstatus
    80001c14:	0087e793          	ori	a5,a5,8
    80001c18:	30079073          	csrw	mstatus,a5
    80001c1c:	304027f3          	csrr	a5,mie
    80001c20:	0807e793          	ori	a5,a5,128
    80001c24:	30479073          	csrw	mie,a5
    80001c28:	00813403          	ld	s0,8(sp)
    80001c2c:	01010113          	addi	sp,sp,16
    80001c30:	00008067          	ret

0000000080001c34 <system_main>:
    80001c34:	fe010113          	addi	sp,sp,-32
    80001c38:	00813823          	sd	s0,16(sp)
    80001c3c:	00913423          	sd	s1,8(sp)
    80001c40:	00113c23          	sd	ra,24(sp)
    80001c44:	02010413          	addi	s0,sp,32
    80001c48:	00000097          	auipc	ra,0x0
    80001c4c:	0c4080e7          	jalr	196(ra) # 80001d0c <cpuid>
    80001c50:	00003497          	auipc	s1,0x3
    80001c54:	a9048493          	addi	s1,s1,-1392 # 800046e0 <started>
    80001c58:	02050263          	beqz	a0,80001c7c <system_main+0x48>
    80001c5c:	0004a783          	lw	a5,0(s1)
    80001c60:	0007879b          	sext.w	a5,a5
    80001c64:	fe078ce3          	beqz	a5,80001c5c <system_main+0x28>
    80001c68:	0ff0000f          	fence
    80001c6c:	00002517          	auipc	a0,0x2
    80001c70:	43450513          	addi	a0,a0,1076 # 800040a0 <CONSOLE_STATUS+0x90>
    80001c74:	00001097          	auipc	ra,0x1
    80001c78:	a78080e7          	jalr	-1416(ra) # 800026ec <panic>
    80001c7c:	00001097          	auipc	ra,0x1
    80001c80:	9cc080e7          	jalr	-1588(ra) # 80002648 <consoleinit>
    80001c84:	00001097          	auipc	ra,0x1
    80001c88:	158080e7          	jalr	344(ra) # 80002ddc <printfinit>
    80001c8c:	00002517          	auipc	a0,0x2
    80001c90:	4f450513          	addi	a0,a0,1268 # 80004180 <CONSOLE_STATUS+0x170>
    80001c94:	00001097          	auipc	ra,0x1
    80001c98:	ab4080e7          	jalr	-1356(ra) # 80002748 <__printf>
    80001c9c:	00002517          	auipc	a0,0x2
    80001ca0:	3d450513          	addi	a0,a0,980 # 80004070 <CONSOLE_STATUS+0x60>
    80001ca4:	00001097          	auipc	ra,0x1
    80001ca8:	aa4080e7          	jalr	-1372(ra) # 80002748 <__printf>
    80001cac:	00002517          	auipc	a0,0x2
    80001cb0:	4d450513          	addi	a0,a0,1236 # 80004180 <CONSOLE_STATUS+0x170>
    80001cb4:	00001097          	auipc	ra,0x1
    80001cb8:	a94080e7          	jalr	-1388(ra) # 80002748 <__printf>
    80001cbc:	00001097          	auipc	ra,0x1
    80001cc0:	4ac080e7          	jalr	1196(ra) # 80003168 <kinit>
    80001cc4:	00000097          	auipc	ra,0x0
    80001cc8:	148080e7          	jalr	328(ra) # 80001e0c <trapinit>
    80001ccc:	00000097          	auipc	ra,0x0
    80001cd0:	16c080e7          	jalr	364(ra) # 80001e38 <trapinithart>
    80001cd4:	00000097          	auipc	ra,0x0
    80001cd8:	5bc080e7          	jalr	1468(ra) # 80002290 <plicinit>
    80001cdc:	00000097          	auipc	ra,0x0
    80001ce0:	5dc080e7          	jalr	1500(ra) # 800022b8 <plicinithart>
    80001ce4:	00000097          	auipc	ra,0x0
    80001ce8:	078080e7          	jalr	120(ra) # 80001d5c <userinit>
    80001cec:	0ff0000f          	fence
    80001cf0:	00100793          	li	a5,1
    80001cf4:	00002517          	auipc	a0,0x2
    80001cf8:	39450513          	addi	a0,a0,916 # 80004088 <CONSOLE_STATUS+0x78>
    80001cfc:	00f4a023          	sw	a5,0(s1)
    80001d00:	00001097          	auipc	ra,0x1
    80001d04:	a48080e7          	jalr	-1464(ra) # 80002748 <__printf>
    80001d08:	0000006f          	j	80001d08 <system_main+0xd4>

0000000080001d0c <cpuid>:
    80001d0c:	ff010113          	addi	sp,sp,-16
    80001d10:	00813423          	sd	s0,8(sp)
    80001d14:	01010413          	addi	s0,sp,16
    80001d18:	00020513          	mv	a0,tp
    80001d1c:	00813403          	ld	s0,8(sp)
    80001d20:	0005051b          	sext.w	a0,a0
    80001d24:	01010113          	addi	sp,sp,16
    80001d28:	00008067          	ret

0000000080001d2c <mycpu>:
    80001d2c:	ff010113          	addi	sp,sp,-16
    80001d30:	00813423          	sd	s0,8(sp)
    80001d34:	01010413          	addi	s0,sp,16
    80001d38:	00020793          	mv	a5,tp
    80001d3c:	00813403          	ld	s0,8(sp)
    80001d40:	0007879b          	sext.w	a5,a5
    80001d44:	00779793          	slli	a5,a5,0x7
    80001d48:	00004517          	auipc	a0,0x4
    80001d4c:	a2850513          	addi	a0,a0,-1496 # 80005770 <cpus>
    80001d50:	00f50533          	add	a0,a0,a5
    80001d54:	01010113          	addi	sp,sp,16
    80001d58:	00008067          	ret

0000000080001d5c <userinit>:
    80001d5c:	ff010113          	addi	sp,sp,-16
    80001d60:	00813423          	sd	s0,8(sp)
    80001d64:	01010413          	addi	s0,sp,16
    80001d68:	00813403          	ld	s0,8(sp)
    80001d6c:	01010113          	addi	sp,sp,16
    80001d70:	00000317          	auipc	t1,0x0
    80001d74:	aec30067          	jr	-1300(t1) # 8000185c <main>

0000000080001d78 <either_copyout>:
    80001d78:	ff010113          	addi	sp,sp,-16
    80001d7c:	00813023          	sd	s0,0(sp)
    80001d80:	00113423          	sd	ra,8(sp)
    80001d84:	01010413          	addi	s0,sp,16
    80001d88:	02051663          	bnez	a0,80001db4 <either_copyout+0x3c>
    80001d8c:	00058513          	mv	a0,a1
    80001d90:	00060593          	mv	a1,a2
    80001d94:	0006861b          	sext.w	a2,a3
    80001d98:	00002097          	auipc	ra,0x2
    80001d9c:	c5c080e7          	jalr	-932(ra) # 800039f4 <__memmove>
    80001da0:	00813083          	ld	ra,8(sp)
    80001da4:	00013403          	ld	s0,0(sp)
    80001da8:	00000513          	li	a0,0
    80001dac:	01010113          	addi	sp,sp,16
    80001db0:	00008067          	ret
    80001db4:	00002517          	auipc	a0,0x2
    80001db8:	31450513          	addi	a0,a0,788 # 800040c8 <CONSOLE_STATUS+0xb8>
    80001dbc:	00001097          	auipc	ra,0x1
    80001dc0:	930080e7          	jalr	-1744(ra) # 800026ec <panic>

0000000080001dc4 <either_copyin>:
    80001dc4:	ff010113          	addi	sp,sp,-16
    80001dc8:	00813023          	sd	s0,0(sp)
    80001dcc:	00113423          	sd	ra,8(sp)
    80001dd0:	01010413          	addi	s0,sp,16
    80001dd4:	02059463          	bnez	a1,80001dfc <either_copyin+0x38>
    80001dd8:	00060593          	mv	a1,a2
    80001ddc:	0006861b          	sext.w	a2,a3
    80001de0:	00002097          	auipc	ra,0x2
    80001de4:	c14080e7          	jalr	-1004(ra) # 800039f4 <__memmove>
    80001de8:	00813083          	ld	ra,8(sp)
    80001dec:	00013403          	ld	s0,0(sp)
    80001df0:	00000513          	li	a0,0
    80001df4:	01010113          	addi	sp,sp,16
    80001df8:	00008067          	ret
    80001dfc:	00002517          	auipc	a0,0x2
    80001e00:	2f450513          	addi	a0,a0,756 # 800040f0 <CONSOLE_STATUS+0xe0>
    80001e04:	00001097          	auipc	ra,0x1
    80001e08:	8e8080e7          	jalr	-1816(ra) # 800026ec <panic>

0000000080001e0c <trapinit>:
    80001e0c:	ff010113          	addi	sp,sp,-16
    80001e10:	00813423          	sd	s0,8(sp)
    80001e14:	01010413          	addi	s0,sp,16
    80001e18:	00813403          	ld	s0,8(sp)
    80001e1c:	00002597          	auipc	a1,0x2
    80001e20:	2fc58593          	addi	a1,a1,764 # 80004118 <CONSOLE_STATUS+0x108>
    80001e24:	00004517          	auipc	a0,0x4
    80001e28:	9cc50513          	addi	a0,a0,-1588 # 800057f0 <tickslock>
    80001e2c:	01010113          	addi	sp,sp,16
    80001e30:	00001317          	auipc	t1,0x1
    80001e34:	5c830067          	jr	1480(t1) # 800033f8 <initlock>

0000000080001e38 <trapinithart>:
    80001e38:	ff010113          	addi	sp,sp,-16
    80001e3c:	00813423          	sd	s0,8(sp)
    80001e40:	01010413          	addi	s0,sp,16
    80001e44:	00000797          	auipc	a5,0x0
    80001e48:	2fc78793          	addi	a5,a5,764 # 80002140 <kernelvec>
    80001e4c:	10579073          	csrw	stvec,a5
    80001e50:	00813403          	ld	s0,8(sp)
    80001e54:	01010113          	addi	sp,sp,16
    80001e58:	00008067          	ret

0000000080001e5c <usertrap>:
    80001e5c:	ff010113          	addi	sp,sp,-16
    80001e60:	00813423          	sd	s0,8(sp)
    80001e64:	01010413          	addi	s0,sp,16
    80001e68:	00813403          	ld	s0,8(sp)
    80001e6c:	01010113          	addi	sp,sp,16
    80001e70:	00008067          	ret

0000000080001e74 <usertrapret>:
    80001e74:	ff010113          	addi	sp,sp,-16
    80001e78:	00813423          	sd	s0,8(sp)
    80001e7c:	01010413          	addi	s0,sp,16
    80001e80:	00813403          	ld	s0,8(sp)
    80001e84:	01010113          	addi	sp,sp,16
    80001e88:	00008067          	ret

0000000080001e8c <kerneltrap>:
    80001e8c:	fe010113          	addi	sp,sp,-32
    80001e90:	00813823          	sd	s0,16(sp)
    80001e94:	00113c23          	sd	ra,24(sp)
    80001e98:	00913423          	sd	s1,8(sp)
    80001e9c:	02010413          	addi	s0,sp,32
    80001ea0:	142025f3          	csrr	a1,scause
    80001ea4:	100027f3          	csrr	a5,sstatus
    80001ea8:	0027f793          	andi	a5,a5,2
    80001eac:	10079c63          	bnez	a5,80001fc4 <kerneltrap+0x138>
    80001eb0:	142027f3          	csrr	a5,scause
    80001eb4:	0207ce63          	bltz	a5,80001ef0 <kerneltrap+0x64>
    80001eb8:	00002517          	auipc	a0,0x2
    80001ebc:	2a850513          	addi	a0,a0,680 # 80004160 <CONSOLE_STATUS+0x150>
    80001ec0:	00001097          	auipc	ra,0x1
    80001ec4:	888080e7          	jalr	-1912(ra) # 80002748 <__printf>
    80001ec8:	141025f3          	csrr	a1,sepc
    80001ecc:	14302673          	csrr	a2,stval
    80001ed0:	00002517          	auipc	a0,0x2
    80001ed4:	2a050513          	addi	a0,a0,672 # 80004170 <CONSOLE_STATUS+0x160>
    80001ed8:	00001097          	auipc	ra,0x1
    80001edc:	870080e7          	jalr	-1936(ra) # 80002748 <__printf>
    80001ee0:	00002517          	auipc	a0,0x2
    80001ee4:	2a850513          	addi	a0,a0,680 # 80004188 <CONSOLE_STATUS+0x178>
    80001ee8:	00001097          	auipc	ra,0x1
    80001eec:	804080e7          	jalr	-2044(ra) # 800026ec <panic>
    80001ef0:	0ff7f713          	andi	a4,a5,255
    80001ef4:	00900693          	li	a3,9
    80001ef8:	04d70063          	beq	a4,a3,80001f38 <kerneltrap+0xac>
    80001efc:	fff00713          	li	a4,-1
    80001f00:	03f71713          	slli	a4,a4,0x3f
    80001f04:	00170713          	addi	a4,a4,1
    80001f08:	fae798e3          	bne	a5,a4,80001eb8 <kerneltrap+0x2c>
    80001f0c:	00000097          	auipc	ra,0x0
    80001f10:	e00080e7          	jalr	-512(ra) # 80001d0c <cpuid>
    80001f14:	06050663          	beqz	a0,80001f80 <kerneltrap+0xf4>
    80001f18:	144027f3          	csrr	a5,sip
    80001f1c:	ffd7f793          	andi	a5,a5,-3
    80001f20:	14479073          	csrw	sip,a5
    80001f24:	01813083          	ld	ra,24(sp)
    80001f28:	01013403          	ld	s0,16(sp)
    80001f2c:	00813483          	ld	s1,8(sp)
    80001f30:	02010113          	addi	sp,sp,32
    80001f34:	00008067          	ret
    80001f38:	00000097          	auipc	ra,0x0
    80001f3c:	3cc080e7          	jalr	972(ra) # 80002304 <plic_claim>
    80001f40:	00a00793          	li	a5,10
    80001f44:	00050493          	mv	s1,a0
    80001f48:	06f50863          	beq	a0,a5,80001fb8 <kerneltrap+0x12c>
    80001f4c:	fc050ce3          	beqz	a0,80001f24 <kerneltrap+0x98>
    80001f50:	00050593          	mv	a1,a0
    80001f54:	00002517          	auipc	a0,0x2
    80001f58:	1ec50513          	addi	a0,a0,492 # 80004140 <CONSOLE_STATUS+0x130>
    80001f5c:	00000097          	auipc	ra,0x0
    80001f60:	7ec080e7          	jalr	2028(ra) # 80002748 <__printf>
    80001f64:	01013403          	ld	s0,16(sp)
    80001f68:	01813083          	ld	ra,24(sp)
    80001f6c:	00048513          	mv	a0,s1
    80001f70:	00813483          	ld	s1,8(sp)
    80001f74:	02010113          	addi	sp,sp,32
    80001f78:	00000317          	auipc	t1,0x0
    80001f7c:	3c430067          	jr	964(t1) # 8000233c <plic_complete>
    80001f80:	00004517          	auipc	a0,0x4
    80001f84:	87050513          	addi	a0,a0,-1936 # 800057f0 <tickslock>
    80001f88:	00001097          	auipc	ra,0x1
    80001f8c:	494080e7          	jalr	1172(ra) # 8000341c <acquire>
    80001f90:	00002717          	auipc	a4,0x2
    80001f94:	75470713          	addi	a4,a4,1876 # 800046e4 <ticks>
    80001f98:	00072783          	lw	a5,0(a4)
    80001f9c:	00004517          	auipc	a0,0x4
    80001fa0:	85450513          	addi	a0,a0,-1964 # 800057f0 <tickslock>
    80001fa4:	0017879b          	addiw	a5,a5,1
    80001fa8:	00f72023          	sw	a5,0(a4)
    80001fac:	00001097          	auipc	ra,0x1
    80001fb0:	53c080e7          	jalr	1340(ra) # 800034e8 <release>
    80001fb4:	f65ff06f          	j	80001f18 <kerneltrap+0x8c>
    80001fb8:	00001097          	auipc	ra,0x1
    80001fbc:	098080e7          	jalr	152(ra) # 80003050 <uartintr>
    80001fc0:	fa5ff06f          	j	80001f64 <kerneltrap+0xd8>
    80001fc4:	00002517          	auipc	a0,0x2
    80001fc8:	15c50513          	addi	a0,a0,348 # 80004120 <CONSOLE_STATUS+0x110>
    80001fcc:	00000097          	auipc	ra,0x0
    80001fd0:	720080e7          	jalr	1824(ra) # 800026ec <panic>

0000000080001fd4 <clockintr>:
    80001fd4:	fe010113          	addi	sp,sp,-32
    80001fd8:	00813823          	sd	s0,16(sp)
    80001fdc:	00913423          	sd	s1,8(sp)
    80001fe0:	00113c23          	sd	ra,24(sp)
    80001fe4:	02010413          	addi	s0,sp,32
    80001fe8:	00004497          	auipc	s1,0x4
    80001fec:	80848493          	addi	s1,s1,-2040 # 800057f0 <tickslock>
    80001ff0:	00048513          	mv	a0,s1
    80001ff4:	00001097          	auipc	ra,0x1
    80001ff8:	428080e7          	jalr	1064(ra) # 8000341c <acquire>
    80001ffc:	00002717          	auipc	a4,0x2
    80002000:	6e870713          	addi	a4,a4,1768 # 800046e4 <ticks>
    80002004:	00072783          	lw	a5,0(a4)
    80002008:	01013403          	ld	s0,16(sp)
    8000200c:	01813083          	ld	ra,24(sp)
    80002010:	00048513          	mv	a0,s1
    80002014:	0017879b          	addiw	a5,a5,1
    80002018:	00813483          	ld	s1,8(sp)
    8000201c:	00f72023          	sw	a5,0(a4)
    80002020:	02010113          	addi	sp,sp,32
    80002024:	00001317          	auipc	t1,0x1
    80002028:	4c430067          	jr	1220(t1) # 800034e8 <release>

000000008000202c <devintr>:
    8000202c:	142027f3          	csrr	a5,scause
    80002030:	00000513          	li	a0,0
    80002034:	0007c463          	bltz	a5,8000203c <devintr+0x10>
    80002038:	00008067          	ret
    8000203c:	fe010113          	addi	sp,sp,-32
    80002040:	00813823          	sd	s0,16(sp)
    80002044:	00113c23          	sd	ra,24(sp)
    80002048:	00913423          	sd	s1,8(sp)
    8000204c:	02010413          	addi	s0,sp,32
    80002050:	0ff7f713          	andi	a4,a5,255
    80002054:	00900693          	li	a3,9
    80002058:	04d70c63          	beq	a4,a3,800020b0 <devintr+0x84>
    8000205c:	fff00713          	li	a4,-1
    80002060:	03f71713          	slli	a4,a4,0x3f
    80002064:	00170713          	addi	a4,a4,1
    80002068:	00e78c63          	beq	a5,a4,80002080 <devintr+0x54>
    8000206c:	01813083          	ld	ra,24(sp)
    80002070:	01013403          	ld	s0,16(sp)
    80002074:	00813483          	ld	s1,8(sp)
    80002078:	02010113          	addi	sp,sp,32
    8000207c:	00008067          	ret
    80002080:	00000097          	auipc	ra,0x0
    80002084:	c8c080e7          	jalr	-884(ra) # 80001d0c <cpuid>
    80002088:	06050663          	beqz	a0,800020f4 <devintr+0xc8>
    8000208c:	144027f3          	csrr	a5,sip
    80002090:	ffd7f793          	andi	a5,a5,-3
    80002094:	14479073          	csrw	sip,a5
    80002098:	01813083          	ld	ra,24(sp)
    8000209c:	01013403          	ld	s0,16(sp)
    800020a0:	00813483          	ld	s1,8(sp)
    800020a4:	00200513          	li	a0,2
    800020a8:	02010113          	addi	sp,sp,32
    800020ac:	00008067          	ret
    800020b0:	00000097          	auipc	ra,0x0
    800020b4:	254080e7          	jalr	596(ra) # 80002304 <plic_claim>
    800020b8:	00a00793          	li	a5,10
    800020bc:	00050493          	mv	s1,a0
    800020c0:	06f50663          	beq	a0,a5,8000212c <devintr+0x100>
    800020c4:	00100513          	li	a0,1
    800020c8:	fa0482e3          	beqz	s1,8000206c <devintr+0x40>
    800020cc:	00048593          	mv	a1,s1
    800020d0:	00002517          	auipc	a0,0x2
    800020d4:	07050513          	addi	a0,a0,112 # 80004140 <CONSOLE_STATUS+0x130>
    800020d8:	00000097          	auipc	ra,0x0
    800020dc:	670080e7          	jalr	1648(ra) # 80002748 <__printf>
    800020e0:	00048513          	mv	a0,s1
    800020e4:	00000097          	auipc	ra,0x0
    800020e8:	258080e7          	jalr	600(ra) # 8000233c <plic_complete>
    800020ec:	00100513          	li	a0,1
    800020f0:	f7dff06f          	j	8000206c <devintr+0x40>
    800020f4:	00003517          	auipc	a0,0x3
    800020f8:	6fc50513          	addi	a0,a0,1788 # 800057f0 <tickslock>
    800020fc:	00001097          	auipc	ra,0x1
    80002100:	320080e7          	jalr	800(ra) # 8000341c <acquire>
    80002104:	00002717          	auipc	a4,0x2
    80002108:	5e070713          	addi	a4,a4,1504 # 800046e4 <ticks>
    8000210c:	00072783          	lw	a5,0(a4)
    80002110:	00003517          	auipc	a0,0x3
    80002114:	6e050513          	addi	a0,a0,1760 # 800057f0 <tickslock>
    80002118:	0017879b          	addiw	a5,a5,1
    8000211c:	00f72023          	sw	a5,0(a4)
    80002120:	00001097          	auipc	ra,0x1
    80002124:	3c8080e7          	jalr	968(ra) # 800034e8 <release>
    80002128:	f65ff06f          	j	8000208c <devintr+0x60>
    8000212c:	00001097          	auipc	ra,0x1
    80002130:	f24080e7          	jalr	-220(ra) # 80003050 <uartintr>
    80002134:	fadff06f          	j	800020e0 <devintr+0xb4>
	...

0000000080002140 <kernelvec>:
    80002140:	f0010113          	addi	sp,sp,-256
    80002144:	00113023          	sd	ra,0(sp)
    80002148:	00213423          	sd	sp,8(sp)
    8000214c:	00313823          	sd	gp,16(sp)
    80002150:	00413c23          	sd	tp,24(sp)
    80002154:	02513023          	sd	t0,32(sp)
    80002158:	02613423          	sd	t1,40(sp)
    8000215c:	02713823          	sd	t2,48(sp)
    80002160:	02813c23          	sd	s0,56(sp)
    80002164:	04913023          	sd	s1,64(sp)
    80002168:	04a13423          	sd	a0,72(sp)
    8000216c:	04b13823          	sd	a1,80(sp)
    80002170:	04c13c23          	sd	a2,88(sp)
    80002174:	06d13023          	sd	a3,96(sp)
    80002178:	06e13423          	sd	a4,104(sp)
    8000217c:	06f13823          	sd	a5,112(sp)
    80002180:	07013c23          	sd	a6,120(sp)
    80002184:	09113023          	sd	a7,128(sp)
    80002188:	09213423          	sd	s2,136(sp)
    8000218c:	09313823          	sd	s3,144(sp)
    80002190:	09413c23          	sd	s4,152(sp)
    80002194:	0b513023          	sd	s5,160(sp)
    80002198:	0b613423          	sd	s6,168(sp)
    8000219c:	0b713823          	sd	s7,176(sp)
    800021a0:	0b813c23          	sd	s8,184(sp)
    800021a4:	0d913023          	sd	s9,192(sp)
    800021a8:	0da13423          	sd	s10,200(sp)
    800021ac:	0db13823          	sd	s11,208(sp)
    800021b0:	0dc13c23          	sd	t3,216(sp)
    800021b4:	0fd13023          	sd	t4,224(sp)
    800021b8:	0fe13423          	sd	t5,232(sp)
    800021bc:	0ff13823          	sd	t6,240(sp)
    800021c0:	ccdff0ef          	jal	ra,80001e8c <kerneltrap>
    800021c4:	00013083          	ld	ra,0(sp)
    800021c8:	00813103          	ld	sp,8(sp)
    800021cc:	01013183          	ld	gp,16(sp)
    800021d0:	02013283          	ld	t0,32(sp)
    800021d4:	02813303          	ld	t1,40(sp)
    800021d8:	03013383          	ld	t2,48(sp)
    800021dc:	03813403          	ld	s0,56(sp)
    800021e0:	04013483          	ld	s1,64(sp)
    800021e4:	04813503          	ld	a0,72(sp)
    800021e8:	05013583          	ld	a1,80(sp)
    800021ec:	05813603          	ld	a2,88(sp)
    800021f0:	06013683          	ld	a3,96(sp)
    800021f4:	06813703          	ld	a4,104(sp)
    800021f8:	07013783          	ld	a5,112(sp)
    800021fc:	07813803          	ld	a6,120(sp)
    80002200:	08013883          	ld	a7,128(sp)
    80002204:	08813903          	ld	s2,136(sp)
    80002208:	09013983          	ld	s3,144(sp)
    8000220c:	09813a03          	ld	s4,152(sp)
    80002210:	0a013a83          	ld	s5,160(sp)
    80002214:	0a813b03          	ld	s6,168(sp)
    80002218:	0b013b83          	ld	s7,176(sp)
    8000221c:	0b813c03          	ld	s8,184(sp)
    80002220:	0c013c83          	ld	s9,192(sp)
    80002224:	0c813d03          	ld	s10,200(sp)
    80002228:	0d013d83          	ld	s11,208(sp)
    8000222c:	0d813e03          	ld	t3,216(sp)
    80002230:	0e013e83          	ld	t4,224(sp)
    80002234:	0e813f03          	ld	t5,232(sp)
    80002238:	0f013f83          	ld	t6,240(sp)
    8000223c:	10010113          	addi	sp,sp,256
    80002240:	10200073          	sret
    80002244:	00000013          	nop
    80002248:	00000013          	nop
    8000224c:	00000013          	nop

0000000080002250 <timervec>:
    80002250:	34051573          	csrrw	a0,mscratch,a0
    80002254:	00b53023          	sd	a1,0(a0)
    80002258:	00c53423          	sd	a2,8(a0)
    8000225c:	00d53823          	sd	a3,16(a0)
    80002260:	01853583          	ld	a1,24(a0)
    80002264:	02053603          	ld	a2,32(a0)
    80002268:	0005b683          	ld	a3,0(a1)
    8000226c:	00c686b3          	add	a3,a3,a2
    80002270:	00d5b023          	sd	a3,0(a1)
    80002274:	00200593          	li	a1,2
    80002278:	14459073          	csrw	sip,a1
    8000227c:	01053683          	ld	a3,16(a0)
    80002280:	00853603          	ld	a2,8(a0)
    80002284:	00053583          	ld	a1,0(a0)
    80002288:	34051573          	csrrw	a0,mscratch,a0
    8000228c:	30200073          	mret

0000000080002290 <plicinit>:
    80002290:	ff010113          	addi	sp,sp,-16
    80002294:	00813423          	sd	s0,8(sp)
    80002298:	01010413          	addi	s0,sp,16
    8000229c:	00813403          	ld	s0,8(sp)
    800022a0:	0c0007b7          	lui	a5,0xc000
    800022a4:	00100713          	li	a4,1
    800022a8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    800022ac:	00e7a223          	sw	a4,4(a5)
    800022b0:	01010113          	addi	sp,sp,16
    800022b4:	00008067          	ret

00000000800022b8 <plicinithart>:
    800022b8:	ff010113          	addi	sp,sp,-16
    800022bc:	00813023          	sd	s0,0(sp)
    800022c0:	00113423          	sd	ra,8(sp)
    800022c4:	01010413          	addi	s0,sp,16
    800022c8:	00000097          	auipc	ra,0x0
    800022cc:	a44080e7          	jalr	-1468(ra) # 80001d0c <cpuid>
    800022d0:	0085171b          	slliw	a4,a0,0x8
    800022d4:	0c0027b7          	lui	a5,0xc002
    800022d8:	00e787b3          	add	a5,a5,a4
    800022dc:	40200713          	li	a4,1026
    800022e0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    800022e4:	00813083          	ld	ra,8(sp)
    800022e8:	00013403          	ld	s0,0(sp)
    800022ec:	00d5151b          	slliw	a0,a0,0xd
    800022f0:	0c2017b7          	lui	a5,0xc201
    800022f4:	00a78533          	add	a0,a5,a0
    800022f8:	00052023          	sw	zero,0(a0)
    800022fc:	01010113          	addi	sp,sp,16
    80002300:	00008067          	ret

0000000080002304 <plic_claim>:
    80002304:	ff010113          	addi	sp,sp,-16
    80002308:	00813023          	sd	s0,0(sp)
    8000230c:	00113423          	sd	ra,8(sp)
    80002310:	01010413          	addi	s0,sp,16
    80002314:	00000097          	auipc	ra,0x0
    80002318:	9f8080e7          	jalr	-1544(ra) # 80001d0c <cpuid>
    8000231c:	00813083          	ld	ra,8(sp)
    80002320:	00013403          	ld	s0,0(sp)
    80002324:	00d5151b          	slliw	a0,a0,0xd
    80002328:	0c2017b7          	lui	a5,0xc201
    8000232c:	00a78533          	add	a0,a5,a0
    80002330:	00452503          	lw	a0,4(a0)
    80002334:	01010113          	addi	sp,sp,16
    80002338:	00008067          	ret

000000008000233c <plic_complete>:
    8000233c:	fe010113          	addi	sp,sp,-32
    80002340:	00813823          	sd	s0,16(sp)
    80002344:	00913423          	sd	s1,8(sp)
    80002348:	00113c23          	sd	ra,24(sp)
    8000234c:	02010413          	addi	s0,sp,32
    80002350:	00050493          	mv	s1,a0
    80002354:	00000097          	auipc	ra,0x0
    80002358:	9b8080e7          	jalr	-1608(ra) # 80001d0c <cpuid>
    8000235c:	01813083          	ld	ra,24(sp)
    80002360:	01013403          	ld	s0,16(sp)
    80002364:	00d5179b          	slliw	a5,a0,0xd
    80002368:	0c201737          	lui	a4,0xc201
    8000236c:	00f707b3          	add	a5,a4,a5
    80002370:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002374:	00813483          	ld	s1,8(sp)
    80002378:	02010113          	addi	sp,sp,32
    8000237c:	00008067          	ret

0000000080002380 <consolewrite>:
    80002380:	fb010113          	addi	sp,sp,-80
    80002384:	04813023          	sd	s0,64(sp)
    80002388:	04113423          	sd	ra,72(sp)
    8000238c:	02913c23          	sd	s1,56(sp)
    80002390:	03213823          	sd	s2,48(sp)
    80002394:	03313423          	sd	s3,40(sp)
    80002398:	03413023          	sd	s4,32(sp)
    8000239c:	01513c23          	sd	s5,24(sp)
    800023a0:	05010413          	addi	s0,sp,80
    800023a4:	06c05c63          	blez	a2,8000241c <consolewrite+0x9c>
    800023a8:	00060993          	mv	s3,a2
    800023ac:	00050a13          	mv	s4,a0
    800023b0:	00058493          	mv	s1,a1
    800023b4:	00000913          	li	s2,0
    800023b8:	fff00a93          	li	s5,-1
    800023bc:	01c0006f          	j	800023d8 <consolewrite+0x58>
    800023c0:	fbf44503          	lbu	a0,-65(s0)
    800023c4:	0019091b          	addiw	s2,s2,1
    800023c8:	00148493          	addi	s1,s1,1
    800023cc:	00001097          	auipc	ra,0x1
    800023d0:	a9c080e7          	jalr	-1380(ra) # 80002e68 <uartputc>
    800023d4:	03298063          	beq	s3,s2,800023f4 <consolewrite+0x74>
    800023d8:	00048613          	mv	a2,s1
    800023dc:	00100693          	li	a3,1
    800023e0:	000a0593          	mv	a1,s4
    800023e4:	fbf40513          	addi	a0,s0,-65
    800023e8:	00000097          	auipc	ra,0x0
    800023ec:	9dc080e7          	jalr	-1572(ra) # 80001dc4 <either_copyin>
    800023f0:	fd5518e3          	bne	a0,s5,800023c0 <consolewrite+0x40>
    800023f4:	04813083          	ld	ra,72(sp)
    800023f8:	04013403          	ld	s0,64(sp)
    800023fc:	03813483          	ld	s1,56(sp)
    80002400:	02813983          	ld	s3,40(sp)
    80002404:	02013a03          	ld	s4,32(sp)
    80002408:	01813a83          	ld	s5,24(sp)
    8000240c:	00090513          	mv	a0,s2
    80002410:	03013903          	ld	s2,48(sp)
    80002414:	05010113          	addi	sp,sp,80
    80002418:	00008067          	ret
    8000241c:	00000913          	li	s2,0
    80002420:	fd5ff06f          	j	800023f4 <consolewrite+0x74>

0000000080002424 <consoleread>:
    80002424:	f9010113          	addi	sp,sp,-112
    80002428:	06813023          	sd	s0,96(sp)
    8000242c:	04913c23          	sd	s1,88(sp)
    80002430:	05213823          	sd	s2,80(sp)
    80002434:	05313423          	sd	s3,72(sp)
    80002438:	05413023          	sd	s4,64(sp)
    8000243c:	03513c23          	sd	s5,56(sp)
    80002440:	03613823          	sd	s6,48(sp)
    80002444:	03713423          	sd	s7,40(sp)
    80002448:	03813023          	sd	s8,32(sp)
    8000244c:	06113423          	sd	ra,104(sp)
    80002450:	01913c23          	sd	s9,24(sp)
    80002454:	07010413          	addi	s0,sp,112
    80002458:	00060b93          	mv	s7,a2
    8000245c:	00050913          	mv	s2,a0
    80002460:	00058c13          	mv	s8,a1
    80002464:	00060b1b          	sext.w	s6,a2
    80002468:	00003497          	auipc	s1,0x3
    8000246c:	3a048493          	addi	s1,s1,928 # 80005808 <cons>
    80002470:	00400993          	li	s3,4
    80002474:	fff00a13          	li	s4,-1
    80002478:	00a00a93          	li	s5,10
    8000247c:	05705e63          	blez	s7,800024d8 <consoleread+0xb4>
    80002480:	09c4a703          	lw	a4,156(s1)
    80002484:	0984a783          	lw	a5,152(s1)
    80002488:	0007071b          	sext.w	a4,a4
    8000248c:	08e78463          	beq	a5,a4,80002514 <consoleread+0xf0>
    80002490:	07f7f713          	andi	a4,a5,127
    80002494:	00e48733          	add	a4,s1,a4
    80002498:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000249c:	0017869b          	addiw	a3,a5,1
    800024a0:	08d4ac23          	sw	a3,152(s1)
    800024a4:	00070c9b          	sext.w	s9,a4
    800024a8:	0b370663          	beq	a4,s3,80002554 <consoleread+0x130>
    800024ac:	00100693          	li	a3,1
    800024b0:	f9f40613          	addi	a2,s0,-97
    800024b4:	000c0593          	mv	a1,s8
    800024b8:	00090513          	mv	a0,s2
    800024bc:	f8e40fa3          	sb	a4,-97(s0)
    800024c0:	00000097          	auipc	ra,0x0
    800024c4:	8b8080e7          	jalr	-1864(ra) # 80001d78 <either_copyout>
    800024c8:	01450863          	beq	a0,s4,800024d8 <consoleread+0xb4>
    800024cc:	001c0c13          	addi	s8,s8,1
    800024d0:	fffb8b9b          	addiw	s7,s7,-1
    800024d4:	fb5c94e3          	bne	s9,s5,8000247c <consoleread+0x58>
    800024d8:	000b851b          	sext.w	a0,s7
    800024dc:	06813083          	ld	ra,104(sp)
    800024e0:	06013403          	ld	s0,96(sp)
    800024e4:	05813483          	ld	s1,88(sp)
    800024e8:	05013903          	ld	s2,80(sp)
    800024ec:	04813983          	ld	s3,72(sp)
    800024f0:	04013a03          	ld	s4,64(sp)
    800024f4:	03813a83          	ld	s5,56(sp)
    800024f8:	02813b83          	ld	s7,40(sp)
    800024fc:	02013c03          	ld	s8,32(sp)
    80002500:	01813c83          	ld	s9,24(sp)
    80002504:	40ab053b          	subw	a0,s6,a0
    80002508:	03013b03          	ld	s6,48(sp)
    8000250c:	07010113          	addi	sp,sp,112
    80002510:	00008067          	ret
    80002514:	00001097          	auipc	ra,0x1
    80002518:	1d8080e7          	jalr	472(ra) # 800036ec <push_on>
    8000251c:	0984a703          	lw	a4,152(s1)
    80002520:	09c4a783          	lw	a5,156(s1)
    80002524:	0007879b          	sext.w	a5,a5
    80002528:	fef70ce3          	beq	a4,a5,80002520 <consoleread+0xfc>
    8000252c:	00001097          	auipc	ra,0x1
    80002530:	234080e7          	jalr	564(ra) # 80003760 <pop_on>
    80002534:	0984a783          	lw	a5,152(s1)
    80002538:	07f7f713          	andi	a4,a5,127
    8000253c:	00e48733          	add	a4,s1,a4
    80002540:	01874703          	lbu	a4,24(a4)
    80002544:	0017869b          	addiw	a3,a5,1
    80002548:	08d4ac23          	sw	a3,152(s1)
    8000254c:	00070c9b          	sext.w	s9,a4
    80002550:	f5371ee3          	bne	a4,s3,800024ac <consoleread+0x88>
    80002554:	000b851b          	sext.w	a0,s7
    80002558:	f96bf2e3          	bgeu	s7,s6,800024dc <consoleread+0xb8>
    8000255c:	08f4ac23          	sw	a5,152(s1)
    80002560:	f7dff06f          	j	800024dc <consoleread+0xb8>

0000000080002564 <consputc>:
    80002564:	10000793          	li	a5,256
    80002568:	00f50663          	beq	a0,a5,80002574 <consputc+0x10>
    8000256c:	00001317          	auipc	t1,0x1
    80002570:	9f430067          	jr	-1548(t1) # 80002f60 <uartputc_sync>
    80002574:	ff010113          	addi	sp,sp,-16
    80002578:	00113423          	sd	ra,8(sp)
    8000257c:	00813023          	sd	s0,0(sp)
    80002580:	01010413          	addi	s0,sp,16
    80002584:	00800513          	li	a0,8
    80002588:	00001097          	auipc	ra,0x1
    8000258c:	9d8080e7          	jalr	-1576(ra) # 80002f60 <uartputc_sync>
    80002590:	02000513          	li	a0,32
    80002594:	00001097          	auipc	ra,0x1
    80002598:	9cc080e7          	jalr	-1588(ra) # 80002f60 <uartputc_sync>
    8000259c:	00013403          	ld	s0,0(sp)
    800025a0:	00813083          	ld	ra,8(sp)
    800025a4:	00800513          	li	a0,8
    800025a8:	01010113          	addi	sp,sp,16
    800025ac:	00001317          	auipc	t1,0x1
    800025b0:	9b430067          	jr	-1612(t1) # 80002f60 <uartputc_sync>

00000000800025b4 <consoleintr>:
    800025b4:	fe010113          	addi	sp,sp,-32
    800025b8:	00813823          	sd	s0,16(sp)
    800025bc:	00913423          	sd	s1,8(sp)
    800025c0:	01213023          	sd	s2,0(sp)
    800025c4:	00113c23          	sd	ra,24(sp)
    800025c8:	02010413          	addi	s0,sp,32
    800025cc:	00003917          	auipc	s2,0x3
    800025d0:	23c90913          	addi	s2,s2,572 # 80005808 <cons>
    800025d4:	00050493          	mv	s1,a0
    800025d8:	00090513          	mv	a0,s2
    800025dc:	00001097          	auipc	ra,0x1
    800025e0:	e40080e7          	jalr	-448(ra) # 8000341c <acquire>
    800025e4:	02048c63          	beqz	s1,8000261c <consoleintr+0x68>
    800025e8:	0a092783          	lw	a5,160(s2)
    800025ec:	09892703          	lw	a4,152(s2)
    800025f0:	07f00693          	li	a3,127
    800025f4:	40e7873b          	subw	a4,a5,a4
    800025f8:	02e6e263          	bltu	a3,a4,8000261c <consoleintr+0x68>
    800025fc:	00d00713          	li	a4,13
    80002600:	04e48063          	beq	s1,a4,80002640 <consoleintr+0x8c>
    80002604:	07f7f713          	andi	a4,a5,127
    80002608:	00e90733          	add	a4,s2,a4
    8000260c:	0017879b          	addiw	a5,a5,1
    80002610:	0af92023          	sw	a5,160(s2)
    80002614:	00970c23          	sb	s1,24(a4)
    80002618:	08f92e23          	sw	a5,156(s2)
    8000261c:	01013403          	ld	s0,16(sp)
    80002620:	01813083          	ld	ra,24(sp)
    80002624:	00813483          	ld	s1,8(sp)
    80002628:	00013903          	ld	s2,0(sp)
    8000262c:	00003517          	auipc	a0,0x3
    80002630:	1dc50513          	addi	a0,a0,476 # 80005808 <cons>
    80002634:	02010113          	addi	sp,sp,32
    80002638:	00001317          	auipc	t1,0x1
    8000263c:	eb030067          	jr	-336(t1) # 800034e8 <release>
    80002640:	00a00493          	li	s1,10
    80002644:	fc1ff06f          	j	80002604 <consoleintr+0x50>

0000000080002648 <consoleinit>:
    80002648:	fe010113          	addi	sp,sp,-32
    8000264c:	00113c23          	sd	ra,24(sp)
    80002650:	00813823          	sd	s0,16(sp)
    80002654:	00913423          	sd	s1,8(sp)
    80002658:	02010413          	addi	s0,sp,32
    8000265c:	00003497          	auipc	s1,0x3
    80002660:	1ac48493          	addi	s1,s1,428 # 80005808 <cons>
    80002664:	00048513          	mv	a0,s1
    80002668:	00002597          	auipc	a1,0x2
    8000266c:	b3058593          	addi	a1,a1,-1232 # 80004198 <CONSOLE_STATUS+0x188>
    80002670:	00001097          	auipc	ra,0x1
    80002674:	d88080e7          	jalr	-632(ra) # 800033f8 <initlock>
    80002678:	00000097          	auipc	ra,0x0
    8000267c:	7ac080e7          	jalr	1964(ra) # 80002e24 <uartinit>
    80002680:	01813083          	ld	ra,24(sp)
    80002684:	01013403          	ld	s0,16(sp)
    80002688:	00000797          	auipc	a5,0x0
    8000268c:	d9c78793          	addi	a5,a5,-612 # 80002424 <consoleread>
    80002690:	0af4bc23          	sd	a5,184(s1)
    80002694:	00000797          	auipc	a5,0x0
    80002698:	cec78793          	addi	a5,a5,-788 # 80002380 <consolewrite>
    8000269c:	0cf4b023          	sd	a5,192(s1)
    800026a0:	00813483          	ld	s1,8(sp)
    800026a4:	02010113          	addi	sp,sp,32
    800026a8:	00008067          	ret

00000000800026ac <console_read>:
    800026ac:	ff010113          	addi	sp,sp,-16
    800026b0:	00813423          	sd	s0,8(sp)
    800026b4:	01010413          	addi	s0,sp,16
    800026b8:	00813403          	ld	s0,8(sp)
    800026bc:	00003317          	auipc	t1,0x3
    800026c0:	20433303          	ld	t1,516(t1) # 800058c0 <devsw+0x10>
    800026c4:	01010113          	addi	sp,sp,16
    800026c8:	00030067          	jr	t1

00000000800026cc <console_write>:
    800026cc:	ff010113          	addi	sp,sp,-16
    800026d0:	00813423          	sd	s0,8(sp)
    800026d4:	01010413          	addi	s0,sp,16
    800026d8:	00813403          	ld	s0,8(sp)
    800026dc:	00003317          	auipc	t1,0x3
    800026e0:	1ec33303          	ld	t1,492(t1) # 800058c8 <devsw+0x18>
    800026e4:	01010113          	addi	sp,sp,16
    800026e8:	00030067          	jr	t1

00000000800026ec <panic>:
    800026ec:	fe010113          	addi	sp,sp,-32
    800026f0:	00113c23          	sd	ra,24(sp)
    800026f4:	00813823          	sd	s0,16(sp)
    800026f8:	00913423          	sd	s1,8(sp)
    800026fc:	02010413          	addi	s0,sp,32
    80002700:	00050493          	mv	s1,a0
    80002704:	00002517          	auipc	a0,0x2
    80002708:	a9c50513          	addi	a0,a0,-1380 # 800041a0 <CONSOLE_STATUS+0x190>
    8000270c:	00003797          	auipc	a5,0x3
    80002710:	2407ae23          	sw	zero,604(a5) # 80005968 <pr+0x18>
    80002714:	00000097          	auipc	ra,0x0
    80002718:	034080e7          	jalr	52(ra) # 80002748 <__printf>
    8000271c:	00048513          	mv	a0,s1
    80002720:	00000097          	auipc	ra,0x0
    80002724:	028080e7          	jalr	40(ra) # 80002748 <__printf>
    80002728:	00002517          	auipc	a0,0x2
    8000272c:	a5850513          	addi	a0,a0,-1448 # 80004180 <CONSOLE_STATUS+0x170>
    80002730:	00000097          	auipc	ra,0x0
    80002734:	018080e7          	jalr	24(ra) # 80002748 <__printf>
    80002738:	00100793          	li	a5,1
    8000273c:	00002717          	auipc	a4,0x2
    80002740:	faf72623          	sw	a5,-84(a4) # 800046e8 <panicked>
    80002744:	0000006f          	j	80002744 <panic+0x58>

0000000080002748 <__printf>:
    80002748:	f3010113          	addi	sp,sp,-208
    8000274c:	08813023          	sd	s0,128(sp)
    80002750:	07313423          	sd	s3,104(sp)
    80002754:	09010413          	addi	s0,sp,144
    80002758:	05813023          	sd	s8,64(sp)
    8000275c:	08113423          	sd	ra,136(sp)
    80002760:	06913c23          	sd	s1,120(sp)
    80002764:	07213823          	sd	s2,112(sp)
    80002768:	07413023          	sd	s4,96(sp)
    8000276c:	05513c23          	sd	s5,88(sp)
    80002770:	05613823          	sd	s6,80(sp)
    80002774:	05713423          	sd	s7,72(sp)
    80002778:	03913c23          	sd	s9,56(sp)
    8000277c:	03a13823          	sd	s10,48(sp)
    80002780:	03b13423          	sd	s11,40(sp)
    80002784:	00003317          	auipc	t1,0x3
    80002788:	1cc30313          	addi	t1,t1,460 # 80005950 <pr>
    8000278c:	01832c03          	lw	s8,24(t1)
    80002790:	00b43423          	sd	a1,8(s0)
    80002794:	00c43823          	sd	a2,16(s0)
    80002798:	00d43c23          	sd	a3,24(s0)
    8000279c:	02e43023          	sd	a4,32(s0)
    800027a0:	02f43423          	sd	a5,40(s0)
    800027a4:	03043823          	sd	a6,48(s0)
    800027a8:	03143c23          	sd	a7,56(s0)
    800027ac:	00050993          	mv	s3,a0
    800027b0:	4a0c1663          	bnez	s8,80002c5c <__printf+0x514>
    800027b4:	60098c63          	beqz	s3,80002dcc <__printf+0x684>
    800027b8:	0009c503          	lbu	a0,0(s3)
    800027bc:	00840793          	addi	a5,s0,8
    800027c0:	f6f43c23          	sd	a5,-136(s0)
    800027c4:	00000493          	li	s1,0
    800027c8:	22050063          	beqz	a0,800029e8 <__printf+0x2a0>
    800027cc:	00002a37          	lui	s4,0x2
    800027d0:	00018ab7          	lui	s5,0x18
    800027d4:	000f4b37          	lui	s6,0xf4
    800027d8:	00989bb7          	lui	s7,0x989
    800027dc:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800027e0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800027e4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800027e8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800027ec:	00148c9b          	addiw	s9,s1,1
    800027f0:	02500793          	li	a5,37
    800027f4:	01998933          	add	s2,s3,s9
    800027f8:	38f51263          	bne	a0,a5,80002b7c <__printf+0x434>
    800027fc:	00094783          	lbu	a5,0(s2)
    80002800:	00078c9b          	sext.w	s9,a5
    80002804:	1e078263          	beqz	a5,800029e8 <__printf+0x2a0>
    80002808:	0024849b          	addiw	s1,s1,2
    8000280c:	07000713          	li	a4,112
    80002810:	00998933          	add	s2,s3,s1
    80002814:	38e78a63          	beq	a5,a4,80002ba8 <__printf+0x460>
    80002818:	20f76863          	bltu	a4,a5,80002a28 <__printf+0x2e0>
    8000281c:	42a78863          	beq	a5,a0,80002c4c <__printf+0x504>
    80002820:	06400713          	li	a4,100
    80002824:	40e79663          	bne	a5,a4,80002c30 <__printf+0x4e8>
    80002828:	f7843783          	ld	a5,-136(s0)
    8000282c:	0007a603          	lw	a2,0(a5)
    80002830:	00878793          	addi	a5,a5,8
    80002834:	f6f43c23          	sd	a5,-136(s0)
    80002838:	42064a63          	bltz	a2,80002c6c <__printf+0x524>
    8000283c:	00a00713          	li	a4,10
    80002840:	02e677bb          	remuw	a5,a2,a4
    80002844:	00002d97          	auipc	s11,0x2
    80002848:	984d8d93          	addi	s11,s11,-1660 # 800041c8 <digits>
    8000284c:	00900593          	li	a1,9
    80002850:	0006051b          	sext.w	a0,a2
    80002854:	00000c93          	li	s9,0
    80002858:	02079793          	slli	a5,a5,0x20
    8000285c:	0207d793          	srli	a5,a5,0x20
    80002860:	00fd87b3          	add	a5,s11,a5
    80002864:	0007c783          	lbu	a5,0(a5)
    80002868:	02e656bb          	divuw	a3,a2,a4
    8000286c:	f8f40023          	sb	a5,-128(s0)
    80002870:	14c5d863          	bge	a1,a2,800029c0 <__printf+0x278>
    80002874:	06300593          	li	a1,99
    80002878:	00100c93          	li	s9,1
    8000287c:	02e6f7bb          	remuw	a5,a3,a4
    80002880:	02079793          	slli	a5,a5,0x20
    80002884:	0207d793          	srli	a5,a5,0x20
    80002888:	00fd87b3          	add	a5,s11,a5
    8000288c:	0007c783          	lbu	a5,0(a5)
    80002890:	02e6d73b          	divuw	a4,a3,a4
    80002894:	f8f400a3          	sb	a5,-127(s0)
    80002898:	12a5f463          	bgeu	a1,a0,800029c0 <__printf+0x278>
    8000289c:	00a00693          	li	a3,10
    800028a0:	00900593          	li	a1,9
    800028a4:	02d777bb          	remuw	a5,a4,a3
    800028a8:	02079793          	slli	a5,a5,0x20
    800028ac:	0207d793          	srli	a5,a5,0x20
    800028b0:	00fd87b3          	add	a5,s11,a5
    800028b4:	0007c503          	lbu	a0,0(a5)
    800028b8:	02d757bb          	divuw	a5,a4,a3
    800028bc:	f8a40123          	sb	a0,-126(s0)
    800028c0:	48e5f263          	bgeu	a1,a4,80002d44 <__printf+0x5fc>
    800028c4:	06300513          	li	a0,99
    800028c8:	02d7f5bb          	remuw	a1,a5,a3
    800028cc:	02059593          	slli	a1,a1,0x20
    800028d0:	0205d593          	srli	a1,a1,0x20
    800028d4:	00bd85b3          	add	a1,s11,a1
    800028d8:	0005c583          	lbu	a1,0(a1)
    800028dc:	02d7d7bb          	divuw	a5,a5,a3
    800028e0:	f8b401a3          	sb	a1,-125(s0)
    800028e4:	48e57263          	bgeu	a0,a4,80002d68 <__printf+0x620>
    800028e8:	3e700513          	li	a0,999
    800028ec:	02d7f5bb          	remuw	a1,a5,a3
    800028f0:	02059593          	slli	a1,a1,0x20
    800028f4:	0205d593          	srli	a1,a1,0x20
    800028f8:	00bd85b3          	add	a1,s11,a1
    800028fc:	0005c583          	lbu	a1,0(a1)
    80002900:	02d7d7bb          	divuw	a5,a5,a3
    80002904:	f8b40223          	sb	a1,-124(s0)
    80002908:	46e57663          	bgeu	a0,a4,80002d74 <__printf+0x62c>
    8000290c:	02d7f5bb          	remuw	a1,a5,a3
    80002910:	02059593          	slli	a1,a1,0x20
    80002914:	0205d593          	srli	a1,a1,0x20
    80002918:	00bd85b3          	add	a1,s11,a1
    8000291c:	0005c583          	lbu	a1,0(a1)
    80002920:	02d7d7bb          	divuw	a5,a5,a3
    80002924:	f8b402a3          	sb	a1,-123(s0)
    80002928:	46ea7863          	bgeu	s4,a4,80002d98 <__printf+0x650>
    8000292c:	02d7f5bb          	remuw	a1,a5,a3
    80002930:	02059593          	slli	a1,a1,0x20
    80002934:	0205d593          	srli	a1,a1,0x20
    80002938:	00bd85b3          	add	a1,s11,a1
    8000293c:	0005c583          	lbu	a1,0(a1)
    80002940:	02d7d7bb          	divuw	a5,a5,a3
    80002944:	f8b40323          	sb	a1,-122(s0)
    80002948:	3eeaf863          	bgeu	s5,a4,80002d38 <__printf+0x5f0>
    8000294c:	02d7f5bb          	remuw	a1,a5,a3
    80002950:	02059593          	slli	a1,a1,0x20
    80002954:	0205d593          	srli	a1,a1,0x20
    80002958:	00bd85b3          	add	a1,s11,a1
    8000295c:	0005c583          	lbu	a1,0(a1)
    80002960:	02d7d7bb          	divuw	a5,a5,a3
    80002964:	f8b403a3          	sb	a1,-121(s0)
    80002968:	42eb7e63          	bgeu	s6,a4,80002da4 <__printf+0x65c>
    8000296c:	02d7f5bb          	remuw	a1,a5,a3
    80002970:	02059593          	slli	a1,a1,0x20
    80002974:	0205d593          	srli	a1,a1,0x20
    80002978:	00bd85b3          	add	a1,s11,a1
    8000297c:	0005c583          	lbu	a1,0(a1)
    80002980:	02d7d7bb          	divuw	a5,a5,a3
    80002984:	f8b40423          	sb	a1,-120(s0)
    80002988:	42ebfc63          	bgeu	s7,a4,80002dc0 <__printf+0x678>
    8000298c:	02079793          	slli	a5,a5,0x20
    80002990:	0207d793          	srli	a5,a5,0x20
    80002994:	00fd8db3          	add	s11,s11,a5
    80002998:	000dc703          	lbu	a4,0(s11)
    8000299c:	00a00793          	li	a5,10
    800029a0:	00900c93          	li	s9,9
    800029a4:	f8e404a3          	sb	a4,-119(s0)
    800029a8:	00065c63          	bgez	a2,800029c0 <__printf+0x278>
    800029ac:	f9040713          	addi	a4,s0,-112
    800029b0:	00f70733          	add	a4,a4,a5
    800029b4:	02d00693          	li	a3,45
    800029b8:	fed70823          	sb	a3,-16(a4)
    800029bc:	00078c93          	mv	s9,a5
    800029c0:	f8040793          	addi	a5,s0,-128
    800029c4:	01978cb3          	add	s9,a5,s9
    800029c8:	f7f40d13          	addi	s10,s0,-129
    800029cc:	000cc503          	lbu	a0,0(s9)
    800029d0:	fffc8c93          	addi	s9,s9,-1
    800029d4:	00000097          	auipc	ra,0x0
    800029d8:	b90080e7          	jalr	-1136(ra) # 80002564 <consputc>
    800029dc:	ffac98e3          	bne	s9,s10,800029cc <__printf+0x284>
    800029e0:	00094503          	lbu	a0,0(s2)
    800029e4:	e00514e3          	bnez	a0,800027ec <__printf+0xa4>
    800029e8:	1a0c1663          	bnez	s8,80002b94 <__printf+0x44c>
    800029ec:	08813083          	ld	ra,136(sp)
    800029f0:	08013403          	ld	s0,128(sp)
    800029f4:	07813483          	ld	s1,120(sp)
    800029f8:	07013903          	ld	s2,112(sp)
    800029fc:	06813983          	ld	s3,104(sp)
    80002a00:	06013a03          	ld	s4,96(sp)
    80002a04:	05813a83          	ld	s5,88(sp)
    80002a08:	05013b03          	ld	s6,80(sp)
    80002a0c:	04813b83          	ld	s7,72(sp)
    80002a10:	04013c03          	ld	s8,64(sp)
    80002a14:	03813c83          	ld	s9,56(sp)
    80002a18:	03013d03          	ld	s10,48(sp)
    80002a1c:	02813d83          	ld	s11,40(sp)
    80002a20:	0d010113          	addi	sp,sp,208
    80002a24:	00008067          	ret
    80002a28:	07300713          	li	a4,115
    80002a2c:	1ce78a63          	beq	a5,a4,80002c00 <__printf+0x4b8>
    80002a30:	07800713          	li	a4,120
    80002a34:	1ee79e63          	bne	a5,a4,80002c30 <__printf+0x4e8>
    80002a38:	f7843783          	ld	a5,-136(s0)
    80002a3c:	0007a703          	lw	a4,0(a5)
    80002a40:	00878793          	addi	a5,a5,8
    80002a44:	f6f43c23          	sd	a5,-136(s0)
    80002a48:	28074263          	bltz	a4,80002ccc <__printf+0x584>
    80002a4c:	00001d97          	auipc	s11,0x1
    80002a50:	77cd8d93          	addi	s11,s11,1916 # 800041c8 <digits>
    80002a54:	00f77793          	andi	a5,a4,15
    80002a58:	00fd87b3          	add	a5,s11,a5
    80002a5c:	0007c683          	lbu	a3,0(a5)
    80002a60:	00f00613          	li	a2,15
    80002a64:	0007079b          	sext.w	a5,a4
    80002a68:	f8d40023          	sb	a3,-128(s0)
    80002a6c:	0047559b          	srliw	a1,a4,0x4
    80002a70:	0047569b          	srliw	a3,a4,0x4
    80002a74:	00000c93          	li	s9,0
    80002a78:	0ee65063          	bge	a2,a4,80002b58 <__printf+0x410>
    80002a7c:	00f6f693          	andi	a3,a3,15
    80002a80:	00dd86b3          	add	a3,s11,a3
    80002a84:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80002a88:	0087d79b          	srliw	a5,a5,0x8
    80002a8c:	00100c93          	li	s9,1
    80002a90:	f8d400a3          	sb	a3,-127(s0)
    80002a94:	0cb67263          	bgeu	a2,a1,80002b58 <__printf+0x410>
    80002a98:	00f7f693          	andi	a3,a5,15
    80002a9c:	00dd86b3          	add	a3,s11,a3
    80002aa0:	0006c583          	lbu	a1,0(a3)
    80002aa4:	00f00613          	li	a2,15
    80002aa8:	0047d69b          	srliw	a3,a5,0x4
    80002aac:	f8b40123          	sb	a1,-126(s0)
    80002ab0:	0047d593          	srli	a1,a5,0x4
    80002ab4:	28f67e63          	bgeu	a2,a5,80002d50 <__printf+0x608>
    80002ab8:	00f6f693          	andi	a3,a3,15
    80002abc:	00dd86b3          	add	a3,s11,a3
    80002ac0:	0006c503          	lbu	a0,0(a3)
    80002ac4:	0087d813          	srli	a6,a5,0x8
    80002ac8:	0087d69b          	srliw	a3,a5,0x8
    80002acc:	f8a401a3          	sb	a0,-125(s0)
    80002ad0:	28b67663          	bgeu	a2,a1,80002d5c <__printf+0x614>
    80002ad4:	00f6f693          	andi	a3,a3,15
    80002ad8:	00dd86b3          	add	a3,s11,a3
    80002adc:	0006c583          	lbu	a1,0(a3)
    80002ae0:	00c7d513          	srli	a0,a5,0xc
    80002ae4:	00c7d69b          	srliw	a3,a5,0xc
    80002ae8:	f8b40223          	sb	a1,-124(s0)
    80002aec:	29067a63          	bgeu	a2,a6,80002d80 <__printf+0x638>
    80002af0:	00f6f693          	andi	a3,a3,15
    80002af4:	00dd86b3          	add	a3,s11,a3
    80002af8:	0006c583          	lbu	a1,0(a3)
    80002afc:	0107d813          	srli	a6,a5,0x10
    80002b00:	0107d69b          	srliw	a3,a5,0x10
    80002b04:	f8b402a3          	sb	a1,-123(s0)
    80002b08:	28a67263          	bgeu	a2,a0,80002d8c <__printf+0x644>
    80002b0c:	00f6f693          	andi	a3,a3,15
    80002b10:	00dd86b3          	add	a3,s11,a3
    80002b14:	0006c683          	lbu	a3,0(a3)
    80002b18:	0147d79b          	srliw	a5,a5,0x14
    80002b1c:	f8d40323          	sb	a3,-122(s0)
    80002b20:	21067663          	bgeu	a2,a6,80002d2c <__printf+0x5e4>
    80002b24:	02079793          	slli	a5,a5,0x20
    80002b28:	0207d793          	srli	a5,a5,0x20
    80002b2c:	00fd8db3          	add	s11,s11,a5
    80002b30:	000dc683          	lbu	a3,0(s11)
    80002b34:	00800793          	li	a5,8
    80002b38:	00700c93          	li	s9,7
    80002b3c:	f8d403a3          	sb	a3,-121(s0)
    80002b40:	00075c63          	bgez	a4,80002b58 <__printf+0x410>
    80002b44:	f9040713          	addi	a4,s0,-112
    80002b48:	00f70733          	add	a4,a4,a5
    80002b4c:	02d00693          	li	a3,45
    80002b50:	fed70823          	sb	a3,-16(a4)
    80002b54:	00078c93          	mv	s9,a5
    80002b58:	f8040793          	addi	a5,s0,-128
    80002b5c:	01978cb3          	add	s9,a5,s9
    80002b60:	f7f40d13          	addi	s10,s0,-129
    80002b64:	000cc503          	lbu	a0,0(s9)
    80002b68:	fffc8c93          	addi	s9,s9,-1
    80002b6c:	00000097          	auipc	ra,0x0
    80002b70:	9f8080e7          	jalr	-1544(ra) # 80002564 <consputc>
    80002b74:	ff9d18e3          	bne	s10,s9,80002b64 <__printf+0x41c>
    80002b78:	0100006f          	j	80002b88 <__printf+0x440>
    80002b7c:	00000097          	auipc	ra,0x0
    80002b80:	9e8080e7          	jalr	-1560(ra) # 80002564 <consputc>
    80002b84:	000c8493          	mv	s1,s9
    80002b88:	00094503          	lbu	a0,0(s2)
    80002b8c:	c60510e3          	bnez	a0,800027ec <__printf+0xa4>
    80002b90:	e40c0ee3          	beqz	s8,800029ec <__printf+0x2a4>
    80002b94:	00003517          	auipc	a0,0x3
    80002b98:	dbc50513          	addi	a0,a0,-580 # 80005950 <pr>
    80002b9c:	00001097          	auipc	ra,0x1
    80002ba0:	94c080e7          	jalr	-1716(ra) # 800034e8 <release>
    80002ba4:	e49ff06f          	j	800029ec <__printf+0x2a4>
    80002ba8:	f7843783          	ld	a5,-136(s0)
    80002bac:	03000513          	li	a0,48
    80002bb0:	01000d13          	li	s10,16
    80002bb4:	00878713          	addi	a4,a5,8
    80002bb8:	0007bc83          	ld	s9,0(a5)
    80002bbc:	f6e43c23          	sd	a4,-136(s0)
    80002bc0:	00000097          	auipc	ra,0x0
    80002bc4:	9a4080e7          	jalr	-1628(ra) # 80002564 <consputc>
    80002bc8:	07800513          	li	a0,120
    80002bcc:	00000097          	auipc	ra,0x0
    80002bd0:	998080e7          	jalr	-1640(ra) # 80002564 <consputc>
    80002bd4:	00001d97          	auipc	s11,0x1
    80002bd8:	5f4d8d93          	addi	s11,s11,1524 # 800041c8 <digits>
    80002bdc:	03ccd793          	srli	a5,s9,0x3c
    80002be0:	00fd87b3          	add	a5,s11,a5
    80002be4:	0007c503          	lbu	a0,0(a5)
    80002be8:	fffd0d1b          	addiw	s10,s10,-1
    80002bec:	004c9c93          	slli	s9,s9,0x4
    80002bf0:	00000097          	auipc	ra,0x0
    80002bf4:	974080e7          	jalr	-1676(ra) # 80002564 <consputc>
    80002bf8:	fe0d12e3          	bnez	s10,80002bdc <__printf+0x494>
    80002bfc:	f8dff06f          	j	80002b88 <__printf+0x440>
    80002c00:	f7843783          	ld	a5,-136(s0)
    80002c04:	0007bc83          	ld	s9,0(a5)
    80002c08:	00878793          	addi	a5,a5,8
    80002c0c:	f6f43c23          	sd	a5,-136(s0)
    80002c10:	000c9a63          	bnez	s9,80002c24 <__printf+0x4dc>
    80002c14:	1080006f          	j	80002d1c <__printf+0x5d4>
    80002c18:	001c8c93          	addi	s9,s9,1
    80002c1c:	00000097          	auipc	ra,0x0
    80002c20:	948080e7          	jalr	-1720(ra) # 80002564 <consputc>
    80002c24:	000cc503          	lbu	a0,0(s9)
    80002c28:	fe0518e3          	bnez	a0,80002c18 <__printf+0x4d0>
    80002c2c:	f5dff06f          	j	80002b88 <__printf+0x440>
    80002c30:	02500513          	li	a0,37
    80002c34:	00000097          	auipc	ra,0x0
    80002c38:	930080e7          	jalr	-1744(ra) # 80002564 <consputc>
    80002c3c:	000c8513          	mv	a0,s9
    80002c40:	00000097          	auipc	ra,0x0
    80002c44:	924080e7          	jalr	-1756(ra) # 80002564 <consputc>
    80002c48:	f41ff06f          	j	80002b88 <__printf+0x440>
    80002c4c:	02500513          	li	a0,37
    80002c50:	00000097          	auipc	ra,0x0
    80002c54:	914080e7          	jalr	-1772(ra) # 80002564 <consputc>
    80002c58:	f31ff06f          	j	80002b88 <__printf+0x440>
    80002c5c:	00030513          	mv	a0,t1
    80002c60:	00000097          	auipc	ra,0x0
    80002c64:	7bc080e7          	jalr	1980(ra) # 8000341c <acquire>
    80002c68:	b4dff06f          	j	800027b4 <__printf+0x6c>
    80002c6c:	40c0053b          	negw	a0,a2
    80002c70:	00a00713          	li	a4,10
    80002c74:	02e576bb          	remuw	a3,a0,a4
    80002c78:	00001d97          	auipc	s11,0x1
    80002c7c:	550d8d93          	addi	s11,s11,1360 # 800041c8 <digits>
    80002c80:	ff700593          	li	a1,-9
    80002c84:	02069693          	slli	a3,a3,0x20
    80002c88:	0206d693          	srli	a3,a3,0x20
    80002c8c:	00dd86b3          	add	a3,s11,a3
    80002c90:	0006c683          	lbu	a3,0(a3)
    80002c94:	02e557bb          	divuw	a5,a0,a4
    80002c98:	f8d40023          	sb	a3,-128(s0)
    80002c9c:	10b65e63          	bge	a2,a1,80002db8 <__printf+0x670>
    80002ca0:	06300593          	li	a1,99
    80002ca4:	02e7f6bb          	remuw	a3,a5,a4
    80002ca8:	02069693          	slli	a3,a3,0x20
    80002cac:	0206d693          	srli	a3,a3,0x20
    80002cb0:	00dd86b3          	add	a3,s11,a3
    80002cb4:	0006c683          	lbu	a3,0(a3)
    80002cb8:	02e7d73b          	divuw	a4,a5,a4
    80002cbc:	00200793          	li	a5,2
    80002cc0:	f8d400a3          	sb	a3,-127(s0)
    80002cc4:	bca5ece3          	bltu	a1,a0,8000289c <__printf+0x154>
    80002cc8:	ce5ff06f          	j	800029ac <__printf+0x264>
    80002ccc:	40e007bb          	negw	a5,a4
    80002cd0:	00001d97          	auipc	s11,0x1
    80002cd4:	4f8d8d93          	addi	s11,s11,1272 # 800041c8 <digits>
    80002cd8:	00f7f693          	andi	a3,a5,15
    80002cdc:	00dd86b3          	add	a3,s11,a3
    80002ce0:	0006c583          	lbu	a1,0(a3)
    80002ce4:	ff100613          	li	a2,-15
    80002ce8:	0047d69b          	srliw	a3,a5,0x4
    80002cec:	f8b40023          	sb	a1,-128(s0)
    80002cf0:	0047d59b          	srliw	a1,a5,0x4
    80002cf4:	0ac75e63          	bge	a4,a2,80002db0 <__printf+0x668>
    80002cf8:	00f6f693          	andi	a3,a3,15
    80002cfc:	00dd86b3          	add	a3,s11,a3
    80002d00:	0006c603          	lbu	a2,0(a3)
    80002d04:	00f00693          	li	a3,15
    80002d08:	0087d79b          	srliw	a5,a5,0x8
    80002d0c:	f8c400a3          	sb	a2,-127(s0)
    80002d10:	d8b6e4e3          	bltu	a3,a1,80002a98 <__printf+0x350>
    80002d14:	00200793          	li	a5,2
    80002d18:	e2dff06f          	j	80002b44 <__printf+0x3fc>
    80002d1c:	00001c97          	auipc	s9,0x1
    80002d20:	48cc8c93          	addi	s9,s9,1164 # 800041a8 <CONSOLE_STATUS+0x198>
    80002d24:	02800513          	li	a0,40
    80002d28:	ef1ff06f          	j	80002c18 <__printf+0x4d0>
    80002d2c:	00700793          	li	a5,7
    80002d30:	00600c93          	li	s9,6
    80002d34:	e0dff06f          	j	80002b40 <__printf+0x3f8>
    80002d38:	00700793          	li	a5,7
    80002d3c:	00600c93          	li	s9,6
    80002d40:	c69ff06f          	j	800029a8 <__printf+0x260>
    80002d44:	00300793          	li	a5,3
    80002d48:	00200c93          	li	s9,2
    80002d4c:	c5dff06f          	j	800029a8 <__printf+0x260>
    80002d50:	00300793          	li	a5,3
    80002d54:	00200c93          	li	s9,2
    80002d58:	de9ff06f          	j	80002b40 <__printf+0x3f8>
    80002d5c:	00400793          	li	a5,4
    80002d60:	00300c93          	li	s9,3
    80002d64:	dddff06f          	j	80002b40 <__printf+0x3f8>
    80002d68:	00400793          	li	a5,4
    80002d6c:	00300c93          	li	s9,3
    80002d70:	c39ff06f          	j	800029a8 <__printf+0x260>
    80002d74:	00500793          	li	a5,5
    80002d78:	00400c93          	li	s9,4
    80002d7c:	c2dff06f          	j	800029a8 <__printf+0x260>
    80002d80:	00500793          	li	a5,5
    80002d84:	00400c93          	li	s9,4
    80002d88:	db9ff06f          	j	80002b40 <__printf+0x3f8>
    80002d8c:	00600793          	li	a5,6
    80002d90:	00500c93          	li	s9,5
    80002d94:	dadff06f          	j	80002b40 <__printf+0x3f8>
    80002d98:	00600793          	li	a5,6
    80002d9c:	00500c93          	li	s9,5
    80002da0:	c09ff06f          	j	800029a8 <__printf+0x260>
    80002da4:	00800793          	li	a5,8
    80002da8:	00700c93          	li	s9,7
    80002dac:	bfdff06f          	j	800029a8 <__printf+0x260>
    80002db0:	00100793          	li	a5,1
    80002db4:	d91ff06f          	j	80002b44 <__printf+0x3fc>
    80002db8:	00100793          	li	a5,1
    80002dbc:	bf1ff06f          	j	800029ac <__printf+0x264>
    80002dc0:	00900793          	li	a5,9
    80002dc4:	00800c93          	li	s9,8
    80002dc8:	be1ff06f          	j	800029a8 <__printf+0x260>
    80002dcc:	00001517          	auipc	a0,0x1
    80002dd0:	3e450513          	addi	a0,a0,996 # 800041b0 <CONSOLE_STATUS+0x1a0>
    80002dd4:	00000097          	auipc	ra,0x0
    80002dd8:	918080e7          	jalr	-1768(ra) # 800026ec <panic>

0000000080002ddc <printfinit>:
    80002ddc:	fe010113          	addi	sp,sp,-32
    80002de0:	00813823          	sd	s0,16(sp)
    80002de4:	00913423          	sd	s1,8(sp)
    80002de8:	00113c23          	sd	ra,24(sp)
    80002dec:	02010413          	addi	s0,sp,32
    80002df0:	00003497          	auipc	s1,0x3
    80002df4:	b6048493          	addi	s1,s1,-1184 # 80005950 <pr>
    80002df8:	00048513          	mv	a0,s1
    80002dfc:	00001597          	auipc	a1,0x1
    80002e00:	3c458593          	addi	a1,a1,964 # 800041c0 <CONSOLE_STATUS+0x1b0>
    80002e04:	00000097          	auipc	ra,0x0
    80002e08:	5f4080e7          	jalr	1524(ra) # 800033f8 <initlock>
    80002e0c:	01813083          	ld	ra,24(sp)
    80002e10:	01013403          	ld	s0,16(sp)
    80002e14:	0004ac23          	sw	zero,24(s1)
    80002e18:	00813483          	ld	s1,8(sp)
    80002e1c:	02010113          	addi	sp,sp,32
    80002e20:	00008067          	ret

0000000080002e24 <uartinit>:
    80002e24:	ff010113          	addi	sp,sp,-16
    80002e28:	00813423          	sd	s0,8(sp)
    80002e2c:	01010413          	addi	s0,sp,16
    80002e30:	100007b7          	lui	a5,0x10000
    80002e34:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80002e38:	f8000713          	li	a4,-128
    80002e3c:	00e781a3          	sb	a4,3(a5)
    80002e40:	00300713          	li	a4,3
    80002e44:	00e78023          	sb	a4,0(a5)
    80002e48:	000780a3          	sb	zero,1(a5)
    80002e4c:	00e781a3          	sb	a4,3(a5)
    80002e50:	00700693          	li	a3,7
    80002e54:	00d78123          	sb	a3,2(a5)
    80002e58:	00e780a3          	sb	a4,1(a5)
    80002e5c:	00813403          	ld	s0,8(sp)
    80002e60:	01010113          	addi	sp,sp,16
    80002e64:	00008067          	ret

0000000080002e68 <uartputc>:
    80002e68:	00002797          	auipc	a5,0x2
    80002e6c:	8807a783          	lw	a5,-1920(a5) # 800046e8 <panicked>
    80002e70:	00078463          	beqz	a5,80002e78 <uartputc+0x10>
    80002e74:	0000006f          	j	80002e74 <uartputc+0xc>
    80002e78:	fd010113          	addi	sp,sp,-48
    80002e7c:	02813023          	sd	s0,32(sp)
    80002e80:	00913c23          	sd	s1,24(sp)
    80002e84:	01213823          	sd	s2,16(sp)
    80002e88:	01313423          	sd	s3,8(sp)
    80002e8c:	02113423          	sd	ra,40(sp)
    80002e90:	03010413          	addi	s0,sp,48
    80002e94:	00002917          	auipc	s2,0x2
    80002e98:	85c90913          	addi	s2,s2,-1956 # 800046f0 <uart_tx_r>
    80002e9c:	00093783          	ld	a5,0(s2)
    80002ea0:	00002497          	auipc	s1,0x2
    80002ea4:	85848493          	addi	s1,s1,-1960 # 800046f8 <uart_tx_w>
    80002ea8:	0004b703          	ld	a4,0(s1)
    80002eac:	02078693          	addi	a3,a5,32
    80002eb0:	00050993          	mv	s3,a0
    80002eb4:	02e69c63          	bne	a3,a4,80002eec <uartputc+0x84>
    80002eb8:	00001097          	auipc	ra,0x1
    80002ebc:	834080e7          	jalr	-1996(ra) # 800036ec <push_on>
    80002ec0:	00093783          	ld	a5,0(s2)
    80002ec4:	0004b703          	ld	a4,0(s1)
    80002ec8:	02078793          	addi	a5,a5,32
    80002ecc:	00e79463          	bne	a5,a4,80002ed4 <uartputc+0x6c>
    80002ed0:	0000006f          	j	80002ed0 <uartputc+0x68>
    80002ed4:	00001097          	auipc	ra,0x1
    80002ed8:	88c080e7          	jalr	-1908(ra) # 80003760 <pop_on>
    80002edc:	00093783          	ld	a5,0(s2)
    80002ee0:	0004b703          	ld	a4,0(s1)
    80002ee4:	02078693          	addi	a3,a5,32
    80002ee8:	fce688e3          	beq	a3,a4,80002eb8 <uartputc+0x50>
    80002eec:	01f77693          	andi	a3,a4,31
    80002ef0:	00003597          	auipc	a1,0x3
    80002ef4:	a8058593          	addi	a1,a1,-1408 # 80005970 <uart_tx_buf>
    80002ef8:	00d586b3          	add	a3,a1,a3
    80002efc:	00170713          	addi	a4,a4,1
    80002f00:	01368023          	sb	s3,0(a3)
    80002f04:	00e4b023          	sd	a4,0(s1)
    80002f08:	10000637          	lui	a2,0x10000
    80002f0c:	02f71063          	bne	a4,a5,80002f2c <uartputc+0xc4>
    80002f10:	0340006f          	j	80002f44 <uartputc+0xdc>
    80002f14:	00074703          	lbu	a4,0(a4)
    80002f18:	00f93023          	sd	a5,0(s2)
    80002f1c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80002f20:	00093783          	ld	a5,0(s2)
    80002f24:	0004b703          	ld	a4,0(s1)
    80002f28:	00f70e63          	beq	a4,a5,80002f44 <uartputc+0xdc>
    80002f2c:	00564683          	lbu	a3,5(a2)
    80002f30:	01f7f713          	andi	a4,a5,31
    80002f34:	00e58733          	add	a4,a1,a4
    80002f38:	0206f693          	andi	a3,a3,32
    80002f3c:	00178793          	addi	a5,a5,1
    80002f40:	fc069ae3          	bnez	a3,80002f14 <uartputc+0xac>
    80002f44:	02813083          	ld	ra,40(sp)
    80002f48:	02013403          	ld	s0,32(sp)
    80002f4c:	01813483          	ld	s1,24(sp)
    80002f50:	01013903          	ld	s2,16(sp)
    80002f54:	00813983          	ld	s3,8(sp)
    80002f58:	03010113          	addi	sp,sp,48
    80002f5c:	00008067          	ret

0000000080002f60 <uartputc_sync>:
    80002f60:	ff010113          	addi	sp,sp,-16
    80002f64:	00813423          	sd	s0,8(sp)
    80002f68:	01010413          	addi	s0,sp,16
    80002f6c:	00001717          	auipc	a4,0x1
    80002f70:	77c72703          	lw	a4,1916(a4) # 800046e8 <panicked>
    80002f74:	02071663          	bnez	a4,80002fa0 <uartputc_sync+0x40>
    80002f78:	00050793          	mv	a5,a0
    80002f7c:	100006b7          	lui	a3,0x10000
    80002f80:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80002f84:	02077713          	andi	a4,a4,32
    80002f88:	fe070ce3          	beqz	a4,80002f80 <uartputc_sync+0x20>
    80002f8c:	0ff7f793          	andi	a5,a5,255
    80002f90:	00f68023          	sb	a5,0(a3)
    80002f94:	00813403          	ld	s0,8(sp)
    80002f98:	01010113          	addi	sp,sp,16
    80002f9c:	00008067          	ret
    80002fa0:	0000006f          	j	80002fa0 <uartputc_sync+0x40>

0000000080002fa4 <uartstart>:
    80002fa4:	ff010113          	addi	sp,sp,-16
    80002fa8:	00813423          	sd	s0,8(sp)
    80002fac:	01010413          	addi	s0,sp,16
    80002fb0:	00001617          	auipc	a2,0x1
    80002fb4:	74060613          	addi	a2,a2,1856 # 800046f0 <uart_tx_r>
    80002fb8:	00001517          	auipc	a0,0x1
    80002fbc:	74050513          	addi	a0,a0,1856 # 800046f8 <uart_tx_w>
    80002fc0:	00063783          	ld	a5,0(a2)
    80002fc4:	00053703          	ld	a4,0(a0)
    80002fc8:	04f70263          	beq	a4,a5,8000300c <uartstart+0x68>
    80002fcc:	100005b7          	lui	a1,0x10000
    80002fd0:	00003817          	auipc	a6,0x3
    80002fd4:	9a080813          	addi	a6,a6,-1632 # 80005970 <uart_tx_buf>
    80002fd8:	01c0006f          	j	80002ff4 <uartstart+0x50>
    80002fdc:	0006c703          	lbu	a4,0(a3)
    80002fe0:	00f63023          	sd	a5,0(a2)
    80002fe4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002fe8:	00063783          	ld	a5,0(a2)
    80002fec:	00053703          	ld	a4,0(a0)
    80002ff0:	00f70e63          	beq	a4,a5,8000300c <uartstart+0x68>
    80002ff4:	01f7f713          	andi	a4,a5,31
    80002ff8:	00e806b3          	add	a3,a6,a4
    80002ffc:	0055c703          	lbu	a4,5(a1)
    80003000:	00178793          	addi	a5,a5,1
    80003004:	02077713          	andi	a4,a4,32
    80003008:	fc071ae3          	bnez	a4,80002fdc <uartstart+0x38>
    8000300c:	00813403          	ld	s0,8(sp)
    80003010:	01010113          	addi	sp,sp,16
    80003014:	00008067          	ret

0000000080003018 <uartgetc>:
    80003018:	ff010113          	addi	sp,sp,-16
    8000301c:	00813423          	sd	s0,8(sp)
    80003020:	01010413          	addi	s0,sp,16
    80003024:	10000737          	lui	a4,0x10000
    80003028:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000302c:	0017f793          	andi	a5,a5,1
    80003030:	00078c63          	beqz	a5,80003048 <uartgetc+0x30>
    80003034:	00074503          	lbu	a0,0(a4)
    80003038:	0ff57513          	andi	a0,a0,255
    8000303c:	00813403          	ld	s0,8(sp)
    80003040:	01010113          	addi	sp,sp,16
    80003044:	00008067          	ret
    80003048:	fff00513          	li	a0,-1
    8000304c:	ff1ff06f          	j	8000303c <uartgetc+0x24>

0000000080003050 <uartintr>:
    80003050:	100007b7          	lui	a5,0x10000
    80003054:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003058:	0017f793          	andi	a5,a5,1
    8000305c:	0a078463          	beqz	a5,80003104 <uartintr+0xb4>
    80003060:	fe010113          	addi	sp,sp,-32
    80003064:	00813823          	sd	s0,16(sp)
    80003068:	00913423          	sd	s1,8(sp)
    8000306c:	00113c23          	sd	ra,24(sp)
    80003070:	02010413          	addi	s0,sp,32
    80003074:	100004b7          	lui	s1,0x10000
    80003078:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000307c:	0ff57513          	andi	a0,a0,255
    80003080:	fffff097          	auipc	ra,0xfffff
    80003084:	534080e7          	jalr	1332(ra) # 800025b4 <consoleintr>
    80003088:	0054c783          	lbu	a5,5(s1)
    8000308c:	0017f793          	andi	a5,a5,1
    80003090:	fe0794e3          	bnez	a5,80003078 <uartintr+0x28>
    80003094:	00001617          	auipc	a2,0x1
    80003098:	65c60613          	addi	a2,a2,1628 # 800046f0 <uart_tx_r>
    8000309c:	00001517          	auipc	a0,0x1
    800030a0:	65c50513          	addi	a0,a0,1628 # 800046f8 <uart_tx_w>
    800030a4:	00063783          	ld	a5,0(a2)
    800030a8:	00053703          	ld	a4,0(a0)
    800030ac:	04f70263          	beq	a4,a5,800030f0 <uartintr+0xa0>
    800030b0:	100005b7          	lui	a1,0x10000
    800030b4:	00003817          	auipc	a6,0x3
    800030b8:	8bc80813          	addi	a6,a6,-1860 # 80005970 <uart_tx_buf>
    800030bc:	01c0006f          	j	800030d8 <uartintr+0x88>
    800030c0:	0006c703          	lbu	a4,0(a3)
    800030c4:	00f63023          	sd	a5,0(a2)
    800030c8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800030cc:	00063783          	ld	a5,0(a2)
    800030d0:	00053703          	ld	a4,0(a0)
    800030d4:	00f70e63          	beq	a4,a5,800030f0 <uartintr+0xa0>
    800030d8:	01f7f713          	andi	a4,a5,31
    800030dc:	00e806b3          	add	a3,a6,a4
    800030e0:	0055c703          	lbu	a4,5(a1)
    800030e4:	00178793          	addi	a5,a5,1
    800030e8:	02077713          	andi	a4,a4,32
    800030ec:	fc071ae3          	bnez	a4,800030c0 <uartintr+0x70>
    800030f0:	01813083          	ld	ra,24(sp)
    800030f4:	01013403          	ld	s0,16(sp)
    800030f8:	00813483          	ld	s1,8(sp)
    800030fc:	02010113          	addi	sp,sp,32
    80003100:	00008067          	ret
    80003104:	00001617          	auipc	a2,0x1
    80003108:	5ec60613          	addi	a2,a2,1516 # 800046f0 <uart_tx_r>
    8000310c:	00001517          	auipc	a0,0x1
    80003110:	5ec50513          	addi	a0,a0,1516 # 800046f8 <uart_tx_w>
    80003114:	00063783          	ld	a5,0(a2)
    80003118:	00053703          	ld	a4,0(a0)
    8000311c:	04f70263          	beq	a4,a5,80003160 <uartintr+0x110>
    80003120:	100005b7          	lui	a1,0x10000
    80003124:	00003817          	auipc	a6,0x3
    80003128:	84c80813          	addi	a6,a6,-1972 # 80005970 <uart_tx_buf>
    8000312c:	01c0006f          	j	80003148 <uartintr+0xf8>
    80003130:	0006c703          	lbu	a4,0(a3)
    80003134:	00f63023          	sd	a5,0(a2)
    80003138:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000313c:	00063783          	ld	a5,0(a2)
    80003140:	00053703          	ld	a4,0(a0)
    80003144:	02f70063          	beq	a4,a5,80003164 <uartintr+0x114>
    80003148:	01f7f713          	andi	a4,a5,31
    8000314c:	00e806b3          	add	a3,a6,a4
    80003150:	0055c703          	lbu	a4,5(a1)
    80003154:	00178793          	addi	a5,a5,1
    80003158:	02077713          	andi	a4,a4,32
    8000315c:	fc071ae3          	bnez	a4,80003130 <uartintr+0xe0>
    80003160:	00008067          	ret
    80003164:	00008067          	ret

0000000080003168 <kinit>:
    80003168:	fc010113          	addi	sp,sp,-64
    8000316c:	02913423          	sd	s1,40(sp)
    80003170:	fffff7b7          	lui	a5,0xfffff
    80003174:	00004497          	auipc	s1,0x4
    80003178:	81b48493          	addi	s1,s1,-2021 # 8000698f <end+0xfff>
    8000317c:	02813823          	sd	s0,48(sp)
    80003180:	01313c23          	sd	s3,24(sp)
    80003184:	00f4f4b3          	and	s1,s1,a5
    80003188:	02113c23          	sd	ra,56(sp)
    8000318c:	03213023          	sd	s2,32(sp)
    80003190:	01413823          	sd	s4,16(sp)
    80003194:	01513423          	sd	s5,8(sp)
    80003198:	04010413          	addi	s0,sp,64
    8000319c:	000017b7          	lui	a5,0x1
    800031a0:	01100993          	li	s3,17
    800031a4:	00f487b3          	add	a5,s1,a5
    800031a8:	01b99993          	slli	s3,s3,0x1b
    800031ac:	06f9e063          	bltu	s3,a5,8000320c <kinit+0xa4>
    800031b0:	00002a97          	auipc	s5,0x2
    800031b4:	7e0a8a93          	addi	s5,s5,2016 # 80005990 <end>
    800031b8:	0754ec63          	bltu	s1,s5,80003230 <kinit+0xc8>
    800031bc:	0734fa63          	bgeu	s1,s3,80003230 <kinit+0xc8>
    800031c0:	00088a37          	lui	s4,0x88
    800031c4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    800031c8:	00001917          	auipc	s2,0x1
    800031cc:	53890913          	addi	s2,s2,1336 # 80004700 <kmem>
    800031d0:	00ca1a13          	slli	s4,s4,0xc
    800031d4:	0140006f          	j	800031e8 <kinit+0x80>
    800031d8:	000017b7          	lui	a5,0x1
    800031dc:	00f484b3          	add	s1,s1,a5
    800031e0:	0554e863          	bltu	s1,s5,80003230 <kinit+0xc8>
    800031e4:	0534f663          	bgeu	s1,s3,80003230 <kinit+0xc8>
    800031e8:	00001637          	lui	a2,0x1
    800031ec:	00100593          	li	a1,1
    800031f0:	00048513          	mv	a0,s1
    800031f4:	00000097          	auipc	ra,0x0
    800031f8:	5e4080e7          	jalr	1508(ra) # 800037d8 <__memset>
    800031fc:	00093783          	ld	a5,0(s2)
    80003200:	00f4b023          	sd	a5,0(s1)
    80003204:	00993023          	sd	s1,0(s2)
    80003208:	fd4498e3          	bne	s1,s4,800031d8 <kinit+0x70>
    8000320c:	03813083          	ld	ra,56(sp)
    80003210:	03013403          	ld	s0,48(sp)
    80003214:	02813483          	ld	s1,40(sp)
    80003218:	02013903          	ld	s2,32(sp)
    8000321c:	01813983          	ld	s3,24(sp)
    80003220:	01013a03          	ld	s4,16(sp)
    80003224:	00813a83          	ld	s5,8(sp)
    80003228:	04010113          	addi	sp,sp,64
    8000322c:	00008067          	ret
    80003230:	00001517          	auipc	a0,0x1
    80003234:	fb050513          	addi	a0,a0,-80 # 800041e0 <digits+0x18>
    80003238:	fffff097          	auipc	ra,0xfffff
    8000323c:	4b4080e7          	jalr	1204(ra) # 800026ec <panic>

0000000080003240 <freerange>:
    80003240:	fc010113          	addi	sp,sp,-64
    80003244:	000017b7          	lui	a5,0x1
    80003248:	02913423          	sd	s1,40(sp)
    8000324c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003250:	009504b3          	add	s1,a0,s1
    80003254:	fffff537          	lui	a0,0xfffff
    80003258:	02813823          	sd	s0,48(sp)
    8000325c:	02113c23          	sd	ra,56(sp)
    80003260:	03213023          	sd	s2,32(sp)
    80003264:	01313c23          	sd	s3,24(sp)
    80003268:	01413823          	sd	s4,16(sp)
    8000326c:	01513423          	sd	s5,8(sp)
    80003270:	01613023          	sd	s6,0(sp)
    80003274:	04010413          	addi	s0,sp,64
    80003278:	00a4f4b3          	and	s1,s1,a0
    8000327c:	00f487b3          	add	a5,s1,a5
    80003280:	06f5e463          	bltu	a1,a5,800032e8 <freerange+0xa8>
    80003284:	00002a97          	auipc	s5,0x2
    80003288:	70ca8a93          	addi	s5,s5,1804 # 80005990 <end>
    8000328c:	0954e263          	bltu	s1,s5,80003310 <freerange+0xd0>
    80003290:	01100993          	li	s3,17
    80003294:	01b99993          	slli	s3,s3,0x1b
    80003298:	0734fc63          	bgeu	s1,s3,80003310 <freerange+0xd0>
    8000329c:	00058a13          	mv	s4,a1
    800032a0:	00001917          	auipc	s2,0x1
    800032a4:	46090913          	addi	s2,s2,1120 # 80004700 <kmem>
    800032a8:	00002b37          	lui	s6,0x2
    800032ac:	0140006f          	j	800032c0 <freerange+0x80>
    800032b0:	000017b7          	lui	a5,0x1
    800032b4:	00f484b3          	add	s1,s1,a5
    800032b8:	0554ec63          	bltu	s1,s5,80003310 <freerange+0xd0>
    800032bc:	0534fa63          	bgeu	s1,s3,80003310 <freerange+0xd0>
    800032c0:	00001637          	lui	a2,0x1
    800032c4:	00100593          	li	a1,1
    800032c8:	00048513          	mv	a0,s1
    800032cc:	00000097          	auipc	ra,0x0
    800032d0:	50c080e7          	jalr	1292(ra) # 800037d8 <__memset>
    800032d4:	00093703          	ld	a4,0(s2)
    800032d8:	016487b3          	add	a5,s1,s6
    800032dc:	00e4b023          	sd	a4,0(s1)
    800032e0:	00993023          	sd	s1,0(s2)
    800032e4:	fcfa76e3          	bgeu	s4,a5,800032b0 <freerange+0x70>
    800032e8:	03813083          	ld	ra,56(sp)
    800032ec:	03013403          	ld	s0,48(sp)
    800032f0:	02813483          	ld	s1,40(sp)
    800032f4:	02013903          	ld	s2,32(sp)
    800032f8:	01813983          	ld	s3,24(sp)
    800032fc:	01013a03          	ld	s4,16(sp)
    80003300:	00813a83          	ld	s5,8(sp)
    80003304:	00013b03          	ld	s6,0(sp)
    80003308:	04010113          	addi	sp,sp,64
    8000330c:	00008067          	ret
    80003310:	00001517          	auipc	a0,0x1
    80003314:	ed050513          	addi	a0,a0,-304 # 800041e0 <digits+0x18>
    80003318:	fffff097          	auipc	ra,0xfffff
    8000331c:	3d4080e7          	jalr	980(ra) # 800026ec <panic>

0000000080003320 <kfree>:
    80003320:	fe010113          	addi	sp,sp,-32
    80003324:	00813823          	sd	s0,16(sp)
    80003328:	00113c23          	sd	ra,24(sp)
    8000332c:	00913423          	sd	s1,8(sp)
    80003330:	02010413          	addi	s0,sp,32
    80003334:	03451793          	slli	a5,a0,0x34
    80003338:	04079c63          	bnez	a5,80003390 <kfree+0x70>
    8000333c:	00002797          	auipc	a5,0x2
    80003340:	65478793          	addi	a5,a5,1620 # 80005990 <end>
    80003344:	00050493          	mv	s1,a0
    80003348:	04f56463          	bltu	a0,a5,80003390 <kfree+0x70>
    8000334c:	01100793          	li	a5,17
    80003350:	01b79793          	slli	a5,a5,0x1b
    80003354:	02f57e63          	bgeu	a0,a5,80003390 <kfree+0x70>
    80003358:	00001637          	lui	a2,0x1
    8000335c:	00100593          	li	a1,1
    80003360:	00000097          	auipc	ra,0x0
    80003364:	478080e7          	jalr	1144(ra) # 800037d8 <__memset>
    80003368:	00001797          	auipc	a5,0x1
    8000336c:	39878793          	addi	a5,a5,920 # 80004700 <kmem>
    80003370:	0007b703          	ld	a4,0(a5)
    80003374:	01813083          	ld	ra,24(sp)
    80003378:	01013403          	ld	s0,16(sp)
    8000337c:	00e4b023          	sd	a4,0(s1)
    80003380:	0097b023          	sd	s1,0(a5)
    80003384:	00813483          	ld	s1,8(sp)
    80003388:	02010113          	addi	sp,sp,32
    8000338c:	00008067          	ret
    80003390:	00001517          	auipc	a0,0x1
    80003394:	e5050513          	addi	a0,a0,-432 # 800041e0 <digits+0x18>
    80003398:	fffff097          	auipc	ra,0xfffff
    8000339c:	354080e7          	jalr	852(ra) # 800026ec <panic>

00000000800033a0 <kalloc>:
    800033a0:	fe010113          	addi	sp,sp,-32
    800033a4:	00813823          	sd	s0,16(sp)
    800033a8:	00913423          	sd	s1,8(sp)
    800033ac:	00113c23          	sd	ra,24(sp)
    800033b0:	02010413          	addi	s0,sp,32
    800033b4:	00001797          	auipc	a5,0x1
    800033b8:	34c78793          	addi	a5,a5,844 # 80004700 <kmem>
    800033bc:	0007b483          	ld	s1,0(a5)
    800033c0:	02048063          	beqz	s1,800033e0 <kalloc+0x40>
    800033c4:	0004b703          	ld	a4,0(s1)
    800033c8:	00001637          	lui	a2,0x1
    800033cc:	00500593          	li	a1,5
    800033d0:	00048513          	mv	a0,s1
    800033d4:	00e7b023          	sd	a4,0(a5)
    800033d8:	00000097          	auipc	ra,0x0
    800033dc:	400080e7          	jalr	1024(ra) # 800037d8 <__memset>
    800033e0:	01813083          	ld	ra,24(sp)
    800033e4:	01013403          	ld	s0,16(sp)
    800033e8:	00048513          	mv	a0,s1
    800033ec:	00813483          	ld	s1,8(sp)
    800033f0:	02010113          	addi	sp,sp,32
    800033f4:	00008067          	ret

00000000800033f8 <initlock>:
    800033f8:	ff010113          	addi	sp,sp,-16
    800033fc:	00813423          	sd	s0,8(sp)
    80003400:	01010413          	addi	s0,sp,16
    80003404:	00813403          	ld	s0,8(sp)
    80003408:	00b53423          	sd	a1,8(a0)
    8000340c:	00052023          	sw	zero,0(a0)
    80003410:	00053823          	sd	zero,16(a0)
    80003414:	01010113          	addi	sp,sp,16
    80003418:	00008067          	ret

000000008000341c <acquire>:
    8000341c:	fe010113          	addi	sp,sp,-32
    80003420:	00813823          	sd	s0,16(sp)
    80003424:	00913423          	sd	s1,8(sp)
    80003428:	00113c23          	sd	ra,24(sp)
    8000342c:	01213023          	sd	s2,0(sp)
    80003430:	02010413          	addi	s0,sp,32
    80003434:	00050493          	mv	s1,a0
    80003438:	10002973          	csrr	s2,sstatus
    8000343c:	100027f3          	csrr	a5,sstatus
    80003440:	ffd7f793          	andi	a5,a5,-3
    80003444:	10079073          	csrw	sstatus,a5
    80003448:	fffff097          	auipc	ra,0xfffff
    8000344c:	8e4080e7          	jalr	-1820(ra) # 80001d2c <mycpu>
    80003450:	07852783          	lw	a5,120(a0)
    80003454:	06078e63          	beqz	a5,800034d0 <acquire+0xb4>
    80003458:	fffff097          	auipc	ra,0xfffff
    8000345c:	8d4080e7          	jalr	-1836(ra) # 80001d2c <mycpu>
    80003460:	07852783          	lw	a5,120(a0)
    80003464:	0004a703          	lw	a4,0(s1)
    80003468:	0017879b          	addiw	a5,a5,1
    8000346c:	06f52c23          	sw	a5,120(a0)
    80003470:	04071063          	bnez	a4,800034b0 <acquire+0x94>
    80003474:	00100713          	li	a4,1
    80003478:	00070793          	mv	a5,a4
    8000347c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003480:	0007879b          	sext.w	a5,a5
    80003484:	fe079ae3          	bnez	a5,80003478 <acquire+0x5c>
    80003488:	0ff0000f          	fence
    8000348c:	fffff097          	auipc	ra,0xfffff
    80003490:	8a0080e7          	jalr	-1888(ra) # 80001d2c <mycpu>
    80003494:	01813083          	ld	ra,24(sp)
    80003498:	01013403          	ld	s0,16(sp)
    8000349c:	00a4b823          	sd	a0,16(s1)
    800034a0:	00013903          	ld	s2,0(sp)
    800034a4:	00813483          	ld	s1,8(sp)
    800034a8:	02010113          	addi	sp,sp,32
    800034ac:	00008067          	ret
    800034b0:	0104b903          	ld	s2,16(s1)
    800034b4:	fffff097          	auipc	ra,0xfffff
    800034b8:	878080e7          	jalr	-1928(ra) # 80001d2c <mycpu>
    800034bc:	faa91ce3          	bne	s2,a0,80003474 <acquire+0x58>
    800034c0:	00001517          	auipc	a0,0x1
    800034c4:	d2850513          	addi	a0,a0,-728 # 800041e8 <digits+0x20>
    800034c8:	fffff097          	auipc	ra,0xfffff
    800034cc:	224080e7          	jalr	548(ra) # 800026ec <panic>
    800034d0:	00195913          	srli	s2,s2,0x1
    800034d4:	fffff097          	auipc	ra,0xfffff
    800034d8:	858080e7          	jalr	-1960(ra) # 80001d2c <mycpu>
    800034dc:	00197913          	andi	s2,s2,1
    800034e0:	07252e23          	sw	s2,124(a0)
    800034e4:	f75ff06f          	j	80003458 <acquire+0x3c>

00000000800034e8 <release>:
    800034e8:	fe010113          	addi	sp,sp,-32
    800034ec:	00813823          	sd	s0,16(sp)
    800034f0:	00113c23          	sd	ra,24(sp)
    800034f4:	00913423          	sd	s1,8(sp)
    800034f8:	01213023          	sd	s2,0(sp)
    800034fc:	02010413          	addi	s0,sp,32
    80003500:	00052783          	lw	a5,0(a0)
    80003504:	00079a63          	bnez	a5,80003518 <release+0x30>
    80003508:	00001517          	auipc	a0,0x1
    8000350c:	ce850513          	addi	a0,a0,-792 # 800041f0 <digits+0x28>
    80003510:	fffff097          	auipc	ra,0xfffff
    80003514:	1dc080e7          	jalr	476(ra) # 800026ec <panic>
    80003518:	01053903          	ld	s2,16(a0)
    8000351c:	00050493          	mv	s1,a0
    80003520:	fffff097          	auipc	ra,0xfffff
    80003524:	80c080e7          	jalr	-2036(ra) # 80001d2c <mycpu>
    80003528:	fea910e3          	bne	s2,a0,80003508 <release+0x20>
    8000352c:	0004b823          	sd	zero,16(s1)
    80003530:	0ff0000f          	fence
    80003534:	0f50000f          	fence	iorw,ow
    80003538:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000353c:	ffffe097          	auipc	ra,0xffffe
    80003540:	7f0080e7          	jalr	2032(ra) # 80001d2c <mycpu>
    80003544:	100027f3          	csrr	a5,sstatus
    80003548:	0027f793          	andi	a5,a5,2
    8000354c:	04079a63          	bnez	a5,800035a0 <release+0xb8>
    80003550:	07852783          	lw	a5,120(a0)
    80003554:	02f05e63          	blez	a5,80003590 <release+0xa8>
    80003558:	fff7871b          	addiw	a4,a5,-1
    8000355c:	06e52c23          	sw	a4,120(a0)
    80003560:	00071c63          	bnez	a4,80003578 <release+0x90>
    80003564:	07c52783          	lw	a5,124(a0)
    80003568:	00078863          	beqz	a5,80003578 <release+0x90>
    8000356c:	100027f3          	csrr	a5,sstatus
    80003570:	0027e793          	ori	a5,a5,2
    80003574:	10079073          	csrw	sstatus,a5
    80003578:	01813083          	ld	ra,24(sp)
    8000357c:	01013403          	ld	s0,16(sp)
    80003580:	00813483          	ld	s1,8(sp)
    80003584:	00013903          	ld	s2,0(sp)
    80003588:	02010113          	addi	sp,sp,32
    8000358c:	00008067          	ret
    80003590:	00001517          	auipc	a0,0x1
    80003594:	c8050513          	addi	a0,a0,-896 # 80004210 <digits+0x48>
    80003598:	fffff097          	auipc	ra,0xfffff
    8000359c:	154080e7          	jalr	340(ra) # 800026ec <panic>
    800035a0:	00001517          	auipc	a0,0x1
    800035a4:	c5850513          	addi	a0,a0,-936 # 800041f8 <digits+0x30>
    800035a8:	fffff097          	auipc	ra,0xfffff
    800035ac:	144080e7          	jalr	324(ra) # 800026ec <panic>

00000000800035b0 <holding>:
    800035b0:	00052783          	lw	a5,0(a0)
    800035b4:	00079663          	bnez	a5,800035c0 <holding+0x10>
    800035b8:	00000513          	li	a0,0
    800035bc:	00008067          	ret
    800035c0:	fe010113          	addi	sp,sp,-32
    800035c4:	00813823          	sd	s0,16(sp)
    800035c8:	00913423          	sd	s1,8(sp)
    800035cc:	00113c23          	sd	ra,24(sp)
    800035d0:	02010413          	addi	s0,sp,32
    800035d4:	01053483          	ld	s1,16(a0)
    800035d8:	ffffe097          	auipc	ra,0xffffe
    800035dc:	754080e7          	jalr	1876(ra) # 80001d2c <mycpu>
    800035e0:	01813083          	ld	ra,24(sp)
    800035e4:	01013403          	ld	s0,16(sp)
    800035e8:	40a48533          	sub	a0,s1,a0
    800035ec:	00153513          	seqz	a0,a0
    800035f0:	00813483          	ld	s1,8(sp)
    800035f4:	02010113          	addi	sp,sp,32
    800035f8:	00008067          	ret

00000000800035fc <push_off>:
    800035fc:	fe010113          	addi	sp,sp,-32
    80003600:	00813823          	sd	s0,16(sp)
    80003604:	00113c23          	sd	ra,24(sp)
    80003608:	00913423          	sd	s1,8(sp)
    8000360c:	02010413          	addi	s0,sp,32
    80003610:	100024f3          	csrr	s1,sstatus
    80003614:	100027f3          	csrr	a5,sstatus
    80003618:	ffd7f793          	andi	a5,a5,-3
    8000361c:	10079073          	csrw	sstatus,a5
    80003620:	ffffe097          	auipc	ra,0xffffe
    80003624:	70c080e7          	jalr	1804(ra) # 80001d2c <mycpu>
    80003628:	07852783          	lw	a5,120(a0)
    8000362c:	02078663          	beqz	a5,80003658 <push_off+0x5c>
    80003630:	ffffe097          	auipc	ra,0xffffe
    80003634:	6fc080e7          	jalr	1788(ra) # 80001d2c <mycpu>
    80003638:	07852783          	lw	a5,120(a0)
    8000363c:	01813083          	ld	ra,24(sp)
    80003640:	01013403          	ld	s0,16(sp)
    80003644:	0017879b          	addiw	a5,a5,1
    80003648:	06f52c23          	sw	a5,120(a0)
    8000364c:	00813483          	ld	s1,8(sp)
    80003650:	02010113          	addi	sp,sp,32
    80003654:	00008067          	ret
    80003658:	0014d493          	srli	s1,s1,0x1
    8000365c:	ffffe097          	auipc	ra,0xffffe
    80003660:	6d0080e7          	jalr	1744(ra) # 80001d2c <mycpu>
    80003664:	0014f493          	andi	s1,s1,1
    80003668:	06952e23          	sw	s1,124(a0)
    8000366c:	fc5ff06f          	j	80003630 <push_off+0x34>

0000000080003670 <pop_off>:
    80003670:	ff010113          	addi	sp,sp,-16
    80003674:	00813023          	sd	s0,0(sp)
    80003678:	00113423          	sd	ra,8(sp)
    8000367c:	01010413          	addi	s0,sp,16
    80003680:	ffffe097          	auipc	ra,0xffffe
    80003684:	6ac080e7          	jalr	1708(ra) # 80001d2c <mycpu>
    80003688:	100027f3          	csrr	a5,sstatus
    8000368c:	0027f793          	andi	a5,a5,2
    80003690:	04079663          	bnez	a5,800036dc <pop_off+0x6c>
    80003694:	07852783          	lw	a5,120(a0)
    80003698:	02f05a63          	blez	a5,800036cc <pop_off+0x5c>
    8000369c:	fff7871b          	addiw	a4,a5,-1
    800036a0:	06e52c23          	sw	a4,120(a0)
    800036a4:	00071c63          	bnez	a4,800036bc <pop_off+0x4c>
    800036a8:	07c52783          	lw	a5,124(a0)
    800036ac:	00078863          	beqz	a5,800036bc <pop_off+0x4c>
    800036b0:	100027f3          	csrr	a5,sstatus
    800036b4:	0027e793          	ori	a5,a5,2
    800036b8:	10079073          	csrw	sstatus,a5
    800036bc:	00813083          	ld	ra,8(sp)
    800036c0:	00013403          	ld	s0,0(sp)
    800036c4:	01010113          	addi	sp,sp,16
    800036c8:	00008067          	ret
    800036cc:	00001517          	auipc	a0,0x1
    800036d0:	b4450513          	addi	a0,a0,-1212 # 80004210 <digits+0x48>
    800036d4:	fffff097          	auipc	ra,0xfffff
    800036d8:	018080e7          	jalr	24(ra) # 800026ec <panic>
    800036dc:	00001517          	auipc	a0,0x1
    800036e0:	b1c50513          	addi	a0,a0,-1252 # 800041f8 <digits+0x30>
    800036e4:	fffff097          	auipc	ra,0xfffff
    800036e8:	008080e7          	jalr	8(ra) # 800026ec <panic>

00000000800036ec <push_on>:
    800036ec:	fe010113          	addi	sp,sp,-32
    800036f0:	00813823          	sd	s0,16(sp)
    800036f4:	00113c23          	sd	ra,24(sp)
    800036f8:	00913423          	sd	s1,8(sp)
    800036fc:	02010413          	addi	s0,sp,32
    80003700:	100024f3          	csrr	s1,sstatus
    80003704:	100027f3          	csrr	a5,sstatus
    80003708:	0027e793          	ori	a5,a5,2
    8000370c:	10079073          	csrw	sstatus,a5
    80003710:	ffffe097          	auipc	ra,0xffffe
    80003714:	61c080e7          	jalr	1564(ra) # 80001d2c <mycpu>
    80003718:	07852783          	lw	a5,120(a0)
    8000371c:	02078663          	beqz	a5,80003748 <push_on+0x5c>
    80003720:	ffffe097          	auipc	ra,0xffffe
    80003724:	60c080e7          	jalr	1548(ra) # 80001d2c <mycpu>
    80003728:	07852783          	lw	a5,120(a0)
    8000372c:	01813083          	ld	ra,24(sp)
    80003730:	01013403          	ld	s0,16(sp)
    80003734:	0017879b          	addiw	a5,a5,1
    80003738:	06f52c23          	sw	a5,120(a0)
    8000373c:	00813483          	ld	s1,8(sp)
    80003740:	02010113          	addi	sp,sp,32
    80003744:	00008067          	ret
    80003748:	0014d493          	srli	s1,s1,0x1
    8000374c:	ffffe097          	auipc	ra,0xffffe
    80003750:	5e0080e7          	jalr	1504(ra) # 80001d2c <mycpu>
    80003754:	0014f493          	andi	s1,s1,1
    80003758:	06952e23          	sw	s1,124(a0)
    8000375c:	fc5ff06f          	j	80003720 <push_on+0x34>

0000000080003760 <pop_on>:
    80003760:	ff010113          	addi	sp,sp,-16
    80003764:	00813023          	sd	s0,0(sp)
    80003768:	00113423          	sd	ra,8(sp)
    8000376c:	01010413          	addi	s0,sp,16
    80003770:	ffffe097          	auipc	ra,0xffffe
    80003774:	5bc080e7          	jalr	1468(ra) # 80001d2c <mycpu>
    80003778:	100027f3          	csrr	a5,sstatus
    8000377c:	0027f793          	andi	a5,a5,2
    80003780:	04078463          	beqz	a5,800037c8 <pop_on+0x68>
    80003784:	07852783          	lw	a5,120(a0)
    80003788:	02f05863          	blez	a5,800037b8 <pop_on+0x58>
    8000378c:	fff7879b          	addiw	a5,a5,-1
    80003790:	06f52c23          	sw	a5,120(a0)
    80003794:	07853783          	ld	a5,120(a0)
    80003798:	00079863          	bnez	a5,800037a8 <pop_on+0x48>
    8000379c:	100027f3          	csrr	a5,sstatus
    800037a0:	ffd7f793          	andi	a5,a5,-3
    800037a4:	10079073          	csrw	sstatus,a5
    800037a8:	00813083          	ld	ra,8(sp)
    800037ac:	00013403          	ld	s0,0(sp)
    800037b0:	01010113          	addi	sp,sp,16
    800037b4:	00008067          	ret
    800037b8:	00001517          	auipc	a0,0x1
    800037bc:	a8050513          	addi	a0,a0,-1408 # 80004238 <digits+0x70>
    800037c0:	fffff097          	auipc	ra,0xfffff
    800037c4:	f2c080e7          	jalr	-212(ra) # 800026ec <panic>
    800037c8:	00001517          	auipc	a0,0x1
    800037cc:	a5050513          	addi	a0,a0,-1456 # 80004218 <digits+0x50>
    800037d0:	fffff097          	auipc	ra,0xfffff
    800037d4:	f1c080e7          	jalr	-228(ra) # 800026ec <panic>

00000000800037d8 <__memset>:
    800037d8:	ff010113          	addi	sp,sp,-16
    800037dc:	00813423          	sd	s0,8(sp)
    800037e0:	01010413          	addi	s0,sp,16
    800037e4:	1a060e63          	beqz	a2,800039a0 <__memset+0x1c8>
    800037e8:	40a007b3          	neg	a5,a0
    800037ec:	0077f793          	andi	a5,a5,7
    800037f0:	00778693          	addi	a3,a5,7
    800037f4:	00b00813          	li	a6,11
    800037f8:	0ff5f593          	andi	a1,a1,255
    800037fc:	fff6071b          	addiw	a4,a2,-1
    80003800:	1b06e663          	bltu	a3,a6,800039ac <__memset+0x1d4>
    80003804:	1cd76463          	bltu	a4,a3,800039cc <__memset+0x1f4>
    80003808:	1a078e63          	beqz	a5,800039c4 <__memset+0x1ec>
    8000380c:	00b50023          	sb	a1,0(a0)
    80003810:	00100713          	li	a4,1
    80003814:	1ae78463          	beq	a5,a4,800039bc <__memset+0x1e4>
    80003818:	00b500a3          	sb	a1,1(a0)
    8000381c:	00200713          	li	a4,2
    80003820:	1ae78a63          	beq	a5,a4,800039d4 <__memset+0x1fc>
    80003824:	00b50123          	sb	a1,2(a0)
    80003828:	00300713          	li	a4,3
    8000382c:	18e78463          	beq	a5,a4,800039b4 <__memset+0x1dc>
    80003830:	00b501a3          	sb	a1,3(a0)
    80003834:	00400713          	li	a4,4
    80003838:	1ae78263          	beq	a5,a4,800039dc <__memset+0x204>
    8000383c:	00b50223          	sb	a1,4(a0)
    80003840:	00500713          	li	a4,5
    80003844:	1ae78063          	beq	a5,a4,800039e4 <__memset+0x20c>
    80003848:	00b502a3          	sb	a1,5(a0)
    8000384c:	00700713          	li	a4,7
    80003850:	18e79e63          	bne	a5,a4,800039ec <__memset+0x214>
    80003854:	00b50323          	sb	a1,6(a0)
    80003858:	00700e93          	li	t4,7
    8000385c:	00859713          	slli	a4,a1,0x8
    80003860:	00e5e733          	or	a4,a1,a4
    80003864:	01059e13          	slli	t3,a1,0x10
    80003868:	01c76e33          	or	t3,a4,t3
    8000386c:	01859313          	slli	t1,a1,0x18
    80003870:	006e6333          	or	t1,t3,t1
    80003874:	02059893          	slli	a7,a1,0x20
    80003878:	40f60e3b          	subw	t3,a2,a5
    8000387c:	011368b3          	or	a7,t1,a7
    80003880:	02859813          	slli	a6,a1,0x28
    80003884:	0108e833          	or	a6,a7,a6
    80003888:	03059693          	slli	a3,a1,0x30
    8000388c:	003e589b          	srliw	a7,t3,0x3
    80003890:	00d866b3          	or	a3,a6,a3
    80003894:	03859713          	slli	a4,a1,0x38
    80003898:	00389813          	slli	a6,a7,0x3
    8000389c:	00f507b3          	add	a5,a0,a5
    800038a0:	00e6e733          	or	a4,a3,a4
    800038a4:	000e089b          	sext.w	a7,t3
    800038a8:	00f806b3          	add	a3,a6,a5
    800038ac:	00e7b023          	sd	a4,0(a5)
    800038b0:	00878793          	addi	a5,a5,8
    800038b4:	fed79ce3          	bne	a5,a3,800038ac <__memset+0xd4>
    800038b8:	ff8e7793          	andi	a5,t3,-8
    800038bc:	0007871b          	sext.w	a4,a5
    800038c0:	01d787bb          	addw	a5,a5,t4
    800038c4:	0ce88e63          	beq	a7,a4,800039a0 <__memset+0x1c8>
    800038c8:	00f50733          	add	a4,a0,a5
    800038cc:	00b70023          	sb	a1,0(a4)
    800038d0:	0017871b          	addiw	a4,a5,1
    800038d4:	0cc77663          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    800038d8:	00e50733          	add	a4,a0,a4
    800038dc:	00b70023          	sb	a1,0(a4)
    800038e0:	0027871b          	addiw	a4,a5,2
    800038e4:	0ac77e63          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    800038e8:	00e50733          	add	a4,a0,a4
    800038ec:	00b70023          	sb	a1,0(a4)
    800038f0:	0037871b          	addiw	a4,a5,3
    800038f4:	0ac77663          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    800038f8:	00e50733          	add	a4,a0,a4
    800038fc:	00b70023          	sb	a1,0(a4)
    80003900:	0047871b          	addiw	a4,a5,4
    80003904:	08c77e63          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003908:	00e50733          	add	a4,a0,a4
    8000390c:	00b70023          	sb	a1,0(a4)
    80003910:	0057871b          	addiw	a4,a5,5
    80003914:	08c77663          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003918:	00e50733          	add	a4,a0,a4
    8000391c:	00b70023          	sb	a1,0(a4)
    80003920:	0067871b          	addiw	a4,a5,6
    80003924:	06c77e63          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003928:	00e50733          	add	a4,a0,a4
    8000392c:	00b70023          	sb	a1,0(a4)
    80003930:	0077871b          	addiw	a4,a5,7
    80003934:	06c77663          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003938:	00e50733          	add	a4,a0,a4
    8000393c:	00b70023          	sb	a1,0(a4)
    80003940:	0087871b          	addiw	a4,a5,8
    80003944:	04c77e63          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003948:	00e50733          	add	a4,a0,a4
    8000394c:	00b70023          	sb	a1,0(a4)
    80003950:	0097871b          	addiw	a4,a5,9
    80003954:	04c77663          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003958:	00e50733          	add	a4,a0,a4
    8000395c:	00b70023          	sb	a1,0(a4)
    80003960:	00a7871b          	addiw	a4,a5,10
    80003964:	02c77e63          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003968:	00e50733          	add	a4,a0,a4
    8000396c:	00b70023          	sb	a1,0(a4)
    80003970:	00b7871b          	addiw	a4,a5,11
    80003974:	02c77663          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003978:	00e50733          	add	a4,a0,a4
    8000397c:	00b70023          	sb	a1,0(a4)
    80003980:	00c7871b          	addiw	a4,a5,12
    80003984:	00c77e63          	bgeu	a4,a2,800039a0 <__memset+0x1c8>
    80003988:	00e50733          	add	a4,a0,a4
    8000398c:	00b70023          	sb	a1,0(a4)
    80003990:	00d7879b          	addiw	a5,a5,13
    80003994:	00c7f663          	bgeu	a5,a2,800039a0 <__memset+0x1c8>
    80003998:	00f507b3          	add	a5,a0,a5
    8000399c:	00b78023          	sb	a1,0(a5)
    800039a0:	00813403          	ld	s0,8(sp)
    800039a4:	01010113          	addi	sp,sp,16
    800039a8:	00008067          	ret
    800039ac:	00b00693          	li	a3,11
    800039b0:	e55ff06f          	j	80003804 <__memset+0x2c>
    800039b4:	00300e93          	li	t4,3
    800039b8:	ea5ff06f          	j	8000385c <__memset+0x84>
    800039bc:	00100e93          	li	t4,1
    800039c0:	e9dff06f          	j	8000385c <__memset+0x84>
    800039c4:	00000e93          	li	t4,0
    800039c8:	e95ff06f          	j	8000385c <__memset+0x84>
    800039cc:	00000793          	li	a5,0
    800039d0:	ef9ff06f          	j	800038c8 <__memset+0xf0>
    800039d4:	00200e93          	li	t4,2
    800039d8:	e85ff06f          	j	8000385c <__memset+0x84>
    800039dc:	00400e93          	li	t4,4
    800039e0:	e7dff06f          	j	8000385c <__memset+0x84>
    800039e4:	00500e93          	li	t4,5
    800039e8:	e75ff06f          	j	8000385c <__memset+0x84>
    800039ec:	00600e93          	li	t4,6
    800039f0:	e6dff06f          	j	8000385c <__memset+0x84>

00000000800039f4 <__memmove>:
    800039f4:	ff010113          	addi	sp,sp,-16
    800039f8:	00813423          	sd	s0,8(sp)
    800039fc:	01010413          	addi	s0,sp,16
    80003a00:	0e060863          	beqz	a2,80003af0 <__memmove+0xfc>
    80003a04:	fff6069b          	addiw	a3,a2,-1
    80003a08:	0006881b          	sext.w	a6,a3
    80003a0c:	0ea5e863          	bltu	a1,a0,80003afc <__memmove+0x108>
    80003a10:	00758713          	addi	a4,a1,7
    80003a14:	00a5e7b3          	or	a5,a1,a0
    80003a18:	40a70733          	sub	a4,a4,a0
    80003a1c:	0077f793          	andi	a5,a5,7
    80003a20:	00f73713          	sltiu	a4,a4,15
    80003a24:	00174713          	xori	a4,a4,1
    80003a28:	0017b793          	seqz	a5,a5
    80003a2c:	00e7f7b3          	and	a5,a5,a4
    80003a30:	10078863          	beqz	a5,80003b40 <__memmove+0x14c>
    80003a34:	00900793          	li	a5,9
    80003a38:	1107f463          	bgeu	a5,a6,80003b40 <__memmove+0x14c>
    80003a3c:	0036581b          	srliw	a6,a2,0x3
    80003a40:	fff8081b          	addiw	a6,a6,-1
    80003a44:	02081813          	slli	a6,a6,0x20
    80003a48:	01d85893          	srli	a7,a6,0x1d
    80003a4c:	00858813          	addi	a6,a1,8
    80003a50:	00058793          	mv	a5,a1
    80003a54:	00050713          	mv	a4,a0
    80003a58:	01088833          	add	a6,a7,a6
    80003a5c:	0007b883          	ld	a7,0(a5)
    80003a60:	00878793          	addi	a5,a5,8
    80003a64:	00870713          	addi	a4,a4,8
    80003a68:	ff173c23          	sd	a7,-8(a4)
    80003a6c:	ff0798e3          	bne	a5,a6,80003a5c <__memmove+0x68>
    80003a70:	ff867713          	andi	a4,a2,-8
    80003a74:	02071793          	slli	a5,a4,0x20
    80003a78:	0207d793          	srli	a5,a5,0x20
    80003a7c:	00f585b3          	add	a1,a1,a5
    80003a80:	40e686bb          	subw	a3,a3,a4
    80003a84:	00f507b3          	add	a5,a0,a5
    80003a88:	06e60463          	beq	a2,a4,80003af0 <__memmove+0xfc>
    80003a8c:	0005c703          	lbu	a4,0(a1)
    80003a90:	00e78023          	sb	a4,0(a5)
    80003a94:	04068e63          	beqz	a3,80003af0 <__memmove+0xfc>
    80003a98:	0015c603          	lbu	a2,1(a1)
    80003a9c:	00100713          	li	a4,1
    80003aa0:	00c780a3          	sb	a2,1(a5)
    80003aa4:	04e68663          	beq	a3,a4,80003af0 <__memmove+0xfc>
    80003aa8:	0025c603          	lbu	a2,2(a1)
    80003aac:	00200713          	li	a4,2
    80003ab0:	00c78123          	sb	a2,2(a5)
    80003ab4:	02e68e63          	beq	a3,a4,80003af0 <__memmove+0xfc>
    80003ab8:	0035c603          	lbu	a2,3(a1)
    80003abc:	00300713          	li	a4,3
    80003ac0:	00c781a3          	sb	a2,3(a5)
    80003ac4:	02e68663          	beq	a3,a4,80003af0 <__memmove+0xfc>
    80003ac8:	0045c603          	lbu	a2,4(a1)
    80003acc:	00400713          	li	a4,4
    80003ad0:	00c78223          	sb	a2,4(a5)
    80003ad4:	00e68e63          	beq	a3,a4,80003af0 <__memmove+0xfc>
    80003ad8:	0055c603          	lbu	a2,5(a1)
    80003adc:	00500713          	li	a4,5
    80003ae0:	00c782a3          	sb	a2,5(a5)
    80003ae4:	00e68663          	beq	a3,a4,80003af0 <__memmove+0xfc>
    80003ae8:	0065c703          	lbu	a4,6(a1)
    80003aec:	00e78323          	sb	a4,6(a5)
    80003af0:	00813403          	ld	s0,8(sp)
    80003af4:	01010113          	addi	sp,sp,16
    80003af8:	00008067          	ret
    80003afc:	02061713          	slli	a4,a2,0x20
    80003b00:	02075713          	srli	a4,a4,0x20
    80003b04:	00e587b3          	add	a5,a1,a4
    80003b08:	f0f574e3          	bgeu	a0,a5,80003a10 <__memmove+0x1c>
    80003b0c:	02069613          	slli	a2,a3,0x20
    80003b10:	02065613          	srli	a2,a2,0x20
    80003b14:	fff64613          	not	a2,a2
    80003b18:	00e50733          	add	a4,a0,a4
    80003b1c:	00c78633          	add	a2,a5,a2
    80003b20:	fff7c683          	lbu	a3,-1(a5)
    80003b24:	fff78793          	addi	a5,a5,-1
    80003b28:	fff70713          	addi	a4,a4,-1
    80003b2c:	00d70023          	sb	a3,0(a4)
    80003b30:	fec798e3          	bne	a5,a2,80003b20 <__memmove+0x12c>
    80003b34:	00813403          	ld	s0,8(sp)
    80003b38:	01010113          	addi	sp,sp,16
    80003b3c:	00008067          	ret
    80003b40:	02069713          	slli	a4,a3,0x20
    80003b44:	02075713          	srli	a4,a4,0x20
    80003b48:	00170713          	addi	a4,a4,1
    80003b4c:	00e50733          	add	a4,a0,a4
    80003b50:	00050793          	mv	a5,a0
    80003b54:	0005c683          	lbu	a3,0(a1)
    80003b58:	00178793          	addi	a5,a5,1
    80003b5c:	00158593          	addi	a1,a1,1
    80003b60:	fed78fa3          	sb	a3,-1(a5)
    80003b64:	fee798e3          	bne	a5,a4,80003b54 <__memmove+0x160>
    80003b68:	f89ff06f          	j	80003af0 <__memmove+0xfc>

0000000080003b6c <__putc>:
    80003b6c:	fe010113          	addi	sp,sp,-32
    80003b70:	00813823          	sd	s0,16(sp)
    80003b74:	00113c23          	sd	ra,24(sp)
    80003b78:	02010413          	addi	s0,sp,32
    80003b7c:	00050793          	mv	a5,a0
    80003b80:	fef40593          	addi	a1,s0,-17
    80003b84:	00100613          	li	a2,1
    80003b88:	00000513          	li	a0,0
    80003b8c:	fef407a3          	sb	a5,-17(s0)
    80003b90:	fffff097          	auipc	ra,0xfffff
    80003b94:	b3c080e7          	jalr	-1220(ra) # 800026cc <console_write>
    80003b98:	01813083          	ld	ra,24(sp)
    80003b9c:	01013403          	ld	s0,16(sp)
    80003ba0:	02010113          	addi	sp,sp,32
    80003ba4:	00008067          	ret

0000000080003ba8 <__getc>:
    80003ba8:	fe010113          	addi	sp,sp,-32
    80003bac:	00813823          	sd	s0,16(sp)
    80003bb0:	00113c23          	sd	ra,24(sp)
    80003bb4:	02010413          	addi	s0,sp,32
    80003bb8:	fe840593          	addi	a1,s0,-24
    80003bbc:	00100613          	li	a2,1
    80003bc0:	00000513          	li	a0,0
    80003bc4:	fffff097          	auipc	ra,0xfffff
    80003bc8:	ae8080e7          	jalr	-1304(ra) # 800026ac <console_read>
    80003bcc:	fe844503          	lbu	a0,-24(s0)
    80003bd0:	01813083          	ld	ra,24(sp)
    80003bd4:	01013403          	ld	s0,16(sp)
    80003bd8:	02010113          	addi	sp,sp,32
    80003bdc:	00008067          	ret

0000000080003be0 <console_handler>:
    80003be0:	fe010113          	addi	sp,sp,-32
    80003be4:	00813823          	sd	s0,16(sp)
    80003be8:	00113c23          	sd	ra,24(sp)
    80003bec:	00913423          	sd	s1,8(sp)
    80003bf0:	02010413          	addi	s0,sp,32
    80003bf4:	14202773          	csrr	a4,scause
    80003bf8:	100027f3          	csrr	a5,sstatus
    80003bfc:	0027f793          	andi	a5,a5,2
    80003c00:	06079e63          	bnez	a5,80003c7c <console_handler+0x9c>
    80003c04:	00074c63          	bltz	a4,80003c1c <console_handler+0x3c>
    80003c08:	01813083          	ld	ra,24(sp)
    80003c0c:	01013403          	ld	s0,16(sp)
    80003c10:	00813483          	ld	s1,8(sp)
    80003c14:	02010113          	addi	sp,sp,32
    80003c18:	00008067          	ret
    80003c1c:	0ff77713          	andi	a4,a4,255
    80003c20:	00900793          	li	a5,9
    80003c24:	fef712e3          	bne	a4,a5,80003c08 <console_handler+0x28>
    80003c28:	ffffe097          	auipc	ra,0xffffe
    80003c2c:	6dc080e7          	jalr	1756(ra) # 80002304 <plic_claim>
    80003c30:	00a00793          	li	a5,10
    80003c34:	00050493          	mv	s1,a0
    80003c38:	02f50c63          	beq	a0,a5,80003c70 <console_handler+0x90>
    80003c3c:	fc0506e3          	beqz	a0,80003c08 <console_handler+0x28>
    80003c40:	00050593          	mv	a1,a0
    80003c44:	00000517          	auipc	a0,0x0
    80003c48:	4fc50513          	addi	a0,a0,1276 # 80004140 <CONSOLE_STATUS+0x130>
    80003c4c:	fffff097          	auipc	ra,0xfffff
    80003c50:	afc080e7          	jalr	-1284(ra) # 80002748 <__printf>
    80003c54:	01013403          	ld	s0,16(sp)
    80003c58:	01813083          	ld	ra,24(sp)
    80003c5c:	00048513          	mv	a0,s1
    80003c60:	00813483          	ld	s1,8(sp)
    80003c64:	02010113          	addi	sp,sp,32
    80003c68:	ffffe317          	auipc	t1,0xffffe
    80003c6c:	6d430067          	jr	1748(t1) # 8000233c <plic_complete>
    80003c70:	fffff097          	auipc	ra,0xfffff
    80003c74:	3e0080e7          	jalr	992(ra) # 80003050 <uartintr>
    80003c78:	fddff06f          	j	80003c54 <console_handler+0x74>
    80003c7c:	00000517          	auipc	a0,0x0
    80003c80:	5c450513          	addi	a0,a0,1476 # 80004240 <digits+0x78>
    80003c84:	fffff097          	auipc	ra,0xfffff
    80003c88:	a68080e7          	jalr	-1432(ra) # 800026ec <panic>
	...
