
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00004117          	auipc	sp,0x4
    80000004:	66813103          	ld	sp,1640(sp) # 80004668 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	261010ef          	jal	ra,80001a7c <start>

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
    addi sp, sp, -272
    80001004:	ef010113          	addi	sp,sp,-272
    sd tp, 240(sp)
    80001008:	0e413823          	sd	tp,240(sp)
    sd gp, 232(sp)
    8000100c:	0e313423          	sd	gp,232(sp)
    sd ra, 224(sp)
    80001010:	0e113023          	sd	ra,224(sp)
    sd s11, 216(sp)
    80001014:	0db13c23          	sd	s11,216(sp)
    sd s10, 208(sp)
    80001018:	0da13823          	sd	s10,208(sp)
    sd s9, 200(sp)
    8000101c:	0d913423          	sd	s9,200(sp)
    sd s8, 192(sp)
    80001020:	0d813023          	sd	s8,192(sp)
    sd s7, 184(sp)
    80001024:	0b713c23          	sd	s7,184(sp)
    sd s6, 176(sp)
    80001028:	0b613823          	sd	s6,176(sp)
    sd s5, 168(sp)
    8000102c:	0b513423          	sd	s5,168(sp)
    sd s4, 160(sp)
    80001030:	0b413023          	sd	s4,160(sp)
    sd s3, 152(sp)
    80001034:	09313c23          	sd	s3,152(sp)
    sd s2, 144(sp)
    80001038:	09213823          	sd	s2,144(sp)
    sd s1, 136(sp)
    8000103c:	08913423          	sd	s1,136(sp)
    sd s0, 128(sp)
    80001040:	08813023          	sd	s0,128(sp)
    sd t6, 120(sp)
    80001044:	07f13c23          	sd	t6,120(sp)
    sd t5, 112(sp)
    80001048:	07e13823          	sd	t5,112(sp)
    sd t4, 104(sp)
    8000104c:	07d13423          	sd	t4,104(sp)
    sd t3, 96(sp)
    80001050:	07c13023          	sd	t3,96(sp)
    sd t2, 88(sp)
    80001054:	04713c23          	sd	t2,88(sp)
    sd t1, 80(sp)
    80001058:	04613823          	sd	t1,80(sp)
    sd t0, 72(sp)
    8000105c:	04513423          	sd	t0,72(sp)
    sd a7, 64(sp)
    80001060:	05113023          	sd	a7,64(sp)
    sd a6, 56(sp)
    80001064:	03013c23          	sd	a6,56(sp)
    sd a5, 48(sp)
    80001068:	02f13823          	sd	a5,48(sp)
    sd a4, 40(sp)
    8000106c:	02e13423          	sd	a4,40(sp)
    sd a3, 32(sp)
    80001070:	02d13023          	sd	a3,32(sp)
    sd a2, 24(sp)
    80001074:	00c13c23          	sd	a2,24(sp)
    sd a1, 16(sp)
    80001078:	00b13823          	sd	a1,16(sp)
    sd a0, 8(sp)
    8000107c:	00a13423          	sd	a0,8(sp)
    csrr t0, scause
    80001080:	142022f3          	csrr	t0,scause
    csrr t1, sepc
    80001084:	14102373          	csrr	t1,sepc
    csrr t2, sstatus
    80001088:	100023f3          	csrr	t2,sstatus
    sd t0, (sp)
    8000108c:	00513023          	sd	t0,0(sp)
    sd t1, 256(sp)
    80001090:	10613023          	sd	t1,256(sp)
    sd t2, 248(sp)
    80001094:	0e713c23          	sd	t2,248(sp)
    mv a0, sp
    80001098:	00010513          	mv	a0,sp
    mv t6, sp
    8000109c:	00010f93          	mv	t6,sp

    call trap_dispatch
    800010a0:	069000ef          	jal	ra,80001908 <trap_dispatch>

    #load context
    mv sp, t6
    800010a4:	000f8113          	mv	sp,t6
    ld t1, 256(sp)
    800010a8:	10013303          	ld	t1,256(sp)
    ld t2, 248(sp)
    800010ac:	0f813383          	ld	t2,248(sp)
    csrw sstatus, t2
    800010b0:	10039073          	csrw	sstatus,t2
    csrw sepc, t1
    800010b4:	14131073          	csrw	sepc,t1
    ld tp, 240(sp)
    800010b8:	0f013203          	ld	tp,240(sp)
    ld gp, 232(sp)
    800010bc:	0e813183          	ld	gp,232(sp)
    ld ra, 224(sp)
    800010c0:	0e013083          	ld	ra,224(sp)
    ld s11, 216(sp)
    800010c4:	0d813d83          	ld	s11,216(sp)
    ld s10, 208(sp)
    800010c8:	0d013d03          	ld	s10,208(sp)
    ld s9, 200(sp)
    800010cc:	0c813c83          	ld	s9,200(sp)
    ld s8, 192(sp)
    800010d0:	0c013c03          	ld	s8,192(sp)
    ld s7, 184(sp)
    800010d4:	0b813b83          	ld	s7,184(sp)
    ld s6, 176(sp)
    800010d8:	0b013b03          	ld	s6,176(sp)
    ld s5, 168(sp)
    800010dc:	0a813a83          	ld	s5,168(sp)
    ld s4, 160(sp)
    800010e0:	0a013a03          	ld	s4,160(sp)
    ld s3, 152(sp)
    800010e4:	09813983          	ld	s3,152(sp)
    ld s2, 144(sp)
    800010e8:	09013903          	ld	s2,144(sp)
    ld s1, 136(sp)
    800010ec:	08813483          	ld	s1,136(sp)
    ld s0, 128(sp)
    800010f0:	08013403          	ld	s0,128(sp)
    ld t6, 120(sp)
    800010f4:	07813f83          	ld	t6,120(sp)
    ld t5, 112(sp)
    800010f8:	07013f03          	ld	t5,112(sp)
    ld t4, 104(sp)
    800010fc:	06813e83          	ld	t4,104(sp)
    ld t3, 96(sp)
    80001100:	06013e03          	ld	t3,96(sp)
    ld t2, 88(sp)
    80001104:	05813383          	ld	t2,88(sp)
    ld t1, 80(sp)
    80001108:	05013303          	ld	t1,80(sp)
    ld t0, 72(sp)
    8000110c:	04813283          	ld	t0,72(sp)
    ld a7, 64(sp)
    80001110:	04013883          	ld	a7,64(sp)
    ld a6, 56(sp)
    80001114:	03813803          	ld	a6,56(sp)
    ld a5, 48(sp)
    80001118:	03013783          	ld	a5,48(sp)
    ld a4, 40(sp)
    8000111c:	02813703          	ld	a4,40(sp)
    ld a3, 32(sp)
    80001120:	02013683          	ld	a3,32(sp)
    ld a2, 24(sp)
    80001124:	01813603          	ld	a2,24(sp)
    ld a1, 16(sp)
    80001128:	01013583          	ld	a1,16(sp)
    ld a0, 8(sp)
    8000112c:	00813503          	ld	a0,8(sp)
    ld sp, 264(sp)
    80001130:	10813103          	ld	sp,264(sp)
    80001134:	10200073          	sret

0000000080001138 <syscall>:
#include "../h/syscall_c.h"
#include "../h/kernel/MemoryAllocator.h"

extern "C" uint64 syscall(uint64 a0, uint64 a1 = 0, uint64 a2 = 0, uint64 a3 = 0, uint64 a4 = 0, uint64 a5 = 0, uint64 a6 = 0, uint64 a7 = 0) {
    80001138:	ff010113          	addi	sp,sp,-16
    8000113c:	00813423          	sd	s0,8(sp)
    80001140:	01010413          	addi	s0,sp,16
    asm volatile("ecall");
    80001144:	00000073          	ecall
    return a0;
}
    80001148:	00813403          	ld	s0,8(sp)
    8000114c:	01010113          	addi	sp,sp,16
    80001150:	00008067          	ret

0000000080001154 <mem_alloc>:

void* mem_alloc(size_t size) {
    80001154:	ff010113          	addi	sp,sp,-16
    80001158:	00113423          	sd	ra,8(sp)
    8000115c:	00813023          	sd	s0,0(sp)
    80001160:	01010413          	addi	s0,sp,16
    return (void*)syscall(0x1, MemoryAllocator::blockify(size + 16)); // +16 se dodaje zbog header-a
    80001164:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001168:	00000097          	auipc	ra,0x0
    8000116c:	408080e7          	jalr	1032(ra) # 80001570 <_ZN15MemoryAllocator8blockifyEm>
    80001170:	00050593          	mv	a1,a0
    80001174:	00000893          	li	a7,0
    80001178:	00000813          	li	a6,0
    8000117c:	00000793          	li	a5,0
    80001180:	00000713          	li	a4,0
    80001184:	00000693          	li	a3,0
    80001188:	00000613          	li	a2,0
    8000118c:	00100513          	li	a0,1
    80001190:	00000097          	auipc	ra,0x0
    80001194:	fa8080e7          	jalr	-88(ra) # 80001138 <syscall>
}
    80001198:	00813083          	ld	ra,8(sp)
    8000119c:	00013403          	ld	s0,0(sp)
    800011a0:	01010113          	addi	sp,sp,16
    800011a4:	00008067          	ret

00000000800011a8 <mem_free>:

int mem_free(void* start) {
    800011a8:	ff010113          	addi	sp,sp,-16
    800011ac:	00113423          	sd	ra,8(sp)
    800011b0:	00813023          	sd	s0,0(sp)
    800011b4:	01010413          	addi	s0,sp,16
    800011b8:	00050593          	mv	a1,a0
    return (int)syscall(0x2, (uint64)start);
    800011bc:	00000893          	li	a7,0
    800011c0:	00000813          	li	a6,0
    800011c4:	00000793          	li	a5,0
    800011c8:	00000713          	li	a4,0
    800011cc:	00000693          	li	a3,0
    800011d0:	00000613          	li	a2,0
    800011d4:	00200513          	li	a0,2
    800011d8:	00000097          	auipc	ra,0x0
    800011dc:	f60080e7          	jalr	-160(ra) # 80001138 <syscall>
}
    800011e0:	0005051b          	sext.w	a0,a0
    800011e4:	00813083          	ld	ra,8(sp)
    800011e8:	00013403          	ld	s0,0(sp)
    800011ec:	01010113          	addi	sp,sp,16
    800011f0:	00008067          	ret

00000000800011f4 <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    800011f4:	fd010113          	addi	sp,sp,-48
    800011f8:	02113423          	sd	ra,40(sp)
    800011fc:	02813023          	sd	s0,32(sp)
    80001200:	00913c23          	sd	s1,24(sp)
    80001204:	01213823          	sd	s2,16(sp)
    80001208:	01313423          	sd	s3,8(sp)
    8000120c:	03010413          	addi	s0,sp,48
    80001210:	00050493          	mv	s1,a0
    80001214:	00058913          	mv	s2,a1
    80001218:	00060993          	mv	s3,a2
    void* stack = MemoryAllocator::allocateStack();
    8000121c:	00000097          	auipc	ra,0x0
    80001220:	51c080e7          	jalr	1308(ra) # 80001738 <_ZN15MemoryAllocator13allocateStackEv>
    80001224:	00050713          	mv	a4,a0
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg, (uint64)stack);
    80001228:	00000893          	li	a7,0
    8000122c:	00000813          	li	a6,0
    80001230:	00000793          	li	a5,0
    80001234:	00098693          	mv	a3,s3
    80001238:	00090613          	mv	a2,s2
    8000123c:	00048593          	mv	a1,s1
    80001240:	01100513          	li	a0,17
    80001244:	00000097          	auipc	ra,0x0
    80001248:	ef4080e7          	jalr	-268(ra) # 80001138 <syscall>
}
    8000124c:	0005051b          	sext.w	a0,a0
    80001250:	02813083          	ld	ra,40(sp)
    80001254:	02013403          	ld	s0,32(sp)
    80001258:	01813483          	ld	s1,24(sp)
    8000125c:	01013903          	ld	s2,16(sp)
    80001260:	00813983          	ld	s3,8(sp)
    80001264:	03010113          	addi	sp,sp,48
    80001268:	00008067          	ret

000000008000126c <thread_exit>:

int thread_exit() {
    8000126c:	ff010113          	addi	sp,sp,-16
    80001270:	00113423          	sd	ra,8(sp)
    80001274:	00813023          	sd	s0,0(sp)
    80001278:	01010413          	addi	s0,sp,16
    return (int)syscall(0x12);
    8000127c:	00000893          	li	a7,0
    80001280:	00000813          	li	a6,0
    80001284:	00000793          	li	a5,0
    80001288:	00000713          	li	a4,0
    8000128c:	00000693          	li	a3,0
    80001290:	00000613          	li	a2,0
    80001294:	00000593          	li	a1,0
    80001298:	01200513          	li	a0,18
    8000129c:	00000097          	auipc	ra,0x0
    800012a0:	e9c080e7          	jalr	-356(ra) # 80001138 <syscall>
}
    800012a4:	0005051b          	sext.w	a0,a0
    800012a8:	00813083          	ld	ra,8(sp)
    800012ac:	00013403          	ld	s0,0(sp)
    800012b0:	01010113          	addi	sp,sp,16
    800012b4:	00008067          	ret

00000000800012b8 <thread_dispatch>:

void thread_dispatch() {
    800012b8:	ff010113          	addi	sp,sp,-16
    800012bc:	00113423          	sd	ra,8(sp)
    800012c0:	00813023          	sd	s0,0(sp)
    800012c4:	01010413          	addi	s0,sp,16
    syscall(0x13);
    800012c8:	00000893          	li	a7,0
    800012cc:	00000813          	li	a6,0
    800012d0:	00000793          	li	a5,0
    800012d4:	00000713          	li	a4,0
    800012d8:	00000693          	li	a3,0
    800012dc:	00000613          	li	a2,0
    800012e0:	00000593          	li	a1,0
    800012e4:	01300513          	li	a0,19
    800012e8:	00000097          	auipc	ra,0x0
    800012ec:	e50080e7          	jalr	-432(ra) # 80001138 <syscall>
}
    800012f0:	00813083          	ld	ra,8(sp)
    800012f4:	00013403          	ld	s0,0(sp)
    800012f8:	01010113          	addi	sp,sp,16
    800012fc:	00008067          	ret

0000000080001300 <_ZN7KThread10threadExitEv>:
void KThread::wrapper(KThread* t) {
    t->startRoutine(t->arg);
    threadExit();
}

int KThread::threadExit() {
    80001300:	fe010113          	addi	sp,sp,-32
    80001304:	00113c23          	sd	ra,24(sp)
    80001308:	00813823          	sd	s0,16(sp)
    8000130c:	00913423          	sd	s1,8(sp)
    80001310:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001314:	00003797          	auipc	a5,0x3
    80001318:	3bc7b783          	ld	a5,956(a5) # 800046d0 <_ZN7KThread7runningE>
    8000131c:	0087b503          	ld	a0,8(a5)
    80001320:	00000097          	auipc	ra,0x0
    80001324:	458080e7          	jalr	1112(ra) # 80001778 <_ZN15MemoryAllocator7memFreeEPv>
    80001328:	04051263          	bnez	a0,8000136c <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    8000132c:	00003517          	auipc	a0,0x3
    80001330:	3a453503          	ld	a0,932(a0) # 800046d0 <_ZN7KThread7runningE>
    80001334:	00000097          	auipc	ra,0x0
    80001338:	444080e7          	jalr	1092(ra) # 80001778 <_ZN15MemoryAllocator7memFreeEPv>
    8000133c:	00050493          	mv	s1,a0
    80001340:	02051a63          	bnez	a0,80001374 <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    80001344:	00003797          	auipc	a5,0x3
    80001348:	3807b623          	sd	zero,908(a5) # 800046d0 <_ZN7KThread7runningE>

    Scheduler::yield();
    8000134c:	00000097          	auipc	ra,0x0
    80001350:	1c0080e7          	jalr	448(ra) # 8000150c <_ZN9Scheduler5yieldEv>
    return 0;
}
    80001354:	00048513          	mv	a0,s1
    80001358:	01813083          	ld	ra,24(sp)
    8000135c:	01013403          	ld	s0,16(sp)
    80001360:	00813483          	ld	s1,8(sp)
    80001364:	02010113          	addi	sp,sp,32
    80001368:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    8000136c:	fff00493          	li	s1,-1
    80001370:	fe5ff06f          	j	80001354 <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001374:	ffe00493          	li	s1,-2
    80001378:	fddff06f          	j	80001354 <_ZN7KThread10threadExitEv+0x54>

000000008000137c <_ZN7KThread7wrapperEPS_>:
void KThread::wrapper(KThread* t) {
    8000137c:	ff010113          	addi	sp,sp,-16
    80001380:	00113423          	sd	ra,8(sp)
    80001384:	00813023          	sd	s0,0(sp)
    80001388:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    8000138c:	01853783          	ld	a5,24(a0)
    80001390:	02053503          	ld	a0,32(a0)
    80001394:	000780e7          	jalr	a5
    threadExit();
    80001398:	00000097          	auipc	ra,0x0
    8000139c:	f68080e7          	jalr	-152(ra) # 80001300 <_ZN7KThread10threadExitEv>
}
    800013a0:	00813083          	ld	ra,8(sp)
    800013a4:	00013403          	ld	s0,0(sp)
    800013a8:	01010113          	addi	sp,sp,16
    800013ac:	00008067          	ret

00000000800013b0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    800013b0:	fd010113          	addi	sp,sp,-48
    800013b4:	02113423          	sd	ra,40(sp)
    800013b8:	02813023          	sd	s0,32(sp)
    800013bc:	00913c23          	sd	s1,24(sp)
    800013c0:	01213823          	sd	s2,16(sp)
    800013c4:	01313423          	sd	s3,8(sp)
    800013c8:	01413023          	sd	s4,0(sp)
    800013cc:	03010413          	addi	s0,sp,48
    800013d0:	00050913          	mv	s2,a0
    800013d4:	00058a13          	mv	s4,a1
    800013d8:	00060993          	mv	s3,a2
    800013dc:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    800013e0:	03000513          	li	a0,48
    800013e4:	00000097          	auipc	ra,0x0
    800013e8:	18c080e7          	jalr	396(ra) # 80001570 <_ZN15MemoryAllocator8blockifyEm>
    800013ec:	00000097          	auipc	ra,0x0
    800013f0:	228080e7          	jalr	552(ra) # 80001614 <_ZN15MemoryAllocator8memAllocEm>
    800013f4:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    800013f8:	08050663          	beqz	a0,80001484 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xd4>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    800013fc:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - (uint64)DEFAULT_STACK_SIZE;
    80001400:	fffff7b7          	lui	a5,0xfffff
    80001404:	00f487b3          	add	a5,s1,a5
    80001408:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    8000140c:	01453c23          	sd	s4,24(a0)
    t->arg = arg;
    80001410:	03353023          	sd	s3,32(a0)
    t->timeSlice = DEFAULT_TIME_SLICE;
    80001414:	00200793          	li	a5,2
    80001418:	00f53823          	sd	a5,16(a0)
    t->nextReady = nullptr;
    8000141c:	02053423          	sd	zero,40(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    80001420:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    80001424:	00000797          	auipc	a5,0x0
    80001428:	f5878793          	addi	a5,a5,-168 # 8000137c <_ZN7KThread7wrapperEPS_>
    8000142c:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    80001430:	02000793          	li	a5,32
    80001434:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001438:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -272\n"
                 "sd s1, 256(s0)\n"
                 "sd s2, 248(s0)\n"
                 "sd s3, 8(s0)");
    8000143c:	fe843c23          	sd	s0,-8(s0)
    80001440:	ef040413          	addi	s0,s0,-272
    80001444:	10943023          	sd	s1,256(s0)
    80001448:	0f243c23          	sd	s2,248(s0)
    8000144c:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    80001450:	00040793          	mv	a5,s0
    80001454:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    80001458:	00000097          	auipc	ra,0x0
    8000145c:	034080e7          	jalr	52(ra) # 8000148c <_ZN9Scheduler3putEP7KThread>
    return 0;
    80001460:	00000513          	li	a0,0
}
    80001464:	02813083          	ld	ra,40(sp)
    80001468:	02013403          	ld	s0,32(sp)
    8000146c:	01813483          	ld	s1,24(sp)
    80001470:	01013903          	ld	s2,16(sp)
    80001474:	00813983          	ld	s3,8(sp)
    80001478:	00013a03          	ld	s4,0(sp)
    8000147c:	03010113          	addi	sp,sp,48
    80001480:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001484:	fff00513          	li	a0,-1
    80001488:	fddff06f          	j	80001464 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xb4>

000000008000148c <_ZN9Scheduler3putEP7KThread>:
    put(KThread::running);
    if (!(KThread::running = get())) asm volatile("mv t6, %0" : : "r"(bootSp));
    else asm volatile("mv t6, %0" : : "r"(KThread::running->sp));
}

void Scheduler::put(KThread* t) {
    8000148c:	ff010113          	addi	sp,sp,-16
    80001490:	00813423          	sd	s0,8(sp)
    80001494:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    80001498:	02050263          	beqz	a0,800014bc <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    8000149c:	00003797          	auipc	a5,0x3
    800014a0:	23c7b783          	ld	a5,572(a5) # 800046d8 <_ZN9Scheduler9readyHeadE>
    800014a4:	02078263          	beqz	a5,800014c8 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    800014a8:	00003797          	auipc	a5,0x3
    800014ac:	23078793          	addi	a5,a5,560 # 800046d8 <_ZN9Scheduler9readyHeadE>
    800014b0:	0087b703          	ld	a4,8(a5)
    800014b4:	02a73423          	sd	a0,40(a4)
        readyTail = t;
    800014b8:	00a7b423          	sd	a0,8(a5)
    }
}
    800014bc:	00813403          	ld	s0,8(sp)
    800014c0:	01010113          	addi	sp,sp,16
    800014c4:	00008067          	ret
        readyHead = readyTail = t;
    800014c8:	00003797          	auipc	a5,0x3
    800014cc:	21078793          	addi	a5,a5,528 # 800046d8 <_ZN9Scheduler9readyHeadE>
    800014d0:	00a7b423          	sd	a0,8(a5)
    800014d4:	00a7b023          	sd	a0,0(a5)
    800014d8:	fe5ff06f          	j	800014bc <_ZN9Scheduler3putEP7KThread+0x30>

00000000800014dc <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800014dc:	ff010113          	addi	sp,sp,-16
    800014e0:	00813423          	sd	s0,8(sp)
    800014e4:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    800014e8:	00003517          	auipc	a0,0x3
    800014ec:	1f053503          	ld	a0,496(a0) # 800046d8 <_ZN9Scheduler9readyHeadE>
    800014f0:	00050863          	beqz	a0,80001500 <_ZN9Scheduler3getEv+0x24>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    800014f4:	02853783          	ld	a5,40(a0)
    800014f8:	00003717          	auipc	a4,0x3
    800014fc:	1ef73023          	sd	a5,480(a4) # 800046d8 <_ZN9Scheduler9readyHeadE>
    return ret;
}
    80001500:	00813403          	ld	s0,8(sp)
    80001504:	01010113          	addi	sp,sp,16
    80001508:	00008067          	ret

000000008000150c <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    8000150c:	fe010113          	addi	sp,sp,-32
    80001510:	00113c23          	sd	ra,24(sp)
    80001514:	00813823          	sd	s0,16(sp)
    80001518:	00913423          	sd	s1,8(sp)
    8000151c:	02010413          	addi	s0,sp,32
    put(KThread::running);
    80001520:	00003497          	auipc	s1,0x3
    80001524:	1604b483          	ld	s1,352(s1) # 80004680 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001528:	0004b503          	ld	a0,0(s1)
    8000152c:	00000097          	auipc	ra,0x0
    80001530:	f60080e7          	jalr	-160(ra) # 8000148c <_ZN9Scheduler3putEP7KThread>
    if (!(KThread::running = get())) asm volatile("mv t6, %0" : : "r"(bootSp));
    80001534:	00000097          	auipc	ra,0x0
    80001538:	fa8080e7          	jalr	-88(ra) # 800014dc <_ZN9Scheduler3getEv>
    8000153c:	00a4b023          	sd	a0,0(s1)
    80001540:	02050063          	beqz	a0,80001560 <_ZN9Scheduler5yieldEv+0x54>
    else asm volatile("mv t6, %0" : : "r"(KThread::running->sp));
    80001544:	00053783          	ld	a5,0(a0)
    80001548:	00078f93          	mv	t6,a5
}
    8000154c:	01813083          	ld	ra,24(sp)
    80001550:	01013403          	ld	s0,16(sp)
    80001554:	00813483          	ld	s1,8(sp)
    80001558:	02010113          	addi	sp,sp,32
    8000155c:	00008067          	ret
    if (!(KThread::running = get())) asm volatile("mv t6, %0" : : "r"(bootSp));
    80001560:	00003797          	auipc	a5,0x3
    80001564:	1887b783          	ld	a5,392(a5) # 800046e8 <_ZN9Scheduler6bootSpE>
    80001568:	00078f93          	mv	t6,a5
    8000156c:	fe1ff06f          	j	8000154c <_ZN9Scheduler5yieldEv+0x40>

0000000080001570 <_ZN15MemoryAllocator8blockifyEm>:
#include "../../h/kernel/MemoryAllocator.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001570:	ff010113          	addi	sp,sp,-16
    80001574:	00813423          	sd	s0,8(sp)
    80001578:	01010413          	addi	s0,sp,16
    return (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    8000157c:	03f50513          	addi	a0,a0,63
}
    80001580:	00655513          	srli	a0,a0,0x6
    80001584:	00813403          	ld	s0,8(sp)
    80001588:	01010113          	addi	sp,sp,16
    8000158c:	00008067          	ret

0000000080001590 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2));
}

void MemoryAllocator::initMemory() {
    80001590:	ff010113          	addi	sp,sp,-16
    80001594:	00813423          	sd	s0,8(sp)
    80001598:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    8000159c:	00003797          	auipc	a5,0x3
    800015a0:	0bc7b783          	ld	a5,188(a5) # 80004658 <_GLOBAL_OFFSET_TABLE_+0x8>
    800015a4:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    800015a8:	00003717          	auipc	a4,0x3
    800015ac:	0d073703          	ld	a4,208(a4) # 80004678 <_GLOBAL_OFFSET_TABLE_+0x28>
    800015b0:	00073703          	ld	a4,0(a4)
    800015b4:	40f70733          	sub	a4,a4,a5
    800015b8:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    800015bc:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    800015c0:	00003717          	auipc	a4,0x3
    800015c4:	12f73823          	sd	a5,304(a4) # 800046f0 <_ZN15MemoryAllocator6fmHeadE>
}
    800015c8:	00813403          	ld	s0,8(sp)
    800015cc:	01010113          	addi	sp,sp,16
    800015d0:	00008067          	ret

00000000800015d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    800015d4:	ff010113          	addi	sp,sp,-16
    800015d8:	00813423          	sd	s0,8(sp)
    800015dc:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    800015e0:	02050463          	beqz	a0,80001608 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    800015e4:	02058263          	beqz	a1,80001608 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    800015e8:	00053783          	ld	a5,0(a0)
    800015ec:	00f50733          	add	a4,a0,a5
    800015f0:	00b71c63          	bne	a4,a1,80001608 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    800015f4:	0085b703          	ld	a4,8(a1)
    800015f8:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    800015fc:	0005b703          	ld	a4,0(a1)
    80001600:	00e787b3          	add	a5,a5,a4
    80001604:	00f53023          	sd	a5,0(a0)
}
    80001608:	00813403          	ld	s0,8(sp)
    8000160c:	01010113          	addi	sp,sp,16
    80001610:	00008067          	ret

0000000080001614 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    80001614:	fd010113          	addi	sp,sp,-48
    80001618:	02113423          	sd	ra,40(sp)
    8000161c:	02813023          	sd	s0,32(sp)
    80001620:	00913c23          	sd	s1,24(sp)
    80001624:	01213823          	sd	s2,16(sp)
    80001628:	01313423          	sd	s3,8(sp)
    8000162c:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001630:	10050063          	beqz	a0,80001730 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001634:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    80001638:	00003797          	auipc	a5,0x3
    8000163c:	0b87b783          	ld	a5,184(a5) # 800046f0 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001640:	00003717          	auipc	a4,0x3
    80001644:	03873703          	ld	a4,56(a4) # 80004678 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001648:	00073683          	ld	a3,0(a4)
    8000164c:	00003717          	auipc	a4,0x3
    80001650:	00c73703          	ld	a4,12(a4) # 80004658 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001654:	00073703          	ld	a4,0(a4)
    80001658:	40e686b3          	sub	a3,a3,a4
    8000165c:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001660:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    80001664:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001668:	00000613          	li	a2,0
    8000166c:	00c0006f          	j	80001678 <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001670:	00078613          	mv	a2,a5
        fm = fm->next;
    80001674:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001678:	02078263          	beqz	a5,8000169c <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    8000167c:	0007b703          	ld	a4,0(a5)
    80001680:	fe9768e3          	bltu	a4,s1,80001670 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    80001684:	40970733          	sub	a4,a4,s1
    80001688:	fed774e3          	bgeu	a4,a3,80001670 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    8000168c:	00060513          	mv	a0,a2
            best_fit = fm;
    80001690:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    80001694:	00070693          	mv	a3,a4
    80001698:	fd9ff06f          	j	80001670 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    8000169c:	06090463          	beqz	s2,80001704 <_ZN15MemoryAllocator8memAllocEm+0xf0>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    800016a0:	00f00793          	li	a5,15
    800016a4:	02d7e263          	bltu	a5,a3,800016c8 <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    800016a8:	00050863          	beqz	a0,800016b8 <_ZN15MemoryAllocator8memAllocEm+0xa4>
    800016ac:	00893783          	ld	a5,8(s2)
    800016b0:	00f53423          	sd	a5,8(a0)
    800016b4:	0480006f          	j	800016fc <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    800016b8:	00893783          	ld	a5,8(s2)
    800016bc:	00003717          	auipc	a4,0x3
    800016c0:	02f73a23          	sd	a5,52(a4) # 800046f0 <_ZN15MemoryAllocator6fmHeadE>
    800016c4:	0380006f          	j	800016fc <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800016c8:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    800016cc:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    800016d0:	04050a63          	beqz	a0,80001724 <_ZN15MemoryAllocator8memAllocEm+0x110>
    800016d4:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    800016d8:	00893783          	ld	a5,8(s2)
    800016dc:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    800016e0:	00098593          	mv	a1,s3
    800016e4:	00000097          	auipc	ra,0x0
    800016e8:	ef0080e7          	jalr	-272(ra) # 800015d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    800016ec:	0089b583          	ld	a1,8(s3)
    800016f0:	00098513          	mv	a0,s3
    800016f4:	00000097          	auipc	ra,0x0
    800016f8:	ee0080e7          	jalr	-288(ra) # 800015d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    800016fc:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 2;
    80001700:	01090913          	addi	s2,s2,16
    return alloc;
}
    80001704:	00090513          	mv	a0,s2
    80001708:	02813083          	ld	ra,40(sp)
    8000170c:	02013403          	ld	s0,32(sp)
    80001710:	01813483          	ld	s1,24(sp)
    80001714:	01013903          	ld	s2,16(sp)
    80001718:	00813983          	ld	s3,8(sp)
    8000171c:	03010113          	addi	sp,sp,48
    80001720:	00008067          	ret
        else fmHead = remainder;
    80001724:	00003797          	auipc	a5,0x3
    80001728:	fd37b623          	sd	s3,-52(a5) # 800046f0 <_ZN15MemoryAllocator6fmHeadE>
    8000172c:	fadff06f          	j	800016d8 <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001730:	00000913          	li	s2,0
    80001734:	fd1ff06f          	j	80001704 <_ZN15MemoryAllocator8memAllocEm+0xf0>

0000000080001738 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001738:	ff010113          	addi	sp,sp,-16
    8000173c:	00113423          	sd	ra,8(sp)
    80001740:	00813023          	sd	s0,0(sp)
    80001744:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    80001748:	00001537          	lui	a0,0x1
    8000174c:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001750:	00000097          	auipc	ra,0x0
    80001754:	e20080e7          	jalr	-480(ra) # 80001570 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001758:	00000097          	auipc	ra,0x0
    8000175c:	ebc080e7          	jalr	-324(ra) # 80001614 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2));
    80001760:	ff053783          	ld	a5,-16(a0)
}
    80001764:	00f50533          	add	a0,a0,a5
    80001768:	00813083          	ld	ra,8(sp)
    8000176c:	00013403          	ld	s0,0(sp)
    80001770:	01010113          	addi	sp,sp,16
    80001774:	00008067          	ret

0000000080001778 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001778:	0a050863          	beqz	a0,80001828 <_ZN15MemoryAllocator7memFreeEPv+0xb0>
int MemoryAllocator::memFree(void* start) {
    8000177c:	fe010113          	addi	sp,sp,-32
    80001780:	00113c23          	sd	ra,24(sp)
    80001784:	00813823          	sd	s0,16(sp)
    80001788:	00913423          	sd	s1,8(sp)
    8000178c:	01213023          	sd	s2,0(sp)
    80001790:	02010413          	addi	s0,sp,32
    80001794:	00050793          	mv	a5,a0
    start = (size_t*)start - 1;
    80001798:	ff850913          	addi	s2,a0,-8
    size_t size = *(size_t*)start;
    8000179c:	ff853703          	ld	a4,-8(a0)

    FreeMem* fm = fmHead;
    800017a0:	00003497          	auipc	s1,0x3
    800017a4:	f504b483          	ld	s1,-176(s1) # 800046f0 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    800017a8:	00000513          	li	a0,0

    while (fm && (size_t)fm < (size_t)start) {
    800017ac:	00048a63          	beqz	s1,800017c0 <_ZN15MemoryAllocator7memFreeEPv+0x48>
    800017b0:	0124f863          	bgeu	s1,s2,800017c0 <_ZN15MemoryAllocator7memFreeEPv+0x48>
        fm_prev = fm;
    800017b4:	00048513          	mv	a0,s1
        fm = fm->next;
    800017b8:	0084b483          	ld	s1,8(s1)
    while (fm && (size_t)fm < (size_t)start) {
    800017bc:	ff1ff06f          	j	800017ac <_ZN15MemoryAllocator7memFreeEPv+0x34>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    800017c0:	00e90733          	add	a4,s2,a4
    800017c4:	00003697          	auipc	a3,0x3
    800017c8:	eb46b683          	ld	a3,-332(a3) # 80004678 <_GLOBAL_OFFSET_TABLE_+0x28>
    800017cc:	0006b683          	ld	a3,0(a3)
    800017d0:	06e6e063          	bltu	a3,a4,80001830 <_ZN15MemoryAllocator7memFreeEPv+0xb8>
    800017d4:	06e4e263          	bltu	s1,a4,80001838 <_ZN15MemoryAllocator7memFreeEPv+0xc0>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    800017d8:	04050263          	beqz	a0,8000181c <_ZN15MemoryAllocator7memFreeEPv+0xa4>
    800017dc:	01253423          	sd	s2,8(a0)
    else fmHead = new_fm;
    new_fm->next = fm;
    800017e0:	0097b023          	sd	s1,0(a5)

    tryMerge(fm_prev, new_fm);
    800017e4:	00090593          	mv	a1,s2
    800017e8:	00000097          	auipc	ra,0x0
    800017ec:	dec080e7          	jalr	-532(ra) # 800015d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(new_fm, fm);
    800017f0:	00048593          	mv	a1,s1
    800017f4:	00090513          	mv	a0,s2
    800017f8:	00000097          	auipc	ra,0x0
    800017fc:	ddc080e7          	jalr	-548(ra) # 800015d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001800:	00000513          	li	a0,0
    80001804:	01813083          	ld	ra,24(sp)
    80001808:	01013403          	ld	s0,16(sp)
    8000180c:	00813483          	ld	s1,8(sp)
    80001810:	00013903          	ld	s2,0(sp)
    80001814:	02010113          	addi	sp,sp,32
    80001818:	00008067          	ret
    else fmHead = new_fm;
    8000181c:	00003717          	auipc	a4,0x3
    80001820:	ed273a23          	sd	s2,-300(a4) # 800046f0 <_ZN15MemoryAllocator6fmHeadE>
    80001824:	fbdff06f          	j	800017e0 <_ZN15MemoryAllocator7memFreeEPv+0x68>
    if (!start) return -1;
    80001828:	fff00513          	li	a0,-1
    8000182c:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    80001830:	ffe00513          	li	a0,-2
    80001834:	fd1ff06f          	j	80001804 <_ZN15MemoryAllocator7memFreeEPv+0x8c>
    80001838:	ffe00513          	li	a0,-2
    8000183c:	fc9ff06f          	j	80001804 <_ZN15MemoryAllocator7memFreeEPv+0x8c>

0000000080001840 <user_entry>:
#include "../h/kernel/KThread.h"
#include "../h/kernel/MemoryAllocator.h"
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void user_entry(void*) {
    80001840:	ff010113          	addi	sp,sp,-16
    80001844:	00113423          	sd	ra,8(sp)
    80001848:	00813023          	sd	s0,0(sp)
    8000184c:	01010413          	addi	s0,sp,16
    __putc('h');
    80001850:	06800513          	li	a0,104
    80001854:	00002097          	auipc	ra,0x2
    80001858:	2e8080e7          	jalr	744(ra) # 80003b3c <__putc>
    __putc('i');
    8000185c:	06900513          	li	a0,105
    80001860:	00002097          	auipc	ra,0x2
    80001864:	2dc080e7          	jalr	732(ra) # 80003b3c <__putc>
    __putc('\n');
    80001868:	00a00513          	li	a0,10
    8000186c:	00002097          	auipc	ra,0x2
    80001870:	2d0080e7          	jalr	720(ra) # 80003b3c <__putc>

    //userMain();
}
    80001874:	00813083          	ld	ra,8(sp)
    80001878:	00013403          	ld	s0,0(sp)
    8000187c:	01010113          	addi	sp,sp,16
    80001880:	00008067          	ret

0000000080001884 <main>:

extern "C" void main() {
    80001884:	fd010113          	addi	sp,sp,-48
    80001888:	02113423          	sd	ra,40(sp)
    8000188c:	02813023          	sd	s0,32(sp)
    80001890:	00913c23          	sd	s1,24(sp)
    80001894:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    80001898:	00000097          	auipc	ra,0x0
    8000189c:	cf8080e7          	jalr	-776(ra) # 80001590 <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    800018a0:	00003297          	auipc	t0,0x3
    800018a4:	dd02b283          	ld	t0,-560(t0) # 80004670 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    800018a8:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    800018ac:	00000097          	auipc	ra,0x0
    800018b0:	e8c080e7          	jalr	-372(ra) # 80001738 <_ZN15MemoryAllocator13allocateStackEv>
    800018b4:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    800018b8:	00048693          	mv	a3,s1
    800018bc:	00000613          	li	a2,0
    800018c0:	00000597          	auipc	a1,0x0
    800018c4:	f8058593          	addi	a1,a1,-128 # 80001840 <user_entry>
    800018c8:	fd840513          	addi	a0,s0,-40
    800018cc:	00000097          	auipc	ra,0x0
    800018d0:	ae4080e7          	jalr	-1308(ra) # 800013b0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    800018d4:	fe0512e3          	bnez	a0,800018b8 <main+0x34>

    // poziv za promenu konteksta
    asm volatile("mv %0, sp": "=r"(Scheduler::bootSp));
    800018d8:	00010793          	mv	a5,sp
    Scheduler::bootSp -= 272;
    800018dc:	ef078793          	addi	a5,a5,-272
    800018e0:	00003717          	auipc	a4,0x3
    800018e4:	d8073703          	ld	a4,-640(a4) # 80004660 <_GLOBAL_OFFSET_TABLE_+0x10>
    800018e8:	00f73023          	sd	a5,0(a4)
    thread_dispatch();
    800018ec:	00000097          	auipc	ra,0x0
    800018f0:	9cc080e7          	jalr	-1588(ra) # 800012b8 <thread_dispatch>
    800018f4:	02813083          	ld	ra,40(sp)
    800018f8:	02013403          	ld	s0,32(sp)
    800018fc:	01813483          	ld	s1,24(sp)
    80001900:	03010113          	addi	sp,sp,48
    80001904:	00008067          	ret

0000000080001908 <trap_dispatch>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" void trap_dispatch(trap_frame* tf) {
    80001908:	fe010113          	addi	sp,sp,-32
    8000190c:	00113c23          	sd	ra,24(sp)
    80001910:	00813823          	sd	s0,16(sp)
    80001914:	00913423          	sd	s1,8(sp)
    80001918:	01213023          	sd	s2,0(sp)
    8000191c:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80001920:	00053703          	ld	a4,0(a0)
    80001924:	fff00793          	li	a5,-1
    80001928:	0017d793          	srli	a5,a5,0x1
    8000192c:	00f777b3          	and	a5,a4,a5
    uint64 sip;
    asm volatile("csrr %0, sip" : "=r" (sip));
    80001930:	14402973          	csrr	s2,sip

    if (tf->scause >> 63 == 0) {
    80001934:	0e074e63          	bltz	a4,80001a30 <trap_dispatch+0x128>
    80001938:	00050493          	mv	s1,a0
        sip &= ~(1 << 1);
    8000193c:	ffd97913          	andi	s2,s2,-3
        uint64 sepc;
        asm volatile("ld %0, 256(sp)" : "=r" (sepc));
    80001940:	10013703          	ld	a4,256(sp)
        sepc += 4;
    80001944:	00470713          	addi	a4,a4,4
        asm volatile("sd %0, 256(sp)" : : "r" (sepc));
    80001948:	10e13023          	sd	a4,256(sp)

        switch (cause) {
    8000194c:	00700713          	li	a4,7
    80001950:	00e78c63          	beq	a5,a4,80001968 <trap_dispatch+0x60>
    80001954:	02f76263          	bltu	a4,a5,80001978 <trap_dispatch+0x70>
    80001958:	00200713          	li	a4,2
    8000195c:	0ae78a63          	beq	a5,a4,80001a10 <trap_dispatch+0x108>
    80001960:	00500713          	li	a4,5
    80001964:	0ae79e63          	bne	a5,a4,80001a20 <trap_dispatch+0x118>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80001968:	06e00513          	li	a0,110
    8000196c:	00002097          	auipc	ra,0x2
    80001970:	1d0080e7          	jalr	464(ra) # 80003b3c <__putc>
                break;
    80001974:	0cc0006f          	j	80001a40 <trap_dispatch+0x138>
        switch (cause) {
    80001978:	ff878793          	addi	a5,a5,-8
    8000197c:	00100713          	li	a4,1
    80001980:	0af76063          	bltu	a4,a5,80001a20 <trap_dispatch+0x118>
                switch (tf->a0) {
    80001984:	00853783          	ld	a5,8(a0)
    80001988:	01300713          	li	a4,19
    8000198c:	0af76a63          	bltu	a4,a5,80001a40 <trap_dispatch+0x138>
    80001990:	00279793          	slli	a5,a5,0x2
    80001994:	00002717          	auipc	a4,0x2
    80001998:	68c70713          	addi	a4,a4,1676 # 80004020 <CONSOLE_STATUS+0x10>
    8000199c:	00e787b3          	add	a5,a5,a4
    800019a0:	0007a783          	lw	a5,0(a5)
    800019a4:	00e787b3          	add	a5,a5,a4
    800019a8:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    800019ac:	01053503          	ld	a0,16(a0)
    800019b0:	00000097          	auipc	ra,0x0
    800019b4:	c64080e7          	jalr	-924(ra) # 80001614 <_ZN15MemoryAllocator8memAllocEm>
    800019b8:	00a4b423          	sd	a0,8(s1)
                        break;
    800019bc:	0840006f          	j	80001a40 <trap_dispatch+0x138>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    800019c0:	01053503          	ld	a0,16(a0)
    800019c4:	00000097          	auipc	ra,0x0
    800019c8:	db4080e7          	jalr	-588(ra) # 80001778 <_ZN15MemoryAllocator7memFreeEPv>
    800019cc:	00a4b423          	sd	a0,8(s1)
                        break;
    800019d0:	0700006f          	j	80001a40 <trap_dispatch+0x138>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, (void*)tf->a4);
    800019d4:	02853683          	ld	a3,40(a0)
    800019d8:	02053603          	ld	a2,32(a0)
    800019dc:	01853583          	ld	a1,24(a0)
    800019e0:	01053503          	ld	a0,16(a0)
    800019e4:	00000097          	auipc	ra,0x0
    800019e8:	9cc080e7          	jalr	-1588(ra) # 800013b0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    800019ec:	00a4b423          	sd	a0,8(s1)
                        break;
    800019f0:	0500006f          	j	80001a40 <trap_dispatch+0x138>
                        tf->a0 = KThread::threadExit();
    800019f4:	00000097          	auipc	ra,0x0
    800019f8:	90c080e7          	jalr	-1780(ra) # 80001300 <_ZN7KThread10threadExitEv>
    800019fc:	00a4b423          	sd	a0,8(s1)
                        break;
    80001a00:	0400006f          	j	80001a40 <trap_dispatch+0x138>
                        Scheduler::yield();
    80001a04:	00000097          	auipc	ra,0x0
    80001a08:	b08080e7          	jalr	-1272(ra) # 8000150c <_ZN9Scheduler5yieldEv>
                        break;
    80001a0c:	0340006f          	j	80001a40 <trap_dispatch+0x138>
                __putc('f');
    80001a10:	06600513          	li	a0,102
    80001a14:	00002097          	auipc	ra,0x2
    80001a18:	128080e7          	jalr	296(ra) # 80003b3c <__putc>
                break;
    80001a1c:	0240006f          	j	80001a40 <trap_dispatch+0x138>
            default:
                __putc('d');
    80001a20:	06400513          	li	a0,100
    80001a24:	00002097          	auipc	ra,0x2
    80001a28:	118080e7          	jalr	280(ra) # 80003b3c <__putc>
    80001a2c:	0140006f          	j	80001a40 <trap_dispatch+0x138>
        }
    } else {
        if (cause == 1) {
    80001a30:	00100713          	li	a4,1
    80001a34:	02e78463          	beq	a5,a4,80001a5c <trap_dispatch+0x154>
            sip &= ~(1 << 1);
        }
        if (cause == 9) {
    80001a38:	00900713          	li	a4,9
    80001a3c:	02e78463          	beq	a5,a4,80001a64 <trap_dispatch+0x15c>
            int id = plic_claim();
            plic_complete(id);
        }
    }

    asm volatile("csrw sip, %0" : : "r" (sip));
    80001a40:	14491073          	csrw	sip,s2
    80001a44:	01813083          	ld	ra,24(sp)
    80001a48:	01013403          	ld	s0,16(sp)
    80001a4c:	00813483          	ld	s1,8(sp)
    80001a50:	00013903          	ld	s2,0(sp)
    80001a54:	02010113          	addi	sp,sp,32
    80001a58:	00008067          	ret
            sip &= ~(1 << 1);
    80001a5c:	ffd97913          	andi	s2,s2,-3
    80001a60:	fd9ff06f          	j	80001a38 <trap_dispatch+0x130>
            sip &= ~(1 << 9);
    80001a64:	dff97913          	andi	s2,s2,-513
            int id = plic_claim();
    80001a68:	00001097          	auipc	ra,0x1
    80001a6c:	86c080e7          	jalr	-1940(ra) # 800022d4 <plic_claim>
            plic_complete(id);
    80001a70:	00001097          	auipc	ra,0x1
    80001a74:	89c080e7          	jalr	-1892(ra) # 8000230c <plic_complete>
    80001a78:	fc9ff06f          	j	80001a40 <trap_dispatch+0x138>

0000000080001a7c <start>:
    80001a7c:	ff010113          	addi	sp,sp,-16
    80001a80:	00813423          	sd	s0,8(sp)
    80001a84:	01010413          	addi	s0,sp,16
    80001a88:	300027f3          	csrr	a5,mstatus
    80001a8c:	ffffe737          	lui	a4,0xffffe
    80001a90:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff8eaf>
    80001a94:	00e7f7b3          	and	a5,a5,a4
    80001a98:	00001737          	lui	a4,0x1
    80001a9c:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001aa0:	00e7e7b3          	or	a5,a5,a4
    80001aa4:	30079073          	csrw	mstatus,a5
    80001aa8:	00000797          	auipc	a5,0x0
    80001aac:	16078793          	addi	a5,a5,352 # 80001c08 <system_main>
    80001ab0:	34179073          	csrw	mepc,a5
    80001ab4:	00000793          	li	a5,0
    80001ab8:	18079073          	csrw	satp,a5
    80001abc:	000107b7          	lui	a5,0x10
    80001ac0:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001ac4:	30279073          	csrw	medeleg,a5
    80001ac8:	30379073          	csrw	mideleg,a5
    80001acc:	104027f3          	csrr	a5,sie
    80001ad0:	2227e793          	ori	a5,a5,546
    80001ad4:	10479073          	csrw	sie,a5
    80001ad8:	fff00793          	li	a5,-1
    80001adc:	00a7d793          	srli	a5,a5,0xa
    80001ae0:	3b079073          	csrw	pmpaddr0,a5
    80001ae4:	00f00793          	li	a5,15
    80001ae8:	3a079073          	csrw	pmpcfg0,a5
    80001aec:	f14027f3          	csrr	a5,mhartid
    80001af0:	0200c737          	lui	a4,0x200c
    80001af4:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001af8:	0007869b          	sext.w	a3,a5
    80001afc:	00269713          	slli	a4,a3,0x2
    80001b00:	000f4637          	lui	a2,0xf4
    80001b04:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001b08:	00d70733          	add	a4,a4,a3
    80001b0c:	0037979b          	slliw	a5,a5,0x3
    80001b10:	020046b7          	lui	a3,0x2004
    80001b14:	00d787b3          	add	a5,a5,a3
    80001b18:	00c585b3          	add	a1,a1,a2
    80001b1c:	00371693          	slli	a3,a4,0x3
    80001b20:	00003717          	auipc	a4,0x3
    80001b24:	be070713          	addi	a4,a4,-1056 # 80004700 <timer_scratch>
    80001b28:	00b7b023          	sd	a1,0(a5)
    80001b2c:	00d70733          	add	a4,a4,a3
    80001b30:	00f73c23          	sd	a5,24(a4)
    80001b34:	02c73023          	sd	a2,32(a4)
    80001b38:	34071073          	csrw	mscratch,a4
    80001b3c:	00000797          	auipc	a5,0x0
    80001b40:	6e478793          	addi	a5,a5,1764 # 80002220 <timervec>
    80001b44:	30579073          	csrw	mtvec,a5
    80001b48:	300027f3          	csrr	a5,mstatus
    80001b4c:	0087e793          	ori	a5,a5,8
    80001b50:	30079073          	csrw	mstatus,a5
    80001b54:	304027f3          	csrr	a5,mie
    80001b58:	0807e793          	ori	a5,a5,128
    80001b5c:	30479073          	csrw	mie,a5
    80001b60:	f14027f3          	csrr	a5,mhartid
    80001b64:	0007879b          	sext.w	a5,a5
    80001b68:	00078213          	mv	tp,a5
    80001b6c:	30200073          	mret
    80001b70:	00813403          	ld	s0,8(sp)
    80001b74:	01010113          	addi	sp,sp,16
    80001b78:	00008067          	ret

0000000080001b7c <timerinit>:
    80001b7c:	ff010113          	addi	sp,sp,-16
    80001b80:	00813423          	sd	s0,8(sp)
    80001b84:	01010413          	addi	s0,sp,16
    80001b88:	f14027f3          	csrr	a5,mhartid
    80001b8c:	0200c737          	lui	a4,0x200c
    80001b90:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001b94:	0007869b          	sext.w	a3,a5
    80001b98:	00269713          	slli	a4,a3,0x2
    80001b9c:	000f4637          	lui	a2,0xf4
    80001ba0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001ba4:	00d70733          	add	a4,a4,a3
    80001ba8:	0037979b          	slliw	a5,a5,0x3
    80001bac:	020046b7          	lui	a3,0x2004
    80001bb0:	00d787b3          	add	a5,a5,a3
    80001bb4:	00c585b3          	add	a1,a1,a2
    80001bb8:	00371693          	slli	a3,a4,0x3
    80001bbc:	00003717          	auipc	a4,0x3
    80001bc0:	b4470713          	addi	a4,a4,-1212 # 80004700 <timer_scratch>
    80001bc4:	00b7b023          	sd	a1,0(a5)
    80001bc8:	00d70733          	add	a4,a4,a3
    80001bcc:	00f73c23          	sd	a5,24(a4)
    80001bd0:	02c73023          	sd	a2,32(a4)
    80001bd4:	34071073          	csrw	mscratch,a4
    80001bd8:	00000797          	auipc	a5,0x0
    80001bdc:	64878793          	addi	a5,a5,1608 # 80002220 <timervec>
    80001be0:	30579073          	csrw	mtvec,a5
    80001be4:	300027f3          	csrr	a5,mstatus
    80001be8:	0087e793          	ori	a5,a5,8
    80001bec:	30079073          	csrw	mstatus,a5
    80001bf0:	304027f3          	csrr	a5,mie
    80001bf4:	0807e793          	ori	a5,a5,128
    80001bf8:	30479073          	csrw	mie,a5
    80001bfc:	00813403          	ld	s0,8(sp)
    80001c00:	01010113          	addi	sp,sp,16
    80001c04:	00008067          	ret

0000000080001c08 <system_main>:
    80001c08:	fe010113          	addi	sp,sp,-32
    80001c0c:	00813823          	sd	s0,16(sp)
    80001c10:	00913423          	sd	s1,8(sp)
    80001c14:	00113c23          	sd	ra,24(sp)
    80001c18:	02010413          	addi	s0,sp,32
    80001c1c:	00000097          	auipc	ra,0x0
    80001c20:	0c4080e7          	jalr	196(ra) # 80001ce0 <cpuid>
    80001c24:	00003497          	auipc	s1,0x3
    80001c28:	a7c48493          	addi	s1,s1,-1412 # 800046a0 <started>
    80001c2c:	02050263          	beqz	a0,80001c50 <system_main+0x48>
    80001c30:	0004a783          	lw	a5,0(s1)
    80001c34:	0007879b          	sext.w	a5,a5
    80001c38:	fe078ce3          	beqz	a5,80001c30 <system_main+0x28>
    80001c3c:	0ff0000f          	fence
    80001c40:	00002517          	auipc	a0,0x2
    80001c44:	46050513          	addi	a0,a0,1120 # 800040a0 <CONSOLE_STATUS+0x90>
    80001c48:	00001097          	auipc	ra,0x1
    80001c4c:	a74080e7          	jalr	-1420(ra) # 800026bc <panic>
    80001c50:	00001097          	auipc	ra,0x1
    80001c54:	9c8080e7          	jalr	-1592(ra) # 80002618 <consoleinit>
    80001c58:	00001097          	auipc	ra,0x1
    80001c5c:	154080e7          	jalr	340(ra) # 80002dac <printfinit>
    80001c60:	00002517          	auipc	a0,0x2
    80001c64:	52050513          	addi	a0,a0,1312 # 80004180 <CONSOLE_STATUS+0x170>
    80001c68:	00001097          	auipc	ra,0x1
    80001c6c:	ab0080e7          	jalr	-1360(ra) # 80002718 <__printf>
    80001c70:	00002517          	auipc	a0,0x2
    80001c74:	40050513          	addi	a0,a0,1024 # 80004070 <CONSOLE_STATUS+0x60>
    80001c78:	00001097          	auipc	ra,0x1
    80001c7c:	aa0080e7          	jalr	-1376(ra) # 80002718 <__printf>
    80001c80:	00002517          	auipc	a0,0x2
    80001c84:	50050513          	addi	a0,a0,1280 # 80004180 <CONSOLE_STATUS+0x170>
    80001c88:	00001097          	auipc	ra,0x1
    80001c8c:	a90080e7          	jalr	-1392(ra) # 80002718 <__printf>
    80001c90:	00001097          	auipc	ra,0x1
    80001c94:	4a8080e7          	jalr	1192(ra) # 80003138 <kinit>
    80001c98:	00000097          	auipc	ra,0x0
    80001c9c:	148080e7          	jalr	328(ra) # 80001de0 <trapinit>
    80001ca0:	00000097          	auipc	ra,0x0
    80001ca4:	16c080e7          	jalr	364(ra) # 80001e0c <trapinithart>
    80001ca8:	00000097          	auipc	ra,0x0
    80001cac:	5b8080e7          	jalr	1464(ra) # 80002260 <plicinit>
    80001cb0:	00000097          	auipc	ra,0x0
    80001cb4:	5d8080e7          	jalr	1496(ra) # 80002288 <plicinithart>
    80001cb8:	00000097          	auipc	ra,0x0
    80001cbc:	078080e7          	jalr	120(ra) # 80001d30 <userinit>
    80001cc0:	0ff0000f          	fence
    80001cc4:	00100793          	li	a5,1
    80001cc8:	00002517          	auipc	a0,0x2
    80001ccc:	3c050513          	addi	a0,a0,960 # 80004088 <CONSOLE_STATUS+0x78>
    80001cd0:	00f4a023          	sw	a5,0(s1)
    80001cd4:	00001097          	auipc	ra,0x1
    80001cd8:	a44080e7          	jalr	-1468(ra) # 80002718 <__printf>
    80001cdc:	0000006f          	j	80001cdc <system_main+0xd4>

0000000080001ce0 <cpuid>:
    80001ce0:	ff010113          	addi	sp,sp,-16
    80001ce4:	00813423          	sd	s0,8(sp)
    80001ce8:	01010413          	addi	s0,sp,16
    80001cec:	00020513          	mv	a0,tp
    80001cf0:	00813403          	ld	s0,8(sp)
    80001cf4:	0005051b          	sext.w	a0,a0
    80001cf8:	01010113          	addi	sp,sp,16
    80001cfc:	00008067          	ret

0000000080001d00 <mycpu>:
    80001d00:	ff010113          	addi	sp,sp,-16
    80001d04:	00813423          	sd	s0,8(sp)
    80001d08:	01010413          	addi	s0,sp,16
    80001d0c:	00020793          	mv	a5,tp
    80001d10:	00813403          	ld	s0,8(sp)
    80001d14:	0007879b          	sext.w	a5,a5
    80001d18:	00779793          	slli	a5,a5,0x7
    80001d1c:	00004517          	auipc	a0,0x4
    80001d20:	a1450513          	addi	a0,a0,-1516 # 80005730 <cpus>
    80001d24:	00f50533          	add	a0,a0,a5
    80001d28:	01010113          	addi	sp,sp,16
    80001d2c:	00008067          	ret

0000000080001d30 <userinit>:
    80001d30:	ff010113          	addi	sp,sp,-16
    80001d34:	00813423          	sd	s0,8(sp)
    80001d38:	01010413          	addi	s0,sp,16
    80001d3c:	00813403          	ld	s0,8(sp)
    80001d40:	01010113          	addi	sp,sp,16
    80001d44:	00000317          	auipc	t1,0x0
    80001d48:	b4030067          	jr	-1216(t1) # 80001884 <main>

0000000080001d4c <either_copyout>:
    80001d4c:	ff010113          	addi	sp,sp,-16
    80001d50:	00813023          	sd	s0,0(sp)
    80001d54:	00113423          	sd	ra,8(sp)
    80001d58:	01010413          	addi	s0,sp,16
    80001d5c:	02051663          	bnez	a0,80001d88 <either_copyout+0x3c>
    80001d60:	00058513          	mv	a0,a1
    80001d64:	00060593          	mv	a1,a2
    80001d68:	0006861b          	sext.w	a2,a3
    80001d6c:	00002097          	auipc	ra,0x2
    80001d70:	c58080e7          	jalr	-936(ra) # 800039c4 <__memmove>
    80001d74:	00813083          	ld	ra,8(sp)
    80001d78:	00013403          	ld	s0,0(sp)
    80001d7c:	00000513          	li	a0,0
    80001d80:	01010113          	addi	sp,sp,16
    80001d84:	00008067          	ret
    80001d88:	00002517          	auipc	a0,0x2
    80001d8c:	34050513          	addi	a0,a0,832 # 800040c8 <CONSOLE_STATUS+0xb8>
    80001d90:	00001097          	auipc	ra,0x1
    80001d94:	92c080e7          	jalr	-1748(ra) # 800026bc <panic>

0000000080001d98 <either_copyin>:
    80001d98:	ff010113          	addi	sp,sp,-16
    80001d9c:	00813023          	sd	s0,0(sp)
    80001da0:	00113423          	sd	ra,8(sp)
    80001da4:	01010413          	addi	s0,sp,16
    80001da8:	02059463          	bnez	a1,80001dd0 <either_copyin+0x38>
    80001dac:	00060593          	mv	a1,a2
    80001db0:	0006861b          	sext.w	a2,a3
    80001db4:	00002097          	auipc	ra,0x2
    80001db8:	c10080e7          	jalr	-1008(ra) # 800039c4 <__memmove>
    80001dbc:	00813083          	ld	ra,8(sp)
    80001dc0:	00013403          	ld	s0,0(sp)
    80001dc4:	00000513          	li	a0,0
    80001dc8:	01010113          	addi	sp,sp,16
    80001dcc:	00008067          	ret
    80001dd0:	00002517          	auipc	a0,0x2
    80001dd4:	32050513          	addi	a0,a0,800 # 800040f0 <CONSOLE_STATUS+0xe0>
    80001dd8:	00001097          	auipc	ra,0x1
    80001ddc:	8e4080e7          	jalr	-1820(ra) # 800026bc <panic>

0000000080001de0 <trapinit>:
    80001de0:	ff010113          	addi	sp,sp,-16
    80001de4:	00813423          	sd	s0,8(sp)
    80001de8:	01010413          	addi	s0,sp,16
    80001dec:	00813403          	ld	s0,8(sp)
    80001df0:	00002597          	auipc	a1,0x2
    80001df4:	32858593          	addi	a1,a1,808 # 80004118 <CONSOLE_STATUS+0x108>
    80001df8:	00004517          	auipc	a0,0x4
    80001dfc:	9b850513          	addi	a0,a0,-1608 # 800057b0 <tickslock>
    80001e00:	01010113          	addi	sp,sp,16
    80001e04:	00001317          	auipc	t1,0x1
    80001e08:	5c430067          	jr	1476(t1) # 800033c8 <initlock>

0000000080001e0c <trapinithart>:
    80001e0c:	ff010113          	addi	sp,sp,-16
    80001e10:	00813423          	sd	s0,8(sp)
    80001e14:	01010413          	addi	s0,sp,16
    80001e18:	00000797          	auipc	a5,0x0
    80001e1c:	2f878793          	addi	a5,a5,760 # 80002110 <kernelvec>
    80001e20:	10579073          	csrw	stvec,a5
    80001e24:	00813403          	ld	s0,8(sp)
    80001e28:	01010113          	addi	sp,sp,16
    80001e2c:	00008067          	ret

0000000080001e30 <usertrap>:
    80001e30:	ff010113          	addi	sp,sp,-16
    80001e34:	00813423          	sd	s0,8(sp)
    80001e38:	01010413          	addi	s0,sp,16
    80001e3c:	00813403          	ld	s0,8(sp)
    80001e40:	01010113          	addi	sp,sp,16
    80001e44:	00008067          	ret

0000000080001e48 <usertrapret>:
    80001e48:	ff010113          	addi	sp,sp,-16
    80001e4c:	00813423          	sd	s0,8(sp)
    80001e50:	01010413          	addi	s0,sp,16
    80001e54:	00813403          	ld	s0,8(sp)
    80001e58:	01010113          	addi	sp,sp,16
    80001e5c:	00008067          	ret

0000000080001e60 <kerneltrap>:
    80001e60:	fe010113          	addi	sp,sp,-32
    80001e64:	00813823          	sd	s0,16(sp)
    80001e68:	00113c23          	sd	ra,24(sp)
    80001e6c:	00913423          	sd	s1,8(sp)
    80001e70:	02010413          	addi	s0,sp,32
    80001e74:	142025f3          	csrr	a1,scause
    80001e78:	100027f3          	csrr	a5,sstatus
    80001e7c:	0027f793          	andi	a5,a5,2
    80001e80:	10079c63          	bnez	a5,80001f98 <kerneltrap+0x138>
    80001e84:	142027f3          	csrr	a5,scause
    80001e88:	0207ce63          	bltz	a5,80001ec4 <kerneltrap+0x64>
    80001e8c:	00002517          	auipc	a0,0x2
    80001e90:	2d450513          	addi	a0,a0,724 # 80004160 <CONSOLE_STATUS+0x150>
    80001e94:	00001097          	auipc	ra,0x1
    80001e98:	884080e7          	jalr	-1916(ra) # 80002718 <__printf>
    80001e9c:	141025f3          	csrr	a1,sepc
    80001ea0:	14302673          	csrr	a2,stval
    80001ea4:	00002517          	auipc	a0,0x2
    80001ea8:	2cc50513          	addi	a0,a0,716 # 80004170 <CONSOLE_STATUS+0x160>
    80001eac:	00001097          	auipc	ra,0x1
    80001eb0:	86c080e7          	jalr	-1940(ra) # 80002718 <__printf>
    80001eb4:	00002517          	auipc	a0,0x2
    80001eb8:	2d450513          	addi	a0,a0,724 # 80004188 <CONSOLE_STATUS+0x178>
    80001ebc:	00001097          	auipc	ra,0x1
    80001ec0:	800080e7          	jalr	-2048(ra) # 800026bc <panic>
    80001ec4:	0ff7f713          	andi	a4,a5,255
    80001ec8:	00900693          	li	a3,9
    80001ecc:	04d70063          	beq	a4,a3,80001f0c <kerneltrap+0xac>
    80001ed0:	fff00713          	li	a4,-1
    80001ed4:	03f71713          	slli	a4,a4,0x3f
    80001ed8:	00170713          	addi	a4,a4,1
    80001edc:	fae798e3          	bne	a5,a4,80001e8c <kerneltrap+0x2c>
    80001ee0:	00000097          	auipc	ra,0x0
    80001ee4:	e00080e7          	jalr	-512(ra) # 80001ce0 <cpuid>
    80001ee8:	06050663          	beqz	a0,80001f54 <kerneltrap+0xf4>
    80001eec:	144027f3          	csrr	a5,sip
    80001ef0:	ffd7f793          	andi	a5,a5,-3
    80001ef4:	14479073          	csrw	sip,a5
    80001ef8:	01813083          	ld	ra,24(sp)
    80001efc:	01013403          	ld	s0,16(sp)
    80001f00:	00813483          	ld	s1,8(sp)
    80001f04:	02010113          	addi	sp,sp,32
    80001f08:	00008067          	ret
    80001f0c:	00000097          	auipc	ra,0x0
    80001f10:	3c8080e7          	jalr	968(ra) # 800022d4 <plic_claim>
    80001f14:	00a00793          	li	a5,10
    80001f18:	00050493          	mv	s1,a0
    80001f1c:	06f50863          	beq	a0,a5,80001f8c <kerneltrap+0x12c>
    80001f20:	fc050ce3          	beqz	a0,80001ef8 <kerneltrap+0x98>
    80001f24:	00050593          	mv	a1,a0
    80001f28:	00002517          	auipc	a0,0x2
    80001f2c:	21850513          	addi	a0,a0,536 # 80004140 <CONSOLE_STATUS+0x130>
    80001f30:	00000097          	auipc	ra,0x0
    80001f34:	7e8080e7          	jalr	2024(ra) # 80002718 <__printf>
    80001f38:	01013403          	ld	s0,16(sp)
    80001f3c:	01813083          	ld	ra,24(sp)
    80001f40:	00048513          	mv	a0,s1
    80001f44:	00813483          	ld	s1,8(sp)
    80001f48:	02010113          	addi	sp,sp,32
    80001f4c:	00000317          	auipc	t1,0x0
    80001f50:	3c030067          	jr	960(t1) # 8000230c <plic_complete>
    80001f54:	00004517          	auipc	a0,0x4
    80001f58:	85c50513          	addi	a0,a0,-1956 # 800057b0 <tickslock>
    80001f5c:	00001097          	auipc	ra,0x1
    80001f60:	490080e7          	jalr	1168(ra) # 800033ec <acquire>
    80001f64:	00002717          	auipc	a4,0x2
    80001f68:	74070713          	addi	a4,a4,1856 # 800046a4 <ticks>
    80001f6c:	00072783          	lw	a5,0(a4)
    80001f70:	00004517          	auipc	a0,0x4
    80001f74:	84050513          	addi	a0,a0,-1984 # 800057b0 <tickslock>
    80001f78:	0017879b          	addiw	a5,a5,1
    80001f7c:	00f72023          	sw	a5,0(a4)
    80001f80:	00001097          	auipc	ra,0x1
    80001f84:	538080e7          	jalr	1336(ra) # 800034b8 <release>
    80001f88:	f65ff06f          	j	80001eec <kerneltrap+0x8c>
    80001f8c:	00001097          	auipc	ra,0x1
    80001f90:	094080e7          	jalr	148(ra) # 80003020 <uartintr>
    80001f94:	fa5ff06f          	j	80001f38 <kerneltrap+0xd8>
    80001f98:	00002517          	auipc	a0,0x2
    80001f9c:	18850513          	addi	a0,a0,392 # 80004120 <CONSOLE_STATUS+0x110>
    80001fa0:	00000097          	auipc	ra,0x0
    80001fa4:	71c080e7          	jalr	1820(ra) # 800026bc <panic>

0000000080001fa8 <clockintr>:
    80001fa8:	fe010113          	addi	sp,sp,-32
    80001fac:	00813823          	sd	s0,16(sp)
    80001fb0:	00913423          	sd	s1,8(sp)
    80001fb4:	00113c23          	sd	ra,24(sp)
    80001fb8:	02010413          	addi	s0,sp,32
    80001fbc:	00003497          	auipc	s1,0x3
    80001fc0:	7f448493          	addi	s1,s1,2036 # 800057b0 <tickslock>
    80001fc4:	00048513          	mv	a0,s1
    80001fc8:	00001097          	auipc	ra,0x1
    80001fcc:	424080e7          	jalr	1060(ra) # 800033ec <acquire>
    80001fd0:	00002717          	auipc	a4,0x2
    80001fd4:	6d470713          	addi	a4,a4,1748 # 800046a4 <ticks>
    80001fd8:	00072783          	lw	a5,0(a4)
    80001fdc:	01013403          	ld	s0,16(sp)
    80001fe0:	01813083          	ld	ra,24(sp)
    80001fe4:	00048513          	mv	a0,s1
    80001fe8:	0017879b          	addiw	a5,a5,1
    80001fec:	00813483          	ld	s1,8(sp)
    80001ff0:	00f72023          	sw	a5,0(a4)
    80001ff4:	02010113          	addi	sp,sp,32
    80001ff8:	00001317          	auipc	t1,0x1
    80001ffc:	4c030067          	jr	1216(t1) # 800034b8 <release>

0000000080002000 <devintr>:
    80002000:	142027f3          	csrr	a5,scause
    80002004:	00000513          	li	a0,0
    80002008:	0007c463          	bltz	a5,80002010 <devintr+0x10>
    8000200c:	00008067          	ret
    80002010:	fe010113          	addi	sp,sp,-32
    80002014:	00813823          	sd	s0,16(sp)
    80002018:	00113c23          	sd	ra,24(sp)
    8000201c:	00913423          	sd	s1,8(sp)
    80002020:	02010413          	addi	s0,sp,32
    80002024:	0ff7f713          	andi	a4,a5,255
    80002028:	00900693          	li	a3,9
    8000202c:	04d70c63          	beq	a4,a3,80002084 <devintr+0x84>
    80002030:	fff00713          	li	a4,-1
    80002034:	03f71713          	slli	a4,a4,0x3f
    80002038:	00170713          	addi	a4,a4,1
    8000203c:	00e78c63          	beq	a5,a4,80002054 <devintr+0x54>
    80002040:	01813083          	ld	ra,24(sp)
    80002044:	01013403          	ld	s0,16(sp)
    80002048:	00813483          	ld	s1,8(sp)
    8000204c:	02010113          	addi	sp,sp,32
    80002050:	00008067          	ret
    80002054:	00000097          	auipc	ra,0x0
    80002058:	c8c080e7          	jalr	-884(ra) # 80001ce0 <cpuid>
    8000205c:	06050663          	beqz	a0,800020c8 <devintr+0xc8>
    80002060:	144027f3          	csrr	a5,sip
    80002064:	ffd7f793          	andi	a5,a5,-3
    80002068:	14479073          	csrw	sip,a5
    8000206c:	01813083          	ld	ra,24(sp)
    80002070:	01013403          	ld	s0,16(sp)
    80002074:	00813483          	ld	s1,8(sp)
    80002078:	00200513          	li	a0,2
    8000207c:	02010113          	addi	sp,sp,32
    80002080:	00008067          	ret
    80002084:	00000097          	auipc	ra,0x0
    80002088:	250080e7          	jalr	592(ra) # 800022d4 <plic_claim>
    8000208c:	00a00793          	li	a5,10
    80002090:	00050493          	mv	s1,a0
    80002094:	06f50663          	beq	a0,a5,80002100 <devintr+0x100>
    80002098:	00100513          	li	a0,1
    8000209c:	fa0482e3          	beqz	s1,80002040 <devintr+0x40>
    800020a0:	00048593          	mv	a1,s1
    800020a4:	00002517          	auipc	a0,0x2
    800020a8:	09c50513          	addi	a0,a0,156 # 80004140 <CONSOLE_STATUS+0x130>
    800020ac:	00000097          	auipc	ra,0x0
    800020b0:	66c080e7          	jalr	1644(ra) # 80002718 <__printf>
    800020b4:	00048513          	mv	a0,s1
    800020b8:	00000097          	auipc	ra,0x0
    800020bc:	254080e7          	jalr	596(ra) # 8000230c <plic_complete>
    800020c0:	00100513          	li	a0,1
    800020c4:	f7dff06f          	j	80002040 <devintr+0x40>
    800020c8:	00003517          	auipc	a0,0x3
    800020cc:	6e850513          	addi	a0,a0,1768 # 800057b0 <tickslock>
    800020d0:	00001097          	auipc	ra,0x1
    800020d4:	31c080e7          	jalr	796(ra) # 800033ec <acquire>
    800020d8:	00002717          	auipc	a4,0x2
    800020dc:	5cc70713          	addi	a4,a4,1484 # 800046a4 <ticks>
    800020e0:	00072783          	lw	a5,0(a4)
    800020e4:	00003517          	auipc	a0,0x3
    800020e8:	6cc50513          	addi	a0,a0,1740 # 800057b0 <tickslock>
    800020ec:	0017879b          	addiw	a5,a5,1
    800020f0:	00f72023          	sw	a5,0(a4)
    800020f4:	00001097          	auipc	ra,0x1
    800020f8:	3c4080e7          	jalr	964(ra) # 800034b8 <release>
    800020fc:	f65ff06f          	j	80002060 <devintr+0x60>
    80002100:	00001097          	auipc	ra,0x1
    80002104:	f20080e7          	jalr	-224(ra) # 80003020 <uartintr>
    80002108:	fadff06f          	j	800020b4 <devintr+0xb4>
    8000210c:	0000                	unimp
	...

0000000080002110 <kernelvec>:
    80002110:	f0010113          	addi	sp,sp,-256
    80002114:	00113023          	sd	ra,0(sp)
    80002118:	00213423          	sd	sp,8(sp)
    8000211c:	00313823          	sd	gp,16(sp)
    80002120:	00413c23          	sd	tp,24(sp)
    80002124:	02513023          	sd	t0,32(sp)
    80002128:	02613423          	sd	t1,40(sp)
    8000212c:	02713823          	sd	t2,48(sp)
    80002130:	02813c23          	sd	s0,56(sp)
    80002134:	04913023          	sd	s1,64(sp)
    80002138:	04a13423          	sd	a0,72(sp)
    8000213c:	04b13823          	sd	a1,80(sp)
    80002140:	04c13c23          	sd	a2,88(sp)
    80002144:	06d13023          	sd	a3,96(sp)
    80002148:	06e13423          	sd	a4,104(sp)
    8000214c:	06f13823          	sd	a5,112(sp)
    80002150:	07013c23          	sd	a6,120(sp)
    80002154:	09113023          	sd	a7,128(sp)
    80002158:	09213423          	sd	s2,136(sp)
    8000215c:	09313823          	sd	s3,144(sp)
    80002160:	09413c23          	sd	s4,152(sp)
    80002164:	0b513023          	sd	s5,160(sp)
    80002168:	0b613423          	sd	s6,168(sp)
    8000216c:	0b713823          	sd	s7,176(sp)
    80002170:	0b813c23          	sd	s8,184(sp)
    80002174:	0d913023          	sd	s9,192(sp)
    80002178:	0da13423          	sd	s10,200(sp)
    8000217c:	0db13823          	sd	s11,208(sp)
    80002180:	0dc13c23          	sd	t3,216(sp)
    80002184:	0fd13023          	sd	t4,224(sp)
    80002188:	0fe13423          	sd	t5,232(sp)
    8000218c:	0ff13823          	sd	t6,240(sp)
    80002190:	cd1ff0ef          	jal	ra,80001e60 <kerneltrap>
    80002194:	00013083          	ld	ra,0(sp)
    80002198:	00813103          	ld	sp,8(sp)
    8000219c:	01013183          	ld	gp,16(sp)
    800021a0:	02013283          	ld	t0,32(sp)
    800021a4:	02813303          	ld	t1,40(sp)
    800021a8:	03013383          	ld	t2,48(sp)
    800021ac:	03813403          	ld	s0,56(sp)
    800021b0:	04013483          	ld	s1,64(sp)
    800021b4:	04813503          	ld	a0,72(sp)
    800021b8:	05013583          	ld	a1,80(sp)
    800021bc:	05813603          	ld	a2,88(sp)
    800021c0:	06013683          	ld	a3,96(sp)
    800021c4:	06813703          	ld	a4,104(sp)
    800021c8:	07013783          	ld	a5,112(sp)
    800021cc:	07813803          	ld	a6,120(sp)
    800021d0:	08013883          	ld	a7,128(sp)
    800021d4:	08813903          	ld	s2,136(sp)
    800021d8:	09013983          	ld	s3,144(sp)
    800021dc:	09813a03          	ld	s4,152(sp)
    800021e0:	0a013a83          	ld	s5,160(sp)
    800021e4:	0a813b03          	ld	s6,168(sp)
    800021e8:	0b013b83          	ld	s7,176(sp)
    800021ec:	0b813c03          	ld	s8,184(sp)
    800021f0:	0c013c83          	ld	s9,192(sp)
    800021f4:	0c813d03          	ld	s10,200(sp)
    800021f8:	0d013d83          	ld	s11,208(sp)
    800021fc:	0d813e03          	ld	t3,216(sp)
    80002200:	0e013e83          	ld	t4,224(sp)
    80002204:	0e813f03          	ld	t5,232(sp)
    80002208:	0f013f83          	ld	t6,240(sp)
    8000220c:	10010113          	addi	sp,sp,256
    80002210:	10200073          	sret
    80002214:	00000013          	nop
    80002218:	00000013          	nop
    8000221c:	00000013          	nop

0000000080002220 <timervec>:
    80002220:	34051573          	csrrw	a0,mscratch,a0
    80002224:	00b53023          	sd	a1,0(a0)
    80002228:	00c53423          	sd	a2,8(a0)
    8000222c:	00d53823          	sd	a3,16(a0)
    80002230:	01853583          	ld	a1,24(a0)
    80002234:	02053603          	ld	a2,32(a0)
    80002238:	0005b683          	ld	a3,0(a1)
    8000223c:	00c686b3          	add	a3,a3,a2
    80002240:	00d5b023          	sd	a3,0(a1)
    80002244:	00200593          	li	a1,2
    80002248:	14459073          	csrw	sip,a1
    8000224c:	01053683          	ld	a3,16(a0)
    80002250:	00853603          	ld	a2,8(a0)
    80002254:	00053583          	ld	a1,0(a0)
    80002258:	34051573          	csrrw	a0,mscratch,a0
    8000225c:	30200073          	mret

0000000080002260 <plicinit>:
    80002260:	ff010113          	addi	sp,sp,-16
    80002264:	00813423          	sd	s0,8(sp)
    80002268:	01010413          	addi	s0,sp,16
    8000226c:	00813403          	ld	s0,8(sp)
    80002270:	0c0007b7          	lui	a5,0xc000
    80002274:	00100713          	li	a4,1
    80002278:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000227c:	00e7a223          	sw	a4,4(a5)
    80002280:	01010113          	addi	sp,sp,16
    80002284:	00008067          	ret

0000000080002288 <plicinithart>:
    80002288:	ff010113          	addi	sp,sp,-16
    8000228c:	00813023          	sd	s0,0(sp)
    80002290:	00113423          	sd	ra,8(sp)
    80002294:	01010413          	addi	s0,sp,16
    80002298:	00000097          	auipc	ra,0x0
    8000229c:	a48080e7          	jalr	-1464(ra) # 80001ce0 <cpuid>
    800022a0:	0085171b          	slliw	a4,a0,0x8
    800022a4:	0c0027b7          	lui	a5,0xc002
    800022a8:	00e787b3          	add	a5,a5,a4
    800022ac:	40200713          	li	a4,1026
    800022b0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    800022b4:	00813083          	ld	ra,8(sp)
    800022b8:	00013403          	ld	s0,0(sp)
    800022bc:	00d5151b          	slliw	a0,a0,0xd
    800022c0:	0c2017b7          	lui	a5,0xc201
    800022c4:	00a78533          	add	a0,a5,a0
    800022c8:	00052023          	sw	zero,0(a0)
    800022cc:	01010113          	addi	sp,sp,16
    800022d0:	00008067          	ret

00000000800022d4 <plic_claim>:
    800022d4:	ff010113          	addi	sp,sp,-16
    800022d8:	00813023          	sd	s0,0(sp)
    800022dc:	00113423          	sd	ra,8(sp)
    800022e0:	01010413          	addi	s0,sp,16
    800022e4:	00000097          	auipc	ra,0x0
    800022e8:	9fc080e7          	jalr	-1540(ra) # 80001ce0 <cpuid>
    800022ec:	00813083          	ld	ra,8(sp)
    800022f0:	00013403          	ld	s0,0(sp)
    800022f4:	00d5151b          	slliw	a0,a0,0xd
    800022f8:	0c2017b7          	lui	a5,0xc201
    800022fc:	00a78533          	add	a0,a5,a0
    80002300:	00452503          	lw	a0,4(a0)
    80002304:	01010113          	addi	sp,sp,16
    80002308:	00008067          	ret

000000008000230c <plic_complete>:
    8000230c:	fe010113          	addi	sp,sp,-32
    80002310:	00813823          	sd	s0,16(sp)
    80002314:	00913423          	sd	s1,8(sp)
    80002318:	00113c23          	sd	ra,24(sp)
    8000231c:	02010413          	addi	s0,sp,32
    80002320:	00050493          	mv	s1,a0
    80002324:	00000097          	auipc	ra,0x0
    80002328:	9bc080e7          	jalr	-1604(ra) # 80001ce0 <cpuid>
    8000232c:	01813083          	ld	ra,24(sp)
    80002330:	01013403          	ld	s0,16(sp)
    80002334:	00d5179b          	slliw	a5,a0,0xd
    80002338:	0c201737          	lui	a4,0xc201
    8000233c:	00f707b3          	add	a5,a4,a5
    80002340:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002344:	00813483          	ld	s1,8(sp)
    80002348:	02010113          	addi	sp,sp,32
    8000234c:	00008067          	ret

0000000080002350 <consolewrite>:
    80002350:	fb010113          	addi	sp,sp,-80
    80002354:	04813023          	sd	s0,64(sp)
    80002358:	04113423          	sd	ra,72(sp)
    8000235c:	02913c23          	sd	s1,56(sp)
    80002360:	03213823          	sd	s2,48(sp)
    80002364:	03313423          	sd	s3,40(sp)
    80002368:	03413023          	sd	s4,32(sp)
    8000236c:	01513c23          	sd	s5,24(sp)
    80002370:	05010413          	addi	s0,sp,80
    80002374:	06c05c63          	blez	a2,800023ec <consolewrite+0x9c>
    80002378:	00060993          	mv	s3,a2
    8000237c:	00050a13          	mv	s4,a0
    80002380:	00058493          	mv	s1,a1
    80002384:	00000913          	li	s2,0
    80002388:	fff00a93          	li	s5,-1
    8000238c:	01c0006f          	j	800023a8 <consolewrite+0x58>
    80002390:	fbf44503          	lbu	a0,-65(s0)
    80002394:	0019091b          	addiw	s2,s2,1
    80002398:	00148493          	addi	s1,s1,1
    8000239c:	00001097          	auipc	ra,0x1
    800023a0:	a9c080e7          	jalr	-1380(ra) # 80002e38 <uartputc>
    800023a4:	03298063          	beq	s3,s2,800023c4 <consolewrite+0x74>
    800023a8:	00048613          	mv	a2,s1
    800023ac:	00100693          	li	a3,1
    800023b0:	000a0593          	mv	a1,s4
    800023b4:	fbf40513          	addi	a0,s0,-65
    800023b8:	00000097          	auipc	ra,0x0
    800023bc:	9e0080e7          	jalr	-1568(ra) # 80001d98 <either_copyin>
    800023c0:	fd5518e3          	bne	a0,s5,80002390 <consolewrite+0x40>
    800023c4:	04813083          	ld	ra,72(sp)
    800023c8:	04013403          	ld	s0,64(sp)
    800023cc:	03813483          	ld	s1,56(sp)
    800023d0:	02813983          	ld	s3,40(sp)
    800023d4:	02013a03          	ld	s4,32(sp)
    800023d8:	01813a83          	ld	s5,24(sp)
    800023dc:	00090513          	mv	a0,s2
    800023e0:	03013903          	ld	s2,48(sp)
    800023e4:	05010113          	addi	sp,sp,80
    800023e8:	00008067          	ret
    800023ec:	00000913          	li	s2,0
    800023f0:	fd5ff06f          	j	800023c4 <consolewrite+0x74>

00000000800023f4 <consoleread>:
    800023f4:	f9010113          	addi	sp,sp,-112
    800023f8:	06813023          	sd	s0,96(sp)
    800023fc:	04913c23          	sd	s1,88(sp)
    80002400:	05213823          	sd	s2,80(sp)
    80002404:	05313423          	sd	s3,72(sp)
    80002408:	05413023          	sd	s4,64(sp)
    8000240c:	03513c23          	sd	s5,56(sp)
    80002410:	03613823          	sd	s6,48(sp)
    80002414:	03713423          	sd	s7,40(sp)
    80002418:	03813023          	sd	s8,32(sp)
    8000241c:	06113423          	sd	ra,104(sp)
    80002420:	01913c23          	sd	s9,24(sp)
    80002424:	07010413          	addi	s0,sp,112
    80002428:	00060b93          	mv	s7,a2
    8000242c:	00050913          	mv	s2,a0
    80002430:	00058c13          	mv	s8,a1
    80002434:	00060b1b          	sext.w	s6,a2
    80002438:	00003497          	auipc	s1,0x3
    8000243c:	39048493          	addi	s1,s1,912 # 800057c8 <cons>
    80002440:	00400993          	li	s3,4
    80002444:	fff00a13          	li	s4,-1
    80002448:	00a00a93          	li	s5,10
    8000244c:	05705e63          	blez	s7,800024a8 <consoleread+0xb4>
    80002450:	09c4a703          	lw	a4,156(s1)
    80002454:	0984a783          	lw	a5,152(s1)
    80002458:	0007071b          	sext.w	a4,a4
    8000245c:	08e78463          	beq	a5,a4,800024e4 <consoleread+0xf0>
    80002460:	07f7f713          	andi	a4,a5,127
    80002464:	00e48733          	add	a4,s1,a4
    80002468:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000246c:	0017869b          	addiw	a3,a5,1
    80002470:	08d4ac23          	sw	a3,152(s1)
    80002474:	00070c9b          	sext.w	s9,a4
    80002478:	0b370663          	beq	a4,s3,80002524 <consoleread+0x130>
    8000247c:	00100693          	li	a3,1
    80002480:	f9f40613          	addi	a2,s0,-97
    80002484:	000c0593          	mv	a1,s8
    80002488:	00090513          	mv	a0,s2
    8000248c:	f8e40fa3          	sb	a4,-97(s0)
    80002490:	00000097          	auipc	ra,0x0
    80002494:	8bc080e7          	jalr	-1860(ra) # 80001d4c <either_copyout>
    80002498:	01450863          	beq	a0,s4,800024a8 <consoleread+0xb4>
    8000249c:	001c0c13          	addi	s8,s8,1
    800024a0:	fffb8b9b          	addiw	s7,s7,-1
    800024a4:	fb5c94e3          	bne	s9,s5,8000244c <consoleread+0x58>
    800024a8:	000b851b          	sext.w	a0,s7
    800024ac:	06813083          	ld	ra,104(sp)
    800024b0:	06013403          	ld	s0,96(sp)
    800024b4:	05813483          	ld	s1,88(sp)
    800024b8:	05013903          	ld	s2,80(sp)
    800024bc:	04813983          	ld	s3,72(sp)
    800024c0:	04013a03          	ld	s4,64(sp)
    800024c4:	03813a83          	ld	s5,56(sp)
    800024c8:	02813b83          	ld	s7,40(sp)
    800024cc:	02013c03          	ld	s8,32(sp)
    800024d0:	01813c83          	ld	s9,24(sp)
    800024d4:	40ab053b          	subw	a0,s6,a0
    800024d8:	03013b03          	ld	s6,48(sp)
    800024dc:	07010113          	addi	sp,sp,112
    800024e0:	00008067          	ret
    800024e4:	00001097          	auipc	ra,0x1
    800024e8:	1d8080e7          	jalr	472(ra) # 800036bc <push_on>
    800024ec:	0984a703          	lw	a4,152(s1)
    800024f0:	09c4a783          	lw	a5,156(s1)
    800024f4:	0007879b          	sext.w	a5,a5
    800024f8:	fef70ce3          	beq	a4,a5,800024f0 <consoleread+0xfc>
    800024fc:	00001097          	auipc	ra,0x1
    80002500:	234080e7          	jalr	564(ra) # 80003730 <pop_on>
    80002504:	0984a783          	lw	a5,152(s1)
    80002508:	07f7f713          	andi	a4,a5,127
    8000250c:	00e48733          	add	a4,s1,a4
    80002510:	01874703          	lbu	a4,24(a4)
    80002514:	0017869b          	addiw	a3,a5,1
    80002518:	08d4ac23          	sw	a3,152(s1)
    8000251c:	00070c9b          	sext.w	s9,a4
    80002520:	f5371ee3          	bne	a4,s3,8000247c <consoleread+0x88>
    80002524:	000b851b          	sext.w	a0,s7
    80002528:	f96bf2e3          	bgeu	s7,s6,800024ac <consoleread+0xb8>
    8000252c:	08f4ac23          	sw	a5,152(s1)
    80002530:	f7dff06f          	j	800024ac <consoleread+0xb8>

0000000080002534 <consputc>:
    80002534:	10000793          	li	a5,256
    80002538:	00f50663          	beq	a0,a5,80002544 <consputc+0x10>
    8000253c:	00001317          	auipc	t1,0x1
    80002540:	9f430067          	jr	-1548(t1) # 80002f30 <uartputc_sync>
    80002544:	ff010113          	addi	sp,sp,-16
    80002548:	00113423          	sd	ra,8(sp)
    8000254c:	00813023          	sd	s0,0(sp)
    80002550:	01010413          	addi	s0,sp,16
    80002554:	00800513          	li	a0,8
    80002558:	00001097          	auipc	ra,0x1
    8000255c:	9d8080e7          	jalr	-1576(ra) # 80002f30 <uartputc_sync>
    80002560:	02000513          	li	a0,32
    80002564:	00001097          	auipc	ra,0x1
    80002568:	9cc080e7          	jalr	-1588(ra) # 80002f30 <uartputc_sync>
    8000256c:	00013403          	ld	s0,0(sp)
    80002570:	00813083          	ld	ra,8(sp)
    80002574:	00800513          	li	a0,8
    80002578:	01010113          	addi	sp,sp,16
    8000257c:	00001317          	auipc	t1,0x1
    80002580:	9b430067          	jr	-1612(t1) # 80002f30 <uartputc_sync>

0000000080002584 <consoleintr>:
    80002584:	fe010113          	addi	sp,sp,-32
    80002588:	00813823          	sd	s0,16(sp)
    8000258c:	00913423          	sd	s1,8(sp)
    80002590:	01213023          	sd	s2,0(sp)
    80002594:	00113c23          	sd	ra,24(sp)
    80002598:	02010413          	addi	s0,sp,32
    8000259c:	00003917          	auipc	s2,0x3
    800025a0:	22c90913          	addi	s2,s2,556 # 800057c8 <cons>
    800025a4:	00050493          	mv	s1,a0
    800025a8:	00090513          	mv	a0,s2
    800025ac:	00001097          	auipc	ra,0x1
    800025b0:	e40080e7          	jalr	-448(ra) # 800033ec <acquire>
    800025b4:	02048c63          	beqz	s1,800025ec <consoleintr+0x68>
    800025b8:	0a092783          	lw	a5,160(s2)
    800025bc:	09892703          	lw	a4,152(s2)
    800025c0:	07f00693          	li	a3,127
    800025c4:	40e7873b          	subw	a4,a5,a4
    800025c8:	02e6e263          	bltu	a3,a4,800025ec <consoleintr+0x68>
    800025cc:	00d00713          	li	a4,13
    800025d0:	04e48063          	beq	s1,a4,80002610 <consoleintr+0x8c>
    800025d4:	07f7f713          	andi	a4,a5,127
    800025d8:	00e90733          	add	a4,s2,a4
    800025dc:	0017879b          	addiw	a5,a5,1
    800025e0:	0af92023          	sw	a5,160(s2)
    800025e4:	00970c23          	sb	s1,24(a4)
    800025e8:	08f92e23          	sw	a5,156(s2)
    800025ec:	01013403          	ld	s0,16(sp)
    800025f0:	01813083          	ld	ra,24(sp)
    800025f4:	00813483          	ld	s1,8(sp)
    800025f8:	00013903          	ld	s2,0(sp)
    800025fc:	00003517          	auipc	a0,0x3
    80002600:	1cc50513          	addi	a0,a0,460 # 800057c8 <cons>
    80002604:	02010113          	addi	sp,sp,32
    80002608:	00001317          	auipc	t1,0x1
    8000260c:	eb030067          	jr	-336(t1) # 800034b8 <release>
    80002610:	00a00493          	li	s1,10
    80002614:	fc1ff06f          	j	800025d4 <consoleintr+0x50>

0000000080002618 <consoleinit>:
    80002618:	fe010113          	addi	sp,sp,-32
    8000261c:	00113c23          	sd	ra,24(sp)
    80002620:	00813823          	sd	s0,16(sp)
    80002624:	00913423          	sd	s1,8(sp)
    80002628:	02010413          	addi	s0,sp,32
    8000262c:	00003497          	auipc	s1,0x3
    80002630:	19c48493          	addi	s1,s1,412 # 800057c8 <cons>
    80002634:	00048513          	mv	a0,s1
    80002638:	00002597          	auipc	a1,0x2
    8000263c:	b6058593          	addi	a1,a1,-1184 # 80004198 <CONSOLE_STATUS+0x188>
    80002640:	00001097          	auipc	ra,0x1
    80002644:	d88080e7          	jalr	-632(ra) # 800033c8 <initlock>
    80002648:	00000097          	auipc	ra,0x0
    8000264c:	7ac080e7          	jalr	1964(ra) # 80002df4 <uartinit>
    80002650:	01813083          	ld	ra,24(sp)
    80002654:	01013403          	ld	s0,16(sp)
    80002658:	00000797          	auipc	a5,0x0
    8000265c:	d9c78793          	addi	a5,a5,-612 # 800023f4 <consoleread>
    80002660:	0af4bc23          	sd	a5,184(s1)
    80002664:	00000797          	auipc	a5,0x0
    80002668:	cec78793          	addi	a5,a5,-788 # 80002350 <consolewrite>
    8000266c:	0cf4b023          	sd	a5,192(s1)
    80002670:	00813483          	ld	s1,8(sp)
    80002674:	02010113          	addi	sp,sp,32
    80002678:	00008067          	ret

000000008000267c <console_read>:
    8000267c:	ff010113          	addi	sp,sp,-16
    80002680:	00813423          	sd	s0,8(sp)
    80002684:	01010413          	addi	s0,sp,16
    80002688:	00813403          	ld	s0,8(sp)
    8000268c:	00003317          	auipc	t1,0x3
    80002690:	1f433303          	ld	t1,500(t1) # 80005880 <devsw+0x10>
    80002694:	01010113          	addi	sp,sp,16
    80002698:	00030067          	jr	t1

000000008000269c <console_write>:
    8000269c:	ff010113          	addi	sp,sp,-16
    800026a0:	00813423          	sd	s0,8(sp)
    800026a4:	01010413          	addi	s0,sp,16
    800026a8:	00813403          	ld	s0,8(sp)
    800026ac:	00003317          	auipc	t1,0x3
    800026b0:	1dc33303          	ld	t1,476(t1) # 80005888 <devsw+0x18>
    800026b4:	01010113          	addi	sp,sp,16
    800026b8:	00030067          	jr	t1

00000000800026bc <panic>:
    800026bc:	fe010113          	addi	sp,sp,-32
    800026c0:	00113c23          	sd	ra,24(sp)
    800026c4:	00813823          	sd	s0,16(sp)
    800026c8:	00913423          	sd	s1,8(sp)
    800026cc:	02010413          	addi	s0,sp,32
    800026d0:	00050493          	mv	s1,a0
    800026d4:	00002517          	auipc	a0,0x2
    800026d8:	acc50513          	addi	a0,a0,-1332 # 800041a0 <CONSOLE_STATUS+0x190>
    800026dc:	00003797          	auipc	a5,0x3
    800026e0:	2407a623          	sw	zero,588(a5) # 80005928 <pr+0x18>
    800026e4:	00000097          	auipc	ra,0x0
    800026e8:	034080e7          	jalr	52(ra) # 80002718 <__printf>
    800026ec:	00048513          	mv	a0,s1
    800026f0:	00000097          	auipc	ra,0x0
    800026f4:	028080e7          	jalr	40(ra) # 80002718 <__printf>
    800026f8:	00002517          	auipc	a0,0x2
    800026fc:	a8850513          	addi	a0,a0,-1400 # 80004180 <CONSOLE_STATUS+0x170>
    80002700:	00000097          	auipc	ra,0x0
    80002704:	018080e7          	jalr	24(ra) # 80002718 <__printf>
    80002708:	00100793          	li	a5,1
    8000270c:	00002717          	auipc	a4,0x2
    80002710:	f8f72e23          	sw	a5,-100(a4) # 800046a8 <panicked>
    80002714:	0000006f          	j	80002714 <panic+0x58>

0000000080002718 <__printf>:
    80002718:	f3010113          	addi	sp,sp,-208
    8000271c:	08813023          	sd	s0,128(sp)
    80002720:	07313423          	sd	s3,104(sp)
    80002724:	09010413          	addi	s0,sp,144
    80002728:	05813023          	sd	s8,64(sp)
    8000272c:	08113423          	sd	ra,136(sp)
    80002730:	06913c23          	sd	s1,120(sp)
    80002734:	07213823          	sd	s2,112(sp)
    80002738:	07413023          	sd	s4,96(sp)
    8000273c:	05513c23          	sd	s5,88(sp)
    80002740:	05613823          	sd	s6,80(sp)
    80002744:	05713423          	sd	s7,72(sp)
    80002748:	03913c23          	sd	s9,56(sp)
    8000274c:	03a13823          	sd	s10,48(sp)
    80002750:	03b13423          	sd	s11,40(sp)
    80002754:	00003317          	auipc	t1,0x3
    80002758:	1bc30313          	addi	t1,t1,444 # 80005910 <pr>
    8000275c:	01832c03          	lw	s8,24(t1)
    80002760:	00b43423          	sd	a1,8(s0)
    80002764:	00c43823          	sd	a2,16(s0)
    80002768:	00d43c23          	sd	a3,24(s0)
    8000276c:	02e43023          	sd	a4,32(s0)
    80002770:	02f43423          	sd	a5,40(s0)
    80002774:	03043823          	sd	a6,48(s0)
    80002778:	03143c23          	sd	a7,56(s0)
    8000277c:	00050993          	mv	s3,a0
    80002780:	4a0c1663          	bnez	s8,80002c2c <__printf+0x514>
    80002784:	60098c63          	beqz	s3,80002d9c <__printf+0x684>
    80002788:	0009c503          	lbu	a0,0(s3)
    8000278c:	00840793          	addi	a5,s0,8
    80002790:	f6f43c23          	sd	a5,-136(s0)
    80002794:	00000493          	li	s1,0
    80002798:	22050063          	beqz	a0,800029b8 <__printf+0x2a0>
    8000279c:	00002a37          	lui	s4,0x2
    800027a0:	00018ab7          	lui	s5,0x18
    800027a4:	000f4b37          	lui	s6,0xf4
    800027a8:	00989bb7          	lui	s7,0x989
    800027ac:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800027b0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800027b4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800027b8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800027bc:	00148c9b          	addiw	s9,s1,1
    800027c0:	02500793          	li	a5,37
    800027c4:	01998933          	add	s2,s3,s9
    800027c8:	38f51263          	bne	a0,a5,80002b4c <__printf+0x434>
    800027cc:	00094783          	lbu	a5,0(s2)
    800027d0:	00078c9b          	sext.w	s9,a5
    800027d4:	1e078263          	beqz	a5,800029b8 <__printf+0x2a0>
    800027d8:	0024849b          	addiw	s1,s1,2
    800027dc:	07000713          	li	a4,112
    800027e0:	00998933          	add	s2,s3,s1
    800027e4:	38e78a63          	beq	a5,a4,80002b78 <__printf+0x460>
    800027e8:	20f76863          	bltu	a4,a5,800029f8 <__printf+0x2e0>
    800027ec:	42a78863          	beq	a5,a0,80002c1c <__printf+0x504>
    800027f0:	06400713          	li	a4,100
    800027f4:	40e79663          	bne	a5,a4,80002c00 <__printf+0x4e8>
    800027f8:	f7843783          	ld	a5,-136(s0)
    800027fc:	0007a603          	lw	a2,0(a5)
    80002800:	00878793          	addi	a5,a5,8
    80002804:	f6f43c23          	sd	a5,-136(s0)
    80002808:	42064a63          	bltz	a2,80002c3c <__printf+0x524>
    8000280c:	00a00713          	li	a4,10
    80002810:	02e677bb          	remuw	a5,a2,a4
    80002814:	00002d97          	auipc	s11,0x2
    80002818:	9b4d8d93          	addi	s11,s11,-1612 # 800041c8 <digits>
    8000281c:	00900593          	li	a1,9
    80002820:	0006051b          	sext.w	a0,a2
    80002824:	00000c93          	li	s9,0
    80002828:	02079793          	slli	a5,a5,0x20
    8000282c:	0207d793          	srli	a5,a5,0x20
    80002830:	00fd87b3          	add	a5,s11,a5
    80002834:	0007c783          	lbu	a5,0(a5)
    80002838:	02e656bb          	divuw	a3,a2,a4
    8000283c:	f8f40023          	sb	a5,-128(s0)
    80002840:	14c5d863          	bge	a1,a2,80002990 <__printf+0x278>
    80002844:	06300593          	li	a1,99
    80002848:	00100c93          	li	s9,1
    8000284c:	02e6f7bb          	remuw	a5,a3,a4
    80002850:	02079793          	slli	a5,a5,0x20
    80002854:	0207d793          	srli	a5,a5,0x20
    80002858:	00fd87b3          	add	a5,s11,a5
    8000285c:	0007c783          	lbu	a5,0(a5)
    80002860:	02e6d73b          	divuw	a4,a3,a4
    80002864:	f8f400a3          	sb	a5,-127(s0)
    80002868:	12a5f463          	bgeu	a1,a0,80002990 <__printf+0x278>
    8000286c:	00a00693          	li	a3,10
    80002870:	00900593          	li	a1,9
    80002874:	02d777bb          	remuw	a5,a4,a3
    80002878:	02079793          	slli	a5,a5,0x20
    8000287c:	0207d793          	srli	a5,a5,0x20
    80002880:	00fd87b3          	add	a5,s11,a5
    80002884:	0007c503          	lbu	a0,0(a5)
    80002888:	02d757bb          	divuw	a5,a4,a3
    8000288c:	f8a40123          	sb	a0,-126(s0)
    80002890:	48e5f263          	bgeu	a1,a4,80002d14 <__printf+0x5fc>
    80002894:	06300513          	li	a0,99
    80002898:	02d7f5bb          	remuw	a1,a5,a3
    8000289c:	02059593          	slli	a1,a1,0x20
    800028a0:	0205d593          	srli	a1,a1,0x20
    800028a4:	00bd85b3          	add	a1,s11,a1
    800028a8:	0005c583          	lbu	a1,0(a1)
    800028ac:	02d7d7bb          	divuw	a5,a5,a3
    800028b0:	f8b401a3          	sb	a1,-125(s0)
    800028b4:	48e57263          	bgeu	a0,a4,80002d38 <__printf+0x620>
    800028b8:	3e700513          	li	a0,999
    800028bc:	02d7f5bb          	remuw	a1,a5,a3
    800028c0:	02059593          	slli	a1,a1,0x20
    800028c4:	0205d593          	srli	a1,a1,0x20
    800028c8:	00bd85b3          	add	a1,s11,a1
    800028cc:	0005c583          	lbu	a1,0(a1)
    800028d0:	02d7d7bb          	divuw	a5,a5,a3
    800028d4:	f8b40223          	sb	a1,-124(s0)
    800028d8:	46e57663          	bgeu	a0,a4,80002d44 <__printf+0x62c>
    800028dc:	02d7f5bb          	remuw	a1,a5,a3
    800028e0:	02059593          	slli	a1,a1,0x20
    800028e4:	0205d593          	srli	a1,a1,0x20
    800028e8:	00bd85b3          	add	a1,s11,a1
    800028ec:	0005c583          	lbu	a1,0(a1)
    800028f0:	02d7d7bb          	divuw	a5,a5,a3
    800028f4:	f8b402a3          	sb	a1,-123(s0)
    800028f8:	46ea7863          	bgeu	s4,a4,80002d68 <__printf+0x650>
    800028fc:	02d7f5bb          	remuw	a1,a5,a3
    80002900:	02059593          	slli	a1,a1,0x20
    80002904:	0205d593          	srli	a1,a1,0x20
    80002908:	00bd85b3          	add	a1,s11,a1
    8000290c:	0005c583          	lbu	a1,0(a1)
    80002910:	02d7d7bb          	divuw	a5,a5,a3
    80002914:	f8b40323          	sb	a1,-122(s0)
    80002918:	3eeaf863          	bgeu	s5,a4,80002d08 <__printf+0x5f0>
    8000291c:	02d7f5bb          	remuw	a1,a5,a3
    80002920:	02059593          	slli	a1,a1,0x20
    80002924:	0205d593          	srli	a1,a1,0x20
    80002928:	00bd85b3          	add	a1,s11,a1
    8000292c:	0005c583          	lbu	a1,0(a1)
    80002930:	02d7d7bb          	divuw	a5,a5,a3
    80002934:	f8b403a3          	sb	a1,-121(s0)
    80002938:	42eb7e63          	bgeu	s6,a4,80002d74 <__printf+0x65c>
    8000293c:	02d7f5bb          	remuw	a1,a5,a3
    80002940:	02059593          	slli	a1,a1,0x20
    80002944:	0205d593          	srli	a1,a1,0x20
    80002948:	00bd85b3          	add	a1,s11,a1
    8000294c:	0005c583          	lbu	a1,0(a1)
    80002950:	02d7d7bb          	divuw	a5,a5,a3
    80002954:	f8b40423          	sb	a1,-120(s0)
    80002958:	42ebfc63          	bgeu	s7,a4,80002d90 <__printf+0x678>
    8000295c:	02079793          	slli	a5,a5,0x20
    80002960:	0207d793          	srli	a5,a5,0x20
    80002964:	00fd8db3          	add	s11,s11,a5
    80002968:	000dc703          	lbu	a4,0(s11)
    8000296c:	00a00793          	li	a5,10
    80002970:	00900c93          	li	s9,9
    80002974:	f8e404a3          	sb	a4,-119(s0)
    80002978:	00065c63          	bgez	a2,80002990 <__printf+0x278>
    8000297c:	f9040713          	addi	a4,s0,-112
    80002980:	00f70733          	add	a4,a4,a5
    80002984:	02d00693          	li	a3,45
    80002988:	fed70823          	sb	a3,-16(a4)
    8000298c:	00078c93          	mv	s9,a5
    80002990:	f8040793          	addi	a5,s0,-128
    80002994:	01978cb3          	add	s9,a5,s9
    80002998:	f7f40d13          	addi	s10,s0,-129
    8000299c:	000cc503          	lbu	a0,0(s9)
    800029a0:	fffc8c93          	addi	s9,s9,-1
    800029a4:	00000097          	auipc	ra,0x0
    800029a8:	b90080e7          	jalr	-1136(ra) # 80002534 <consputc>
    800029ac:	ffac98e3          	bne	s9,s10,8000299c <__printf+0x284>
    800029b0:	00094503          	lbu	a0,0(s2)
    800029b4:	e00514e3          	bnez	a0,800027bc <__printf+0xa4>
    800029b8:	1a0c1663          	bnez	s8,80002b64 <__printf+0x44c>
    800029bc:	08813083          	ld	ra,136(sp)
    800029c0:	08013403          	ld	s0,128(sp)
    800029c4:	07813483          	ld	s1,120(sp)
    800029c8:	07013903          	ld	s2,112(sp)
    800029cc:	06813983          	ld	s3,104(sp)
    800029d0:	06013a03          	ld	s4,96(sp)
    800029d4:	05813a83          	ld	s5,88(sp)
    800029d8:	05013b03          	ld	s6,80(sp)
    800029dc:	04813b83          	ld	s7,72(sp)
    800029e0:	04013c03          	ld	s8,64(sp)
    800029e4:	03813c83          	ld	s9,56(sp)
    800029e8:	03013d03          	ld	s10,48(sp)
    800029ec:	02813d83          	ld	s11,40(sp)
    800029f0:	0d010113          	addi	sp,sp,208
    800029f4:	00008067          	ret
    800029f8:	07300713          	li	a4,115
    800029fc:	1ce78a63          	beq	a5,a4,80002bd0 <__printf+0x4b8>
    80002a00:	07800713          	li	a4,120
    80002a04:	1ee79e63          	bne	a5,a4,80002c00 <__printf+0x4e8>
    80002a08:	f7843783          	ld	a5,-136(s0)
    80002a0c:	0007a703          	lw	a4,0(a5)
    80002a10:	00878793          	addi	a5,a5,8
    80002a14:	f6f43c23          	sd	a5,-136(s0)
    80002a18:	28074263          	bltz	a4,80002c9c <__printf+0x584>
    80002a1c:	00001d97          	auipc	s11,0x1
    80002a20:	7acd8d93          	addi	s11,s11,1964 # 800041c8 <digits>
    80002a24:	00f77793          	andi	a5,a4,15
    80002a28:	00fd87b3          	add	a5,s11,a5
    80002a2c:	0007c683          	lbu	a3,0(a5)
    80002a30:	00f00613          	li	a2,15
    80002a34:	0007079b          	sext.w	a5,a4
    80002a38:	f8d40023          	sb	a3,-128(s0)
    80002a3c:	0047559b          	srliw	a1,a4,0x4
    80002a40:	0047569b          	srliw	a3,a4,0x4
    80002a44:	00000c93          	li	s9,0
    80002a48:	0ee65063          	bge	a2,a4,80002b28 <__printf+0x410>
    80002a4c:	00f6f693          	andi	a3,a3,15
    80002a50:	00dd86b3          	add	a3,s11,a3
    80002a54:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80002a58:	0087d79b          	srliw	a5,a5,0x8
    80002a5c:	00100c93          	li	s9,1
    80002a60:	f8d400a3          	sb	a3,-127(s0)
    80002a64:	0cb67263          	bgeu	a2,a1,80002b28 <__printf+0x410>
    80002a68:	00f7f693          	andi	a3,a5,15
    80002a6c:	00dd86b3          	add	a3,s11,a3
    80002a70:	0006c583          	lbu	a1,0(a3)
    80002a74:	00f00613          	li	a2,15
    80002a78:	0047d69b          	srliw	a3,a5,0x4
    80002a7c:	f8b40123          	sb	a1,-126(s0)
    80002a80:	0047d593          	srli	a1,a5,0x4
    80002a84:	28f67e63          	bgeu	a2,a5,80002d20 <__printf+0x608>
    80002a88:	00f6f693          	andi	a3,a3,15
    80002a8c:	00dd86b3          	add	a3,s11,a3
    80002a90:	0006c503          	lbu	a0,0(a3)
    80002a94:	0087d813          	srli	a6,a5,0x8
    80002a98:	0087d69b          	srliw	a3,a5,0x8
    80002a9c:	f8a401a3          	sb	a0,-125(s0)
    80002aa0:	28b67663          	bgeu	a2,a1,80002d2c <__printf+0x614>
    80002aa4:	00f6f693          	andi	a3,a3,15
    80002aa8:	00dd86b3          	add	a3,s11,a3
    80002aac:	0006c583          	lbu	a1,0(a3)
    80002ab0:	00c7d513          	srli	a0,a5,0xc
    80002ab4:	00c7d69b          	srliw	a3,a5,0xc
    80002ab8:	f8b40223          	sb	a1,-124(s0)
    80002abc:	29067a63          	bgeu	a2,a6,80002d50 <__printf+0x638>
    80002ac0:	00f6f693          	andi	a3,a3,15
    80002ac4:	00dd86b3          	add	a3,s11,a3
    80002ac8:	0006c583          	lbu	a1,0(a3)
    80002acc:	0107d813          	srli	a6,a5,0x10
    80002ad0:	0107d69b          	srliw	a3,a5,0x10
    80002ad4:	f8b402a3          	sb	a1,-123(s0)
    80002ad8:	28a67263          	bgeu	a2,a0,80002d5c <__printf+0x644>
    80002adc:	00f6f693          	andi	a3,a3,15
    80002ae0:	00dd86b3          	add	a3,s11,a3
    80002ae4:	0006c683          	lbu	a3,0(a3)
    80002ae8:	0147d79b          	srliw	a5,a5,0x14
    80002aec:	f8d40323          	sb	a3,-122(s0)
    80002af0:	21067663          	bgeu	a2,a6,80002cfc <__printf+0x5e4>
    80002af4:	02079793          	slli	a5,a5,0x20
    80002af8:	0207d793          	srli	a5,a5,0x20
    80002afc:	00fd8db3          	add	s11,s11,a5
    80002b00:	000dc683          	lbu	a3,0(s11)
    80002b04:	00800793          	li	a5,8
    80002b08:	00700c93          	li	s9,7
    80002b0c:	f8d403a3          	sb	a3,-121(s0)
    80002b10:	00075c63          	bgez	a4,80002b28 <__printf+0x410>
    80002b14:	f9040713          	addi	a4,s0,-112
    80002b18:	00f70733          	add	a4,a4,a5
    80002b1c:	02d00693          	li	a3,45
    80002b20:	fed70823          	sb	a3,-16(a4)
    80002b24:	00078c93          	mv	s9,a5
    80002b28:	f8040793          	addi	a5,s0,-128
    80002b2c:	01978cb3          	add	s9,a5,s9
    80002b30:	f7f40d13          	addi	s10,s0,-129
    80002b34:	000cc503          	lbu	a0,0(s9)
    80002b38:	fffc8c93          	addi	s9,s9,-1
    80002b3c:	00000097          	auipc	ra,0x0
    80002b40:	9f8080e7          	jalr	-1544(ra) # 80002534 <consputc>
    80002b44:	ff9d18e3          	bne	s10,s9,80002b34 <__printf+0x41c>
    80002b48:	0100006f          	j	80002b58 <__printf+0x440>
    80002b4c:	00000097          	auipc	ra,0x0
    80002b50:	9e8080e7          	jalr	-1560(ra) # 80002534 <consputc>
    80002b54:	000c8493          	mv	s1,s9
    80002b58:	00094503          	lbu	a0,0(s2)
    80002b5c:	c60510e3          	bnez	a0,800027bc <__printf+0xa4>
    80002b60:	e40c0ee3          	beqz	s8,800029bc <__printf+0x2a4>
    80002b64:	00003517          	auipc	a0,0x3
    80002b68:	dac50513          	addi	a0,a0,-596 # 80005910 <pr>
    80002b6c:	00001097          	auipc	ra,0x1
    80002b70:	94c080e7          	jalr	-1716(ra) # 800034b8 <release>
    80002b74:	e49ff06f          	j	800029bc <__printf+0x2a4>
    80002b78:	f7843783          	ld	a5,-136(s0)
    80002b7c:	03000513          	li	a0,48
    80002b80:	01000d13          	li	s10,16
    80002b84:	00878713          	addi	a4,a5,8
    80002b88:	0007bc83          	ld	s9,0(a5)
    80002b8c:	f6e43c23          	sd	a4,-136(s0)
    80002b90:	00000097          	auipc	ra,0x0
    80002b94:	9a4080e7          	jalr	-1628(ra) # 80002534 <consputc>
    80002b98:	07800513          	li	a0,120
    80002b9c:	00000097          	auipc	ra,0x0
    80002ba0:	998080e7          	jalr	-1640(ra) # 80002534 <consputc>
    80002ba4:	00001d97          	auipc	s11,0x1
    80002ba8:	624d8d93          	addi	s11,s11,1572 # 800041c8 <digits>
    80002bac:	03ccd793          	srli	a5,s9,0x3c
    80002bb0:	00fd87b3          	add	a5,s11,a5
    80002bb4:	0007c503          	lbu	a0,0(a5)
    80002bb8:	fffd0d1b          	addiw	s10,s10,-1
    80002bbc:	004c9c93          	slli	s9,s9,0x4
    80002bc0:	00000097          	auipc	ra,0x0
    80002bc4:	974080e7          	jalr	-1676(ra) # 80002534 <consputc>
    80002bc8:	fe0d12e3          	bnez	s10,80002bac <__printf+0x494>
    80002bcc:	f8dff06f          	j	80002b58 <__printf+0x440>
    80002bd0:	f7843783          	ld	a5,-136(s0)
    80002bd4:	0007bc83          	ld	s9,0(a5)
    80002bd8:	00878793          	addi	a5,a5,8
    80002bdc:	f6f43c23          	sd	a5,-136(s0)
    80002be0:	000c9a63          	bnez	s9,80002bf4 <__printf+0x4dc>
    80002be4:	1080006f          	j	80002cec <__printf+0x5d4>
    80002be8:	001c8c93          	addi	s9,s9,1
    80002bec:	00000097          	auipc	ra,0x0
    80002bf0:	948080e7          	jalr	-1720(ra) # 80002534 <consputc>
    80002bf4:	000cc503          	lbu	a0,0(s9)
    80002bf8:	fe0518e3          	bnez	a0,80002be8 <__printf+0x4d0>
    80002bfc:	f5dff06f          	j	80002b58 <__printf+0x440>
    80002c00:	02500513          	li	a0,37
    80002c04:	00000097          	auipc	ra,0x0
    80002c08:	930080e7          	jalr	-1744(ra) # 80002534 <consputc>
    80002c0c:	000c8513          	mv	a0,s9
    80002c10:	00000097          	auipc	ra,0x0
    80002c14:	924080e7          	jalr	-1756(ra) # 80002534 <consputc>
    80002c18:	f41ff06f          	j	80002b58 <__printf+0x440>
    80002c1c:	02500513          	li	a0,37
    80002c20:	00000097          	auipc	ra,0x0
    80002c24:	914080e7          	jalr	-1772(ra) # 80002534 <consputc>
    80002c28:	f31ff06f          	j	80002b58 <__printf+0x440>
    80002c2c:	00030513          	mv	a0,t1
    80002c30:	00000097          	auipc	ra,0x0
    80002c34:	7bc080e7          	jalr	1980(ra) # 800033ec <acquire>
    80002c38:	b4dff06f          	j	80002784 <__printf+0x6c>
    80002c3c:	40c0053b          	negw	a0,a2
    80002c40:	00a00713          	li	a4,10
    80002c44:	02e576bb          	remuw	a3,a0,a4
    80002c48:	00001d97          	auipc	s11,0x1
    80002c4c:	580d8d93          	addi	s11,s11,1408 # 800041c8 <digits>
    80002c50:	ff700593          	li	a1,-9
    80002c54:	02069693          	slli	a3,a3,0x20
    80002c58:	0206d693          	srli	a3,a3,0x20
    80002c5c:	00dd86b3          	add	a3,s11,a3
    80002c60:	0006c683          	lbu	a3,0(a3)
    80002c64:	02e557bb          	divuw	a5,a0,a4
    80002c68:	f8d40023          	sb	a3,-128(s0)
    80002c6c:	10b65e63          	bge	a2,a1,80002d88 <__printf+0x670>
    80002c70:	06300593          	li	a1,99
    80002c74:	02e7f6bb          	remuw	a3,a5,a4
    80002c78:	02069693          	slli	a3,a3,0x20
    80002c7c:	0206d693          	srli	a3,a3,0x20
    80002c80:	00dd86b3          	add	a3,s11,a3
    80002c84:	0006c683          	lbu	a3,0(a3)
    80002c88:	02e7d73b          	divuw	a4,a5,a4
    80002c8c:	00200793          	li	a5,2
    80002c90:	f8d400a3          	sb	a3,-127(s0)
    80002c94:	bca5ece3          	bltu	a1,a0,8000286c <__printf+0x154>
    80002c98:	ce5ff06f          	j	8000297c <__printf+0x264>
    80002c9c:	40e007bb          	negw	a5,a4
    80002ca0:	00001d97          	auipc	s11,0x1
    80002ca4:	528d8d93          	addi	s11,s11,1320 # 800041c8 <digits>
    80002ca8:	00f7f693          	andi	a3,a5,15
    80002cac:	00dd86b3          	add	a3,s11,a3
    80002cb0:	0006c583          	lbu	a1,0(a3)
    80002cb4:	ff100613          	li	a2,-15
    80002cb8:	0047d69b          	srliw	a3,a5,0x4
    80002cbc:	f8b40023          	sb	a1,-128(s0)
    80002cc0:	0047d59b          	srliw	a1,a5,0x4
    80002cc4:	0ac75e63          	bge	a4,a2,80002d80 <__printf+0x668>
    80002cc8:	00f6f693          	andi	a3,a3,15
    80002ccc:	00dd86b3          	add	a3,s11,a3
    80002cd0:	0006c603          	lbu	a2,0(a3)
    80002cd4:	00f00693          	li	a3,15
    80002cd8:	0087d79b          	srliw	a5,a5,0x8
    80002cdc:	f8c400a3          	sb	a2,-127(s0)
    80002ce0:	d8b6e4e3          	bltu	a3,a1,80002a68 <__printf+0x350>
    80002ce4:	00200793          	li	a5,2
    80002ce8:	e2dff06f          	j	80002b14 <__printf+0x3fc>
    80002cec:	00001c97          	auipc	s9,0x1
    80002cf0:	4bcc8c93          	addi	s9,s9,1212 # 800041a8 <CONSOLE_STATUS+0x198>
    80002cf4:	02800513          	li	a0,40
    80002cf8:	ef1ff06f          	j	80002be8 <__printf+0x4d0>
    80002cfc:	00700793          	li	a5,7
    80002d00:	00600c93          	li	s9,6
    80002d04:	e0dff06f          	j	80002b10 <__printf+0x3f8>
    80002d08:	00700793          	li	a5,7
    80002d0c:	00600c93          	li	s9,6
    80002d10:	c69ff06f          	j	80002978 <__printf+0x260>
    80002d14:	00300793          	li	a5,3
    80002d18:	00200c93          	li	s9,2
    80002d1c:	c5dff06f          	j	80002978 <__printf+0x260>
    80002d20:	00300793          	li	a5,3
    80002d24:	00200c93          	li	s9,2
    80002d28:	de9ff06f          	j	80002b10 <__printf+0x3f8>
    80002d2c:	00400793          	li	a5,4
    80002d30:	00300c93          	li	s9,3
    80002d34:	dddff06f          	j	80002b10 <__printf+0x3f8>
    80002d38:	00400793          	li	a5,4
    80002d3c:	00300c93          	li	s9,3
    80002d40:	c39ff06f          	j	80002978 <__printf+0x260>
    80002d44:	00500793          	li	a5,5
    80002d48:	00400c93          	li	s9,4
    80002d4c:	c2dff06f          	j	80002978 <__printf+0x260>
    80002d50:	00500793          	li	a5,5
    80002d54:	00400c93          	li	s9,4
    80002d58:	db9ff06f          	j	80002b10 <__printf+0x3f8>
    80002d5c:	00600793          	li	a5,6
    80002d60:	00500c93          	li	s9,5
    80002d64:	dadff06f          	j	80002b10 <__printf+0x3f8>
    80002d68:	00600793          	li	a5,6
    80002d6c:	00500c93          	li	s9,5
    80002d70:	c09ff06f          	j	80002978 <__printf+0x260>
    80002d74:	00800793          	li	a5,8
    80002d78:	00700c93          	li	s9,7
    80002d7c:	bfdff06f          	j	80002978 <__printf+0x260>
    80002d80:	00100793          	li	a5,1
    80002d84:	d91ff06f          	j	80002b14 <__printf+0x3fc>
    80002d88:	00100793          	li	a5,1
    80002d8c:	bf1ff06f          	j	8000297c <__printf+0x264>
    80002d90:	00900793          	li	a5,9
    80002d94:	00800c93          	li	s9,8
    80002d98:	be1ff06f          	j	80002978 <__printf+0x260>
    80002d9c:	00001517          	auipc	a0,0x1
    80002da0:	41450513          	addi	a0,a0,1044 # 800041b0 <CONSOLE_STATUS+0x1a0>
    80002da4:	00000097          	auipc	ra,0x0
    80002da8:	918080e7          	jalr	-1768(ra) # 800026bc <panic>

0000000080002dac <printfinit>:
    80002dac:	fe010113          	addi	sp,sp,-32
    80002db0:	00813823          	sd	s0,16(sp)
    80002db4:	00913423          	sd	s1,8(sp)
    80002db8:	00113c23          	sd	ra,24(sp)
    80002dbc:	02010413          	addi	s0,sp,32
    80002dc0:	00003497          	auipc	s1,0x3
    80002dc4:	b5048493          	addi	s1,s1,-1200 # 80005910 <pr>
    80002dc8:	00048513          	mv	a0,s1
    80002dcc:	00001597          	auipc	a1,0x1
    80002dd0:	3f458593          	addi	a1,a1,1012 # 800041c0 <CONSOLE_STATUS+0x1b0>
    80002dd4:	00000097          	auipc	ra,0x0
    80002dd8:	5f4080e7          	jalr	1524(ra) # 800033c8 <initlock>
    80002ddc:	01813083          	ld	ra,24(sp)
    80002de0:	01013403          	ld	s0,16(sp)
    80002de4:	0004ac23          	sw	zero,24(s1)
    80002de8:	00813483          	ld	s1,8(sp)
    80002dec:	02010113          	addi	sp,sp,32
    80002df0:	00008067          	ret

0000000080002df4 <uartinit>:
    80002df4:	ff010113          	addi	sp,sp,-16
    80002df8:	00813423          	sd	s0,8(sp)
    80002dfc:	01010413          	addi	s0,sp,16
    80002e00:	100007b7          	lui	a5,0x10000
    80002e04:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80002e08:	f8000713          	li	a4,-128
    80002e0c:	00e781a3          	sb	a4,3(a5)
    80002e10:	00300713          	li	a4,3
    80002e14:	00e78023          	sb	a4,0(a5)
    80002e18:	000780a3          	sb	zero,1(a5)
    80002e1c:	00e781a3          	sb	a4,3(a5)
    80002e20:	00700693          	li	a3,7
    80002e24:	00d78123          	sb	a3,2(a5)
    80002e28:	00e780a3          	sb	a4,1(a5)
    80002e2c:	00813403          	ld	s0,8(sp)
    80002e30:	01010113          	addi	sp,sp,16
    80002e34:	00008067          	ret

0000000080002e38 <uartputc>:
    80002e38:	00002797          	auipc	a5,0x2
    80002e3c:	8707a783          	lw	a5,-1936(a5) # 800046a8 <panicked>
    80002e40:	00078463          	beqz	a5,80002e48 <uartputc+0x10>
    80002e44:	0000006f          	j	80002e44 <uartputc+0xc>
    80002e48:	fd010113          	addi	sp,sp,-48
    80002e4c:	02813023          	sd	s0,32(sp)
    80002e50:	00913c23          	sd	s1,24(sp)
    80002e54:	01213823          	sd	s2,16(sp)
    80002e58:	01313423          	sd	s3,8(sp)
    80002e5c:	02113423          	sd	ra,40(sp)
    80002e60:	03010413          	addi	s0,sp,48
    80002e64:	00002917          	auipc	s2,0x2
    80002e68:	84c90913          	addi	s2,s2,-1972 # 800046b0 <uart_tx_r>
    80002e6c:	00093783          	ld	a5,0(s2)
    80002e70:	00002497          	auipc	s1,0x2
    80002e74:	84848493          	addi	s1,s1,-1976 # 800046b8 <uart_tx_w>
    80002e78:	0004b703          	ld	a4,0(s1)
    80002e7c:	02078693          	addi	a3,a5,32
    80002e80:	00050993          	mv	s3,a0
    80002e84:	02e69c63          	bne	a3,a4,80002ebc <uartputc+0x84>
    80002e88:	00001097          	auipc	ra,0x1
    80002e8c:	834080e7          	jalr	-1996(ra) # 800036bc <push_on>
    80002e90:	00093783          	ld	a5,0(s2)
    80002e94:	0004b703          	ld	a4,0(s1)
    80002e98:	02078793          	addi	a5,a5,32
    80002e9c:	00e79463          	bne	a5,a4,80002ea4 <uartputc+0x6c>
    80002ea0:	0000006f          	j	80002ea0 <uartputc+0x68>
    80002ea4:	00001097          	auipc	ra,0x1
    80002ea8:	88c080e7          	jalr	-1908(ra) # 80003730 <pop_on>
    80002eac:	00093783          	ld	a5,0(s2)
    80002eb0:	0004b703          	ld	a4,0(s1)
    80002eb4:	02078693          	addi	a3,a5,32
    80002eb8:	fce688e3          	beq	a3,a4,80002e88 <uartputc+0x50>
    80002ebc:	01f77693          	andi	a3,a4,31
    80002ec0:	00003597          	auipc	a1,0x3
    80002ec4:	a7058593          	addi	a1,a1,-1424 # 80005930 <uart_tx_buf>
    80002ec8:	00d586b3          	add	a3,a1,a3
    80002ecc:	00170713          	addi	a4,a4,1
    80002ed0:	01368023          	sb	s3,0(a3)
    80002ed4:	00e4b023          	sd	a4,0(s1)
    80002ed8:	10000637          	lui	a2,0x10000
    80002edc:	02f71063          	bne	a4,a5,80002efc <uartputc+0xc4>
    80002ee0:	0340006f          	j	80002f14 <uartputc+0xdc>
    80002ee4:	00074703          	lbu	a4,0(a4)
    80002ee8:	00f93023          	sd	a5,0(s2)
    80002eec:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80002ef0:	00093783          	ld	a5,0(s2)
    80002ef4:	0004b703          	ld	a4,0(s1)
    80002ef8:	00f70e63          	beq	a4,a5,80002f14 <uartputc+0xdc>
    80002efc:	00564683          	lbu	a3,5(a2)
    80002f00:	01f7f713          	andi	a4,a5,31
    80002f04:	00e58733          	add	a4,a1,a4
    80002f08:	0206f693          	andi	a3,a3,32
    80002f0c:	00178793          	addi	a5,a5,1
    80002f10:	fc069ae3          	bnez	a3,80002ee4 <uartputc+0xac>
    80002f14:	02813083          	ld	ra,40(sp)
    80002f18:	02013403          	ld	s0,32(sp)
    80002f1c:	01813483          	ld	s1,24(sp)
    80002f20:	01013903          	ld	s2,16(sp)
    80002f24:	00813983          	ld	s3,8(sp)
    80002f28:	03010113          	addi	sp,sp,48
    80002f2c:	00008067          	ret

0000000080002f30 <uartputc_sync>:
    80002f30:	ff010113          	addi	sp,sp,-16
    80002f34:	00813423          	sd	s0,8(sp)
    80002f38:	01010413          	addi	s0,sp,16
    80002f3c:	00001717          	auipc	a4,0x1
    80002f40:	76c72703          	lw	a4,1900(a4) # 800046a8 <panicked>
    80002f44:	02071663          	bnez	a4,80002f70 <uartputc_sync+0x40>
    80002f48:	00050793          	mv	a5,a0
    80002f4c:	100006b7          	lui	a3,0x10000
    80002f50:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80002f54:	02077713          	andi	a4,a4,32
    80002f58:	fe070ce3          	beqz	a4,80002f50 <uartputc_sync+0x20>
    80002f5c:	0ff7f793          	andi	a5,a5,255
    80002f60:	00f68023          	sb	a5,0(a3)
    80002f64:	00813403          	ld	s0,8(sp)
    80002f68:	01010113          	addi	sp,sp,16
    80002f6c:	00008067          	ret
    80002f70:	0000006f          	j	80002f70 <uartputc_sync+0x40>

0000000080002f74 <uartstart>:
    80002f74:	ff010113          	addi	sp,sp,-16
    80002f78:	00813423          	sd	s0,8(sp)
    80002f7c:	01010413          	addi	s0,sp,16
    80002f80:	00001617          	auipc	a2,0x1
    80002f84:	73060613          	addi	a2,a2,1840 # 800046b0 <uart_tx_r>
    80002f88:	00001517          	auipc	a0,0x1
    80002f8c:	73050513          	addi	a0,a0,1840 # 800046b8 <uart_tx_w>
    80002f90:	00063783          	ld	a5,0(a2)
    80002f94:	00053703          	ld	a4,0(a0)
    80002f98:	04f70263          	beq	a4,a5,80002fdc <uartstart+0x68>
    80002f9c:	100005b7          	lui	a1,0x10000
    80002fa0:	00003817          	auipc	a6,0x3
    80002fa4:	99080813          	addi	a6,a6,-1648 # 80005930 <uart_tx_buf>
    80002fa8:	01c0006f          	j	80002fc4 <uartstart+0x50>
    80002fac:	0006c703          	lbu	a4,0(a3)
    80002fb0:	00f63023          	sd	a5,0(a2)
    80002fb4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002fb8:	00063783          	ld	a5,0(a2)
    80002fbc:	00053703          	ld	a4,0(a0)
    80002fc0:	00f70e63          	beq	a4,a5,80002fdc <uartstart+0x68>
    80002fc4:	01f7f713          	andi	a4,a5,31
    80002fc8:	00e806b3          	add	a3,a6,a4
    80002fcc:	0055c703          	lbu	a4,5(a1)
    80002fd0:	00178793          	addi	a5,a5,1
    80002fd4:	02077713          	andi	a4,a4,32
    80002fd8:	fc071ae3          	bnez	a4,80002fac <uartstart+0x38>
    80002fdc:	00813403          	ld	s0,8(sp)
    80002fe0:	01010113          	addi	sp,sp,16
    80002fe4:	00008067          	ret

0000000080002fe8 <uartgetc>:
    80002fe8:	ff010113          	addi	sp,sp,-16
    80002fec:	00813423          	sd	s0,8(sp)
    80002ff0:	01010413          	addi	s0,sp,16
    80002ff4:	10000737          	lui	a4,0x10000
    80002ff8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80002ffc:	0017f793          	andi	a5,a5,1
    80003000:	00078c63          	beqz	a5,80003018 <uartgetc+0x30>
    80003004:	00074503          	lbu	a0,0(a4)
    80003008:	0ff57513          	andi	a0,a0,255
    8000300c:	00813403          	ld	s0,8(sp)
    80003010:	01010113          	addi	sp,sp,16
    80003014:	00008067          	ret
    80003018:	fff00513          	li	a0,-1
    8000301c:	ff1ff06f          	j	8000300c <uartgetc+0x24>

0000000080003020 <uartintr>:
    80003020:	100007b7          	lui	a5,0x10000
    80003024:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003028:	0017f793          	andi	a5,a5,1
    8000302c:	0a078463          	beqz	a5,800030d4 <uartintr+0xb4>
    80003030:	fe010113          	addi	sp,sp,-32
    80003034:	00813823          	sd	s0,16(sp)
    80003038:	00913423          	sd	s1,8(sp)
    8000303c:	00113c23          	sd	ra,24(sp)
    80003040:	02010413          	addi	s0,sp,32
    80003044:	100004b7          	lui	s1,0x10000
    80003048:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000304c:	0ff57513          	andi	a0,a0,255
    80003050:	fffff097          	auipc	ra,0xfffff
    80003054:	534080e7          	jalr	1332(ra) # 80002584 <consoleintr>
    80003058:	0054c783          	lbu	a5,5(s1)
    8000305c:	0017f793          	andi	a5,a5,1
    80003060:	fe0794e3          	bnez	a5,80003048 <uartintr+0x28>
    80003064:	00001617          	auipc	a2,0x1
    80003068:	64c60613          	addi	a2,a2,1612 # 800046b0 <uart_tx_r>
    8000306c:	00001517          	auipc	a0,0x1
    80003070:	64c50513          	addi	a0,a0,1612 # 800046b8 <uart_tx_w>
    80003074:	00063783          	ld	a5,0(a2)
    80003078:	00053703          	ld	a4,0(a0)
    8000307c:	04f70263          	beq	a4,a5,800030c0 <uartintr+0xa0>
    80003080:	100005b7          	lui	a1,0x10000
    80003084:	00003817          	auipc	a6,0x3
    80003088:	8ac80813          	addi	a6,a6,-1876 # 80005930 <uart_tx_buf>
    8000308c:	01c0006f          	j	800030a8 <uartintr+0x88>
    80003090:	0006c703          	lbu	a4,0(a3)
    80003094:	00f63023          	sd	a5,0(a2)
    80003098:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000309c:	00063783          	ld	a5,0(a2)
    800030a0:	00053703          	ld	a4,0(a0)
    800030a4:	00f70e63          	beq	a4,a5,800030c0 <uartintr+0xa0>
    800030a8:	01f7f713          	andi	a4,a5,31
    800030ac:	00e806b3          	add	a3,a6,a4
    800030b0:	0055c703          	lbu	a4,5(a1)
    800030b4:	00178793          	addi	a5,a5,1
    800030b8:	02077713          	andi	a4,a4,32
    800030bc:	fc071ae3          	bnez	a4,80003090 <uartintr+0x70>
    800030c0:	01813083          	ld	ra,24(sp)
    800030c4:	01013403          	ld	s0,16(sp)
    800030c8:	00813483          	ld	s1,8(sp)
    800030cc:	02010113          	addi	sp,sp,32
    800030d0:	00008067          	ret
    800030d4:	00001617          	auipc	a2,0x1
    800030d8:	5dc60613          	addi	a2,a2,1500 # 800046b0 <uart_tx_r>
    800030dc:	00001517          	auipc	a0,0x1
    800030e0:	5dc50513          	addi	a0,a0,1500 # 800046b8 <uart_tx_w>
    800030e4:	00063783          	ld	a5,0(a2)
    800030e8:	00053703          	ld	a4,0(a0)
    800030ec:	04f70263          	beq	a4,a5,80003130 <uartintr+0x110>
    800030f0:	100005b7          	lui	a1,0x10000
    800030f4:	00003817          	auipc	a6,0x3
    800030f8:	83c80813          	addi	a6,a6,-1988 # 80005930 <uart_tx_buf>
    800030fc:	01c0006f          	j	80003118 <uartintr+0xf8>
    80003100:	0006c703          	lbu	a4,0(a3)
    80003104:	00f63023          	sd	a5,0(a2)
    80003108:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000310c:	00063783          	ld	a5,0(a2)
    80003110:	00053703          	ld	a4,0(a0)
    80003114:	02f70063          	beq	a4,a5,80003134 <uartintr+0x114>
    80003118:	01f7f713          	andi	a4,a5,31
    8000311c:	00e806b3          	add	a3,a6,a4
    80003120:	0055c703          	lbu	a4,5(a1)
    80003124:	00178793          	addi	a5,a5,1
    80003128:	02077713          	andi	a4,a4,32
    8000312c:	fc071ae3          	bnez	a4,80003100 <uartintr+0xe0>
    80003130:	00008067          	ret
    80003134:	00008067          	ret

0000000080003138 <kinit>:
    80003138:	fc010113          	addi	sp,sp,-64
    8000313c:	02913423          	sd	s1,40(sp)
    80003140:	fffff7b7          	lui	a5,0xfffff
    80003144:	00004497          	auipc	s1,0x4
    80003148:	80b48493          	addi	s1,s1,-2037 # 8000694f <end+0xfff>
    8000314c:	02813823          	sd	s0,48(sp)
    80003150:	01313c23          	sd	s3,24(sp)
    80003154:	00f4f4b3          	and	s1,s1,a5
    80003158:	02113c23          	sd	ra,56(sp)
    8000315c:	03213023          	sd	s2,32(sp)
    80003160:	01413823          	sd	s4,16(sp)
    80003164:	01513423          	sd	s5,8(sp)
    80003168:	04010413          	addi	s0,sp,64
    8000316c:	000017b7          	lui	a5,0x1
    80003170:	01100993          	li	s3,17
    80003174:	00f487b3          	add	a5,s1,a5
    80003178:	01b99993          	slli	s3,s3,0x1b
    8000317c:	06f9e063          	bltu	s3,a5,800031dc <kinit+0xa4>
    80003180:	00002a97          	auipc	s5,0x2
    80003184:	7d0a8a93          	addi	s5,s5,2000 # 80005950 <end>
    80003188:	0754ec63          	bltu	s1,s5,80003200 <kinit+0xc8>
    8000318c:	0734fa63          	bgeu	s1,s3,80003200 <kinit+0xc8>
    80003190:	00088a37          	lui	s4,0x88
    80003194:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80003198:	00001917          	auipc	s2,0x1
    8000319c:	52890913          	addi	s2,s2,1320 # 800046c0 <kmem>
    800031a0:	00ca1a13          	slli	s4,s4,0xc
    800031a4:	0140006f          	j	800031b8 <kinit+0x80>
    800031a8:	000017b7          	lui	a5,0x1
    800031ac:	00f484b3          	add	s1,s1,a5
    800031b0:	0554e863          	bltu	s1,s5,80003200 <kinit+0xc8>
    800031b4:	0534f663          	bgeu	s1,s3,80003200 <kinit+0xc8>
    800031b8:	00001637          	lui	a2,0x1
    800031bc:	00100593          	li	a1,1
    800031c0:	00048513          	mv	a0,s1
    800031c4:	00000097          	auipc	ra,0x0
    800031c8:	5e4080e7          	jalr	1508(ra) # 800037a8 <__memset>
    800031cc:	00093783          	ld	a5,0(s2)
    800031d0:	00f4b023          	sd	a5,0(s1)
    800031d4:	00993023          	sd	s1,0(s2)
    800031d8:	fd4498e3          	bne	s1,s4,800031a8 <kinit+0x70>
    800031dc:	03813083          	ld	ra,56(sp)
    800031e0:	03013403          	ld	s0,48(sp)
    800031e4:	02813483          	ld	s1,40(sp)
    800031e8:	02013903          	ld	s2,32(sp)
    800031ec:	01813983          	ld	s3,24(sp)
    800031f0:	01013a03          	ld	s4,16(sp)
    800031f4:	00813a83          	ld	s5,8(sp)
    800031f8:	04010113          	addi	sp,sp,64
    800031fc:	00008067          	ret
    80003200:	00001517          	auipc	a0,0x1
    80003204:	fe050513          	addi	a0,a0,-32 # 800041e0 <digits+0x18>
    80003208:	fffff097          	auipc	ra,0xfffff
    8000320c:	4b4080e7          	jalr	1204(ra) # 800026bc <panic>

0000000080003210 <freerange>:
    80003210:	fc010113          	addi	sp,sp,-64
    80003214:	000017b7          	lui	a5,0x1
    80003218:	02913423          	sd	s1,40(sp)
    8000321c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003220:	009504b3          	add	s1,a0,s1
    80003224:	fffff537          	lui	a0,0xfffff
    80003228:	02813823          	sd	s0,48(sp)
    8000322c:	02113c23          	sd	ra,56(sp)
    80003230:	03213023          	sd	s2,32(sp)
    80003234:	01313c23          	sd	s3,24(sp)
    80003238:	01413823          	sd	s4,16(sp)
    8000323c:	01513423          	sd	s5,8(sp)
    80003240:	01613023          	sd	s6,0(sp)
    80003244:	04010413          	addi	s0,sp,64
    80003248:	00a4f4b3          	and	s1,s1,a0
    8000324c:	00f487b3          	add	a5,s1,a5
    80003250:	06f5e463          	bltu	a1,a5,800032b8 <freerange+0xa8>
    80003254:	00002a97          	auipc	s5,0x2
    80003258:	6fca8a93          	addi	s5,s5,1788 # 80005950 <end>
    8000325c:	0954e263          	bltu	s1,s5,800032e0 <freerange+0xd0>
    80003260:	01100993          	li	s3,17
    80003264:	01b99993          	slli	s3,s3,0x1b
    80003268:	0734fc63          	bgeu	s1,s3,800032e0 <freerange+0xd0>
    8000326c:	00058a13          	mv	s4,a1
    80003270:	00001917          	auipc	s2,0x1
    80003274:	45090913          	addi	s2,s2,1104 # 800046c0 <kmem>
    80003278:	00002b37          	lui	s6,0x2
    8000327c:	0140006f          	j	80003290 <freerange+0x80>
    80003280:	000017b7          	lui	a5,0x1
    80003284:	00f484b3          	add	s1,s1,a5
    80003288:	0554ec63          	bltu	s1,s5,800032e0 <freerange+0xd0>
    8000328c:	0534fa63          	bgeu	s1,s3,800032e0 <freerange+0xd0>
    80003290:	00001637          	lui	a2,0x1
    80003294:	00100593          	li	a1,1
    80003298:	00048513          	mv	a0,s1
    8000329c:	00000097          	auipc	ra,0x0
    800032a0:	50c080e7          	jalr	1292(ra) # 800037a8 <__memset>
    800032a4:	00093703          	ld	a4,0(s2)
    800032a8:	016487b3          	add	a5,s1,s6
    800032ac:	00e4b023          	sd	a4,0(s1)
    800032b0:	00993023          	sd	s1,0(s2)
    800032b4:	fcfa76e3          	bgeu	s4,a5,80003280 <freerange+0x70>
    800032b8:	03813083          	ld	ra,56(sp)
    800032bc:	03013403          	ld	s0,48(sp)
    800032c0:	02813483          	ld	s1,40(sp)
    800032c4:	02013903          	ld	s2,32(sp)
    800032c8:	01813983          	ld	s3,24(sp)
    800032cc:	01013a03          	ld	s4,16(sp)
    800032d0:	00813a83          	ld	s5,8(sp)
    800032d4:	00013b03          	ld	s6,0(sp)
    800032d8:	04010113          	addi	sp,sp,64
    800032dc:	00008067          	ret
    800032e0:	00001517          	auipc	a0,0x1
    800032e4:	f0050513          	addi	a0,a0,-256 # 800041e0 <digits+0x18>
    800032e8:	fffff097          	auipc	ra,0xfffff
    800032ec:	3d4080e7          	jalr	980(ra) # 800026bc <panic>

00000000800032f0 <kfree>:
    800032f0:	fe010113          	addi	sp,sp,-32
    800032f4:	00813823          	sd	s0,16(sp)
    800032f8:	00113c23          	sd	ra,24(sp)
    800032fc:	00913423          	sd	s1,8(sp)
    80003300:	02010413          	addi	s0,sp,32
    80003304:	03451793          	slli	a5,a0,0x34
    80003308:	04079c63          	bnez	a5,80003360 <kfree+0x70>
    8000330c:	00002797          	auipc	a5,0x2
    80003310:	64478793          	addi	a5,a5,1604 # 80005950 <end>
    80003314:	00050493          	mv	s1,a0
    80003318:	04f56463          	bltu	a0,a5,80003360 <kfree+0x70>
    8000331c:	01100793          	li	a5,17
    80003320:	01b79793          	slli	a5,a5,0x1b
    80003324:	02f57e63          	bgeu	a0,a5,80003360 <kfree+0x70>
    80003328:	00001637          	lui	a2,0x1
    8000332c:	00100593          	li	a1,1
    80003330:	00000097          	auipc	ra,0x0
    80003334:	478080e7          	jalr	1144(ra) # 800037a8 <__memset>
    80003338:	00001797          	auipc	a5,0x1
    8000333c:	38878793          	addi	a5,a5,904 # 800046c0 <kmem>
    80003340:	0007b703          	ld	a4,0(a5)
    80003344:	01813083          	ld	ra,24(sp)
    80003348:	01013403          	ld	s0,16(sp)
    8000334c:	00e4b023          	sd	a4,0(s1)
    80003350:	0097b023          	sd	s1,0(a5)
    80003354:	00813483          	ld	s1,8(sp)
    80003358:	02010113          	addi	sp,sp,32
    8000335c:	00008067          	ret
    80003360:	00001517          	auipc	a0,0x1
    80003364:	e8050513          	addi	a0,a0,-384 # 800041e0 <digits+0x18>
    80003368:	fffff097          	auipc	ra,0xfffff
    8000336c:	354080e7          	jalr	852(ra) # 800026bc <panic>

0000000080003370 <kalloc>:
    80003370:	fe010113          	addi	sp,sp,-32
    80003374:	00813823          	sd	s0,16(sp)
    80003378:	00913423          	sd	s1,8(sp)
    8000337c:	00113c23          	sd	ra,24(sp)
    80003380:	02010413          	addi	s0,sp,32
    80003384:	00001797          	auipc	a5,0x1
    80003388:	33c78793          	addi	a5,a5,828 # 800046c0 <kmem>
    8000338c:	0007b483          	ld	s1,0(a5)
    80003390:	02048063          	beqz	s1,800033b0 <kalloc+0x40>
    80003394:	0004b703          	ld	a4,0(s1)
    80003398:	00001637          	lui	a2,0x1
    8000339c:	00500593          	li	a1,5
    800033a0:	00048513          	mv	a0,s1
    800033a4:	00e7b023          	sd	a4,0(a5)
    800033a8:	00000097          	auipc	ra,0x0
    800033ac:	400080e7          	jalr	1024(ra) # 800037a8 <__memset>
    800033b0:	01813083          	ld	ra,24(sp)
    800033b4:	01013403          	ld	s0,16(sp)
    800033b8:	00048513          	mv	a0,s1
    800033bc:	00813483          	ld	s1,8(sp)
    800033c0:	02010113          	addi	sp,sp,32
    800033c4:	00008067          	ret

00000000800033c8 <initlock>:
    800033c8:	ff010113          	addi	sp,sp,-16
    800033cc:	00813423          	sd	s0,8(sp)
    800033d0:	01010413          	addi	s0,sp,16
    800033d4:	00813403          	ld	s0,8(sp)
    800033d8:	00b53423          	sd	a1,8(a0)
    800033dc:	00052023          	sw	zero,0(a0)
    800033e0:	00053823          	sd	zero,16(a0)
    800033e4:	01010113          	addi	sp,sp,16
    800033e8:	00008067          	ret

00000000800033ec <acquire>:
    800033ec:	fe010113          	addi	sp,sp,-32
    800033f0:	00813823          	sd	s0,16(sp)
    800033f4:	00913423          	sd	s1,8(sp)
    800033f8:	00113c23          	sd	ra,24(sp)
    800033fc:	01213023          	sd	s2,0(sp)
    80003400:	02010413          	addi	s0,sp,32
    80003404:	00050493          	mv	s1,a0
    80003408:	10002973          	csrr	s2,sstatus
    8000340c:	100027f3          	csrr	a5,sstatus
    80003410:	ffd7f793          	andi	a5,a5,-3
    80003414:	10079073          	csrw	sstatus,a5
    80003418:	fffff097          	auipc	ra,0xfffff
    8000341c:	8e8080e7          	jalr	-1816(ra) # 80001d00 <mycpu>
    80003420:	07852783          	lw	a5,120(a0)
    80003424:	06078e63          	beqz	a5,800034a0 <acquire+0xb4>
    80003428:	fffff097          	auipc	ra,0xfffff
    8000342c:	8d8080e7          	jalr	-1832(ra) # 80001d00 <mycpu>
    80003430:	07852783          	lw	a5,120(a0)
    80003434:	0004a703          	lw	a4,0(s1)
    80003438:	0017879b          	addiw	a5,a5,1
    8000343c:	06f52c23          	sw	a5,120(a0)
    80003440:	04071063          	bnez	a4,80003480 <acquire+0x94>
    80003444:	00100713          	li	a4,1
    80003448:	00070793          	mv	a5,a4
    8000344c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003450:	0007879b          	sext.w	a5,a5
    80003454:	fe079ae3          	bnez	a5,80003448 <acquire+0x5c>
    80003458:	0ff0000f          	fence
    8000345c:	fffff097          	auipc	ra,0xfffff
    80003460:	8a4080e7          	jalr	-1884(ra) # 80001d00 <mycpu>
    80003464:	01813083          	ld	ra,24(sp)
    80003468:	01013403          	ld	s0,16(sp)
    8000346c:	00a4b823          	sd	a0,16(s1)
    80003470:	00013903          	ld	s2,0(sp)
    80003474:	00813483          	ld	s1,8(sp)
    80003478:	02010113          	addi	sp,sp,32
    8000347c:	00008067          	ret
    80003480:	0104b903          	ld	s2,16(s1)
    80003484:	fffff097          	auipc	ra,0xfffff
    80003488:	87c080e7          	jalr	-1924(ra) # 80001d00 <mycpu>
    8000348c:	faa91ce3          	bne	s2,a0,80003444 <acquire+0x58>
    80003490:	00001517          	auipc	a0,0x1
    80003494:	d5850513          	addi	a0,a0,-680 # 800041e8 <digits+0x20>
    80003498:	fffff097          	auipc	ra,0xfffff
    8000349c:	224080e7          	jalr	548(ra) # 800026bc <panic>
    800034a0:	00195913          	srli	s2,s2,0x1
    800034a4:	fffff097          	auipc	ra,0xfffff
    800034a8:	85c080e7          	jalr	-1956(ra) # 80001d00 <mycpu>
    800034ac:	00197913          	andi	s2,s2,1
    800034b0:	07252e23          	sw	s2,124(a0)
    800034b4:	f75ff06f          	j	80003428 <acquire+0x3c>

00000000800034b8 <release>:
    800034b8:	fe010113          	addi	sp,sp,-32
    800034bc:	00813823          	sd	s0,16(sp)
    800034c0:	00113c23          	sd	ra,24(sp)
    800034c4:	00913423          	sd	s1,8(sp)
    800034c8:	01213023          	sd	s2,0(sp)
    800034cc:	02010413          	addi	s0,sp,32
    800034d0:	00052783          	lw	a5,0(a0)
    800034d4:	00079a63          	bnez	a5,800034e8 <release+0x30>
    800034d8:	00001517          	auipc	a0,0x1
    800034dc:	d1850513          	addi	a0,a0,-744 # 800041f0 <digits+0x28>
    800034e0:	fffff097          	auipc	ra,0xfffff
    800034e4:	1dc080e7          	jalr	476(ra) # 800026bc <panic>
    800034e8:	01053903          	ld	s2,16(a0)
    800034ec:	00050493          	mv	s1,a0
    800034f0:	fffff097          	auipc	ra,0xfffff
    800034f4:	810080e7          	jalr	-2032(ra) # 80001d00 <mycpu>
    800034f8:	fea910e3          	bne	s2,a0,800034d8 <release+0x20>
    800034fc:	0004b823          	sd	zero,16(s1)
    80003500:	0ff0000f          	fence
    80003504:	0f50000f          	fence	iorw,ow
    80003508:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000350c:	ffffe097          	auipc	ra,0xffffe
    80003510:	7f4080e7          	jalr	2036(ra) # 80001d00 <mycpu>
    80003514:	100027f3          	csrr	a5,sstatus
    80003518:	0027f793          	andi	a5,a5,2
    8000351c:	04079a63          	bnez	a5,80003570 <release+0xb8>
    80003520:	07852783          	lw	a5,120(a0)
    80003524:	02f05e63          	blez	a5,80003560 <release+0xa8>
    80003528:	fff7871b          	addiw	a4,a5,-1
    8000352c:	06e52c23          	sw	a4,120(a0)
    80003530:	00071c63          	bnez	a4,80003548 <release+0x90>
    80003534:	07c52783          	lw	a5,124(a0)
    80003538:	00078863          	beqz	a5,80003548 <release+0x90>
    8000353c:	100027f3          	csrr	a5,sstatus
    80003540:	0027e793          	ori	a5,a5,2
    80003544:	10079073          	csrw	sstatus,a5
    80003548:	01813083          	ld	ra,24(sp)
    8000354c:	01013403          	ld	s0,16(sp)
    80003550:	00813483          	ld	s1,8(sp)
    80003554:	00013903          	ld	s2,0(sp)
    80003558:	02010113          	addi	sp,sp,32
    8000355c:	00008067          	ret
    80003560:	00001517          	auipc	a0,0x1
    80003564:	cb050513          	addi	a0,a0,-848 # 80004210 <digits+0x48>
    80003568:	fffff097          	auipc	ra,0xfffff
    8000356c:	154080e7          	jalr	340(ra) # 800026bc <panic>
    80003570:	00001517          	auipc	a0,0x1
    80003574:	c8850513          	addi	a0,a0,-888 # 800041f8 <digits+0x30>
    80003578:	fffff097          	auipc	ra,0xfffff
    8000357c:	144080e7          	jalr	324(ra) # 800026bc <panic>

0000000080003580 <holding>:
    80003580:	00052783          	lw	a5,0(a0)
    80003584:	00079663          	bnez	a5,80003590 <holding+0x10>
    80003588:	00000513          	li	a0,0
    8000358c:	00008067          	ret
    80003590:	fe010113          	addi	sp,sp,-32
    80003594:	00813823          	sd	s0,16(sp)
    80003598:	00913423          	sd	s1,8(sp)
    8000359c:	00113c23          	sd	ra,24(sp)
    800035a0:	02010413          	addi	s0,sp,32
    800035a4:	01053483          	ld	s1,16(a0)
    800035a8:	ffffe097          	auipc	ra,0xffffe
    800035ac:	758080e7          	jalr	1880(ra) # 80001d00 <mycpu>
    800035b0:	01813083          	ld	ra,24(sp)
    800035b4:	01013403          	ld	s0,16(sp)
    800035b8:	40a48533          	sub	a0,s1,a0
    800035bc:	00153513          	seqz	a0,a0
    800035c0:	00813483          	ld	s1,8(sp)
    800035c4:	02010113          	addi	sp,sp,32
    800035c8:	00008067          	ret

00000000800035cc <push_off>:
    800035cc:	fe010113          	addi	sp,sp,-32
    800035d0:	00813823          	sd	s0,16(sp)
    800035d4:	00113c23          	sd	ra,24(sp)
    800035d8:	00913423          	sd	s1,8(sp)
    800035dc:	02010413          	addi	s0,sp,32
    800035e0:	100024f3          	csrr	s1,sstatus
    800035e4:	100027f3          	csrr	a5,sstatus
    800035e8:	ffd7f793          	andi	a5,a5,-3
    800035ec:	10079073          	csrw	sstatus,a5
    800035f0:	ffffe097          	auipc	ra,0xffffe
    800035f4:	710080e7          	jalr	1808(ra) # 80001d00 <mycpu>
    800035f8:	07852783          	lw	a5,120(a0)
    800035fc:	02078663          	beqz	a5,80003628 <push_off+0x5c>
    80003600:	ffffe097          	auipc	ra,0xffffe
    80003604:	700080e7          	jalr	1792(ra) # 80001d00 <mycpu>
    80003608:	07852783          	lw	a5,120(a0)
    8000360c:	01813083          	ld	ra,24(sp)
    80003610:	01013403          	ld	s0,16(sp)
    80003614:	0017879b          	addiw	a5,a5,1
    80003618:	06f52c23          	sw	a5,120(a0)
    8000361c:	00813483          	ld	s1,8(sp)
    80003620:	02010113          	addi	sp,sp,32
    80003624:	00008067          	ret
    80003628:	0014d493          	srli	s1,s1,0x1
    8000362c:	ffffe097          	auipc	ra,0xffffe
    80003630:	6d4080e7          	jalr	1748(ra) # 80001d00 <mycpu>
    80003634:	0014f493          	andi	s1,s1,1
    80003638:	06952e23          	sw	s1,124(a0)
    8000363c:	fc5ff06f          	j	80003600 <push_off+0x34>

0000000080003640 <pop_off>:
    80003640:	ff010113          	addi	sp,sp,-16
    80003644:	00813023          	sd	s0,0(sp)
    80003648:	00113423          	sd	ra,8(sp)
    8000364c:	01010413          	addi	s0,sp,16
    80003650:	ffffe097          	auipc	ra,0xffffe
    80003654:	6b0080e7          	jalr	1712(ra) # 80001d00 <mycpu>
    80003658:	100027f3          	csrr	a5,sstatus
    8000365c:	0027f793          	andi	a5,a5,2
    80003660:	04079663          	bnez	a5,800036ac <pop_off+0x6c>
    80003664:	07852783          	lw	a5,120(a0)
    80003668:	02f05a63          	blez	a5,8000369c <pop_off+0x5c>
    8000366c:	fff7871b          	addiw	a4,a5,-1
    80003670:	06e52c23          	sw	a4,120(a0)
    80003674:	00071c63          	bnez	a4,8000368c <pop_off+0x4c>
    80003678:	07c52783          	lw	a5,124(a0)
    8000367c:	00078863          	beqz	a5,8000368c <pop_off+0x4c>
    80003680:	100027f3          	csrr	a5,sstatus
    80003684:	0027e793          	ori	a5,a5,2
    80003688:	10079073          	csrw	sstatus,a5
    8000368c:	00813083          	ld	ra,8(sp)
    80003690:	00013403          	ld	s0,0(sp)
    80003694:	01010113          	addi	sp,sp,16
    80003698:	00008067          	ret
    8000369c:	00001517          	auipc	a0,0x1
    800036a0:	b7450513          	addi	a0,a0,-1164 # 80004210 <digits+0x48>
    800036a4:	fffff097          	auipc	ra,0xfffff
    800036a8:	018080e7          	jalr	24(ra) # 800026bc <panic>
    800036ac:	00001517          	auipc	a0,0x1
    800036b0:	b4c50513          	addi	a0,a0,-1204 # 800041f8 <digits+0x30>
    800036b4:	fffff097          	auipc	ra,0xfffff
    800036b8:	008080e7          	jalr	8(ra) # 800026bc <panic>

00000000800036bc <push_on>:
    800036bc:	fe010113          	addi	sp,sp,-32
    800036c0:	00813823          	sd	s0,16(sp)
    800036c4:	00113c23          	sd	ra,24(sp)
    800036c8:	00913423          	sd	s1,8(sp)
    800036cc:	02010413          	addi	s0,sp,32
    800036d0:	100024f3          	csrr	s1,sstatus
    800036d4:	100027f3          	csrr	a5,sstatus
    800036d8:	0027e793          	ori	a5,a5,2
    800036dc:	10079073          	csrw	sstatus,a5
    800036e0:	ffffe097          	auipc	ra,0xffffe
    800036e4:	620080e7          	jalr	1568(ra) # 80001d00 <mycpu>
    800036e8:	07852783          	lw	a5,120(a0)
    800036ec:	02078663          	beqz	a5,80003718 <push_on+0x5c>
    800036f0:	ffffe097          	auipc	ra,0xffffe
    800036f4:	610080e7          	jalr	1552(ra) # 80001d00 <mycpu>
    800036f8:	07852783          	lw	a5,120(a0)
    800036fc:	01813083          	ld	ra,24(sp)
    80003700:	01013403          	ld	s0,16(sp)
    80003704:	0017879b          	addiw	a5,a5,1
    80003708:	06f52c23          	sw	a5,120(a0)
    8000370c:	00813483          	ld	s1,8(sp)
    80003710:	02010113          	addi	sp,sp,32
    80003714:	00008067          	ret
    80003718:	0014d493          	srli	s1,s1,0x1
    8000371c:	ffffe097          	auipc	ra,0xffffe
    80003720:	5e4080e7          	jalr	1508(ra) # 80001d00 <mycpu>
    80003724:	0014f493          	andi	s1,s1,1
    80003728:	06952e23          	sw	s1,124(a0)
    8000372c:	fc5ff06f          	j	800036f0 <push_on+0x34>

0000000080003730 <pop_on>:
    80003730:	ff010113          	addi	sp,sp,-16
    80003734:	00813023          	sd	s0,0(sp)
    80003738:	00113423          	sd	ra,8(sp)
    8000373c:	01010413          	addi	s0,sp,16
    80003740:	ffffe097          	auipc	ra,0xffffe
    80003744:	5c0080e7          	jalr	1472(ra) # 80001d00 <mycpu>
    80003748:	100027f3          	csrr	a5,sstatus
    8000374c:	0027f793          	andi	a5,a5,2
    80003750:	04078463          	beqz	a5,80003798 <pop_on+0x68>
    80003754:	07852783          	lw	a5,120(a0)
    80003758:	02f05863          	blez	a5,80003788 <pop_on+0x58>
    8000375c:	fff7879b          	addiw	a5,a5,-1
    80003760:	06f52c23          	sw	a5,120(a0)
    80003764:	07853783          	ld	a5,120(a0)
    80003768:	00079863          	bnez	a5,80003778 <pop_on+0x48>
    8000376c:	100027f3          	csrr	a5,sstatus
    80003770:	ffd7f793          	andi	a5,a5,-3
    80003774:	10079073          	csrw	sstatus,a5
    80003778:	00813083          	ld	ra,8(sp)
    8000377c:	00013403          	ld	s0,0(sp)
    80003780:	01010113          	addi	sp,sp,16
    80003784:	00008067          	ret
    80003788:	00001517          	auipc	a0,0x1
    8000378c:	ab050513          	addi	a0,a0,-1360 # 80004238 <digits+0x70>
    80003790:	fffff097          	auipc	ra,0xfffff
    80003794:	f2c080e7          	jalr	-212(ra) # 800026bc <panic>
    80003798:	00001517          	auipc	a0,0x1
    8000379c:	a8050513          	addi	a0,a0,-1408 # 80004218 <digits+0x50>
    800037a0:	fffff097          	auipc	ra,0xfffff
    800037a4:	f1c080e7          	jalr	-228(ra) # 800026bc <panic>

00000000800037a8 <__memset>:
    800037a8:	ff010113          	addi	sp,sp,-16
    800037ac:	00813423          	sd	s0,8(sp)
    800037b0:	01010413          	addi	s0,sp,16
    800037b4:	1a060e63          	beqz	a2,80003970 <__memset+0x1c8>
    800037b8:	40a007b3          	neg	a5,a0
    800037bc:	0077f793          	andi	a5,a5,7
    800037c0:	00778693          	addi	a3,a5,7
    800037c4:	00b00813          	li	a6,11
    800037c8:	0ff5f593          	andi	a1,a1,255
    800037cc:	fff6071b          	addiw	a4,a2,-1
    800037d0:	1b06e663          	bltu	a3,a6,8000397c <__memset+0x1d4>
    800037d4:	1cd76463          	bltu	a4,a3,8000399c <__memset+0x1f4>
    800037d8:	1a078e63          	beqz	a5,80003994 <__memset+0x1ec>
    800037dc:	00b50023          	sb	a1,0(a0)
    800037e0:	00100713          	li	a4,1
    800037e4:	1ae78463          	beq	a5,a4,8000398c <__memset+0x1e4>
    800037e8:	00b500a3          	sb	a1,1(a0)
    800037ec:	00200713          	li	a4,2
    800037f0:	1ae78a63          	beq	a5,a4,800039a4 <__memset+0x1fc>
    800037f4:	00b50123          	sb	a1,2(a0)
    800037f8:	00300713          	li	a4,3
    800037fc:	18e78463          	beq	a5,a4,80003984 <__memset+0x1dc>
    80003800:	00b501a3          	sb	a1,3(a0)
    80003804:	00400713          	li	a4,4
    80003808:	1ae78263          	beq	a5,a4,800039ac <__memset+0x204>
    8000380c:	00b50223          	sb	a1,4(a0)
    80003810:	00500713          	li	a4,5
    80003814:	1ae78063          	beq	a5,a4,800039b4 <__memset+0x20c>
    80003818:	00b502a3          	sb	a1,5(a0)
    8000381c:	00700713          	li	a4,7
    80003820:	18e79e63          	bne	a5,a4,800039bc <__memset+0x214>
    80003824:	00b50323          	sb	a1,6(a0)
    80003828:	00700e93          	li	t4,7
    8000382c:	00859713          	slli	a4,a1,0x8
    80003830:	00e5e733          	or	a4,a1,a4
    80003834:	01059e13          	slli	t3,a1,0x10
    80003838:	01c76e33          	or	t3,a4,t3
    8000383c:	01859313          	slli	t1,a1,0x18
    80003840:	006e6333          	or	t1,t3,t1
    80003844:	02059893          	slli	a7,a1,0x20
    80003848:	40f60e3b          	subw	t3,a2,a5
    8000384c:	011368b3          	or	a7,t1,a7
    80003850:	02859813          	slli	a6,a1,0x28
    80003854:	0108e833          	or	a6,a7,a6
    80003858:	03059693          	slli	a3,a1,0x30
    8000385c:	003e589b          	srliw	a7,t3,0x3
    80003860:	00d866b3          	or	a3,a6,a3
    80003864:	03859713          	slli	a4,a1,0x38
    80003868:	00389813          	slli	a6,a7,0x3
    8000386c:	00f507b3          	add	a5,a0,a5
    80003870:	00e6e733          	or	a4,a3,a4
    80003874:	000e089b          	sext.w	a7,t3
    80003878:	00f806b3          	add	a3,a6,a5
    8000387c:	00e7b023          	sd	a4,0(a5)
    80003880:	00878793          	addi	a5,a5,8
    80003884:	fed79ce3          	bne	a5,a3,8000387c <__memset+0xd4>
    80003888:	ff8e7793          	andi	a5,t3,-8
    8000388c:	0007871b          	sext.w	a4,a5
    80003890:	01d787bb          	addw	a5,a5,t4
    80003894:	0ce88e63          	beq	a7,a4,80003970 <__memset+0x1c8>
    80003898:	00f50733          	add	a4,a0,a5
    8000389c:	00b70023          	sb	a1,0(a4)
    800038a0:	0017871b          	addiw	a4,a5,1
    800038a4:	0cc77663          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    800038a8:	00e50733          	add	a4,a0,a4
    800038ac:	00b70023          	sb	a1,0(a4)
    800038b0:	0027871b          	addiw	a4,a5,2
    800038b4:	0ac77e63          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    800038b8:	00e50733          	add	a4,a0,a4
    800038bc:	00b70023          	sb	a1,0(a4)
    800038c0:	0037871b          	addiw	a4,a5,3
    800038c4:	0ac77663          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    800038c8:	00e50733          	add	a4,a0,a4
    800038cc:	00b70023          	sb	a1,0(a4)
    800038d0:	0047871b          	addiw	a4,a5,4
    800038d4:	08c77e63          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    800038d8:	00e50733          	add	a4,a0,a4
    800038dc:	00b70023          	sb	a1,0(a4)
    800038e0:	0057871b          	addiw	a4,a5,5
    800038e4:	08c77663          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    800038e8:	00e50733          	add	a4,a0,a4
    800038ec:	00b70023          	sb	a1,0(a4)
    800038f0:	0067871b          	addiw	a4,a5,6
    800038f4:	06c77e63          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    800038f8:	00e50733          	add	a4,a0,a4
    800038fc:	00b70023          	sb	a1,0(a4)
    80003900:	0077871b          	addiw	a4,a5,7
    80003904:	06c77663          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    80003908:	00e50733          	add	a4,a0,a4
    8000390c:	00b70023          	sb	a1,0(a4)
    80003910:	0087871b          	addiw	a4,a5,8
    80003914:	04c77e63          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    80003918:	00e50733          	add	a4,a0,a4
    8000391c:	00b70023          	sb	a1,0(a4)
    80003920:	0097871b          	addiw	a4,a5,9
    80003924:	04c77663          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    80003928:	00e50733          	add	a4,a0,a4
    8000392c:	00b70023          	sb	a1,0(a4)
    80003930:	00a7871b          	addiw	a4,a5,10
    80003934:	02c77e63          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    80003938:	00e50733          	add	a4,a0,a4
    8000393c:	00b70023          	sb	a1,0(a4)
    80003940:	00b7871b          	addiw	a4,a5,11
    80003944:	02c77663          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    80003948:	00e50733          	add	a4,a0,a4
    8000394c:	00b70023          	sb	a1,0(a4)
    80003950:	00c7871b          	addiw	a4,a5,12
    80003954:	00c77e63          	bgeu	a4,a2,80003970 <__memset+0x1c8>
    80003958:	00e50733          	add	a4,a0,a4
    8000395c:	00b70023          	sb	a1,0(a4)
    80003960:	00d7879b          	addiw	a5,a5,13
    80003964:	00c7f663          	bgeu	a5,a2,80003970 <__memset+0x1c8>
    80003968:	00f507b3          	add	a5,a0,a5
    8000396c:	00b78023          	sb	a1,0(a5)
    80003970:	00813403          	ld	s0,8(sp)
    80003974:	01010113          	addi	sp,sp,16
    80003978:	00008067          	ret
    8000397c:	00b00693          	li	a3,11
    80003980:	e55ff06f          	j	800037d4 <__memset+0x2c>
    80003984:	00300e93          	li	t4,3
    80003988:	ea5ff06f          	j	8000382c <__memset+0x84>
    8000398c:	00100e93          	li	t4,1
    80003990:	e9dff06f          	j	8000382c <__memset+0x84>
    80003994:	00000e93          	li	t4,0
    80003998:	e95ff06f          	j	8000382c <__memset+0x84>
    8000399c:	00000793          	li	a5,0
    800039a0:	ef9ff06f          	j	80003898 <__memset+0xf0>
    800039a4:	00200e93          	li	t4,2
    800039a8:	e85ff06f          	j	8000382c <__memset+0x84>
    800039ac:	00400e93          	li	t4,4
    800039b0:	e7dff06f          	j	8000382c <__memset+0x84>
    800039b4:	00500e93          	li	t4,5
    800039b8:	e75ff06f          	j	8000382c <__memset+0x84>
    800039bc:	00600e93          	li	t4,6
    800039c0:	e6dff06f          	j	8000382c <__memset+0x84>

00000000800039c4 <__memmove>:
    800039c4:	ff010113          	addi	sp,sp,-16
    800039c8:	00813423          	sd	s0,8(sp)
    800039cc:	01010413          	addi	s0,sp,16
    800039d0:	0e060863          	beqz	a2,80003ac0 <__memmove+0xfc>
    800039d4:	fff6069b          	addiw	a3,a2,-1
    800039d8:	0006881b          	sext.w	a6,a3
    800039dc:	0ea5e863          	bltu	a1,a0,80003acc <__memmove+0x108>
    800039e0:	00758713          	addi	a4,a1,7
    800039e4:	00a5e7b3          	or	a5,a1,a0
    800039e8:	40a70733          	sub	a4,a4,a0
    800039ec:	0077f793          	andi	a5,a5,7
    800039f0:	00f73713          	sltiu	a4,a4,15
    800039f4:	00174713          	xori	a4,a4,1
    800039f8:	0017b793          	seqz	a5,a5
    800039fc:	00e7f7b3          	and	a5,a5,a4
    80003a00:	10078863          	beqz	a5,80003b10 <__memmove+0x14c>
    80003a04:	00900793          	li	a5,9
    80003a08:	1107f463          	bgeu	a5,a6,80003b10 <__memmove+0x14c>
    80003a0c:	0036581b          	srliw	a6,a2,0x3
    80003a10:	fff8081b          	addiw	a6,a6,-1
    80003a14:	02081813          	slli	a6,a6,0x20
    80003a18:	01d85893          	srli	a7,a6,0x1d
    80003a1c:	00858813          	addi	a6,a1,8
    80003a20:	00058793          	mv	a5,a1
    80003a24:	00050713          	mv	a4,a0
    80003a28:	01088833          	add	a6,a7,a6
    80003a2c:	0007b883          	ld	a7,0(a5)
    80003a30:	00878793          	addi	a5,a5,8
    80003a34:	00870713          	addi	a4,a4,8
    80003a38:	ff173c23          	sd	a7,-8(a4)
    80003a3c:	ff0798e3          	bne	a5,a6,80003a2c <__memmove+0x68>
    80003a40:	ff867713          	andi	a4,a2,-8
    80003a44:	02071793          	slli	a5,a4,0x20
    80003a48:	0207d793          	srli	a5,a5,0x20
    80003a4c:	00f585b3          	add	a1,a1,a5
    80003a50:	40e686bb          	subw	a3,a3,a4
    80003a54:	00f507b3          	add	a5,a0,a5
    80003a58:	06e60463          	beq	a2,a4,80003ac0 <__memmove+0xfc>
    80003a5c:	0005c703          	lbu	a4,0(a1)
    80003a60:	00e78023          	sb	a4,0(a5)
    80003a64:	04068e63          	beqz	a3,80003ac0 <__memmove+0xfc>
    80003a68:	0015c603          	lbu	a2,1(a1)
    80003a6c:	00100713          	li	a4,1
    80003a70:	00c780a3          	sb	a2,1(a5)
    80003a74:	04e68663          	beq	a3,a4,80003ac0 <__memmove+0xfc>
    80003a78:	0025c603          	lbu	a2,2(a1)
    80003a7c:	00200713          	li	a4,2
    80003a80:	00c78123          	sb	a2,2(a5)
    80003a84:	02e68e63          	beq	a3,a4,80003ac0 <__memmove+0xfc>
    80003a88:	0035c603          	lbu	a2,3(a1)
    80003a8c:	00300713          	li	a4,3
    80003a90:	00c781a3          	sb	a2,3(a5)
    80003a94:	02e68663          	beq	a3,a4,80003ac0 <__memmove+0xfc>
    80003a98:	0045c603          	lbu	a2,4(a1)
    80003a9c:	00400713          	li	a4,4
    80003aa0:	00c78223          	sb	a2,4(a5)
    80003aa4:	00e68e63          	beq	a3,a4,80003ac0 <__memmove+0xfc>
    80003aa8:	0055c603          	lbu	a2,5(a1)
    80003aac:	00500713          	li	a4,5
    80003ab0:	00c782a3          	sb	a2,5(a5)
    80003ab4:	00e68663          	beq	a3,a4,80003ac0 <__memmove+0xfc>
    80003ab8:	0065c703          	lbu	a4,6(a1)
    80003abc:	00e78323          	sb	a4,6(a5)
    80003ac0:	00813403          	ld	s0,8(sp)
    80003ac4:	01010113          	addi	sp,sp,16
    80003ac8:	00008067          	ret
    80003acc:	02061713          	slli	a4,a2,0x20
    80003ad0:	02075713          	srli	a4,a4,0x20
    80003ad4:	00e587b3          	add	a5,a1,a4
    80003ad8:	f0f574e3          	bgeu	a0,a5,800039e0 <__memmove+0x1c>
    80003adc:	02069613          	slli	a2,a3,0x20
    80003ae0:	02065613          	srli	a2,a2,0x20
    80003ae4:	fff64613          	not	a2,a2
    80003ae8:	00e50733          	add	a4,a0,a4
    80003aec:	00c78633          	add	a2,a5,a2
    80003af0:	fff7c683          	lbu	a3,-1(a5)
    80003af4:	fff78793          	addi	a5,a5,-1
    80003af8:	fff70713          	addi	a4,a4,-1
    80003afc:	00d70023          	sb	a3,0(a4)
    80003b00:	fec798e3          	bne	a5,a2,80003af0 <__memmove+0x12c>
    80003b04:	00813403          	ld	s0,8(sp)
    80003b08:	01010113          	addi	sp,sp,16
    80003b0c:	00008067          	ret
    80003b10:	02069713          	slli	a4,a3,0x20
    80003b14:	02075713          	srli	a4,a4,0x20
    80003b18:	00170713          	addi	a4,a4,1
    80003b1c:	00e50733          	add	a4,a0,a4
    80003b20:	00050793          	mv	a5,a0
    80003b24:	0005c683          	lbu	a3,0(a1)
    80003b28:	00178793          	addi	a5,a5,1
    80003b2c:	00158593          	addi	a1,a1,1
    80003b30:	fed78fa3          	sb	a3,-1(a5)
    80003b34:	fee798e3          	bne	a5,a4,80003b24 <__memmove+0x160>
    80003b38:	f89ff06f          	j	80003ac0 <__memmove+0xfc>

0000000080003b3c <__putc>:
    80003b3c:	fe010113          	addi	sp,sp,-32
    80003b40:	00813823          	sd	s0,16(sp)
    80003b44:	00113c23          	sd	ra,24(sp)
    80003b48:	02010413          	addi	s0,sp,32
    80003b4c:	00050793          	mv	a5,a0
    80003b50:	fef40593          	addi	a1,s0,-17
    80003b54:	00100613          	li	a2,1
    80003b58:	00000513          	li	a0,0
    80003b5c:	fef407a3          	sb	a5,-17(s0)
    80003b60:	fffff097          	auipc	ra,0xfffff
    80003b64:	b3c080e7          	jalr	-1220(ra) # 8000269c <console_write>
    80003b68:	01813083          	ld	ra,24(sp)
    80003b6c:	01013403          	ld	s0,16(sp)
    80003b70:	02010113          	addi	sp,sp,32
    80003b74:	00008067          	ret

0000000080003b78 <__getc>:
    80003b78:	fe010113          	addi	sp,sp,-32
    80003b7c:	00813823          	sd	s0,16(sp)
    80003b80:	00113c23          	sd	ra,24(sp)
    80003b84:	02010413          	addi	s0,sp,32
    80003b88:	fe840593          	addi	a1,s0,-24
    80003b8c:	00100613          	li	a2,1
    80003b90:	00000513          	li	a0,0
    80003b94:	fffff097          	auipc	ra,0xfffff
    80003b98:	ae8080e7          	jalr	-1304(ra) # 8000267c <console_read>
    80003b9c:	fe844503          	lbu	a0,-24(s0)
    80003ba0:	01813083          	ld	ra,24(sp)
    80003ba4:	01013403          	ld	s0,16(sp)
    80003ba8:	02010113          	addi	sp,sp,32
    80003bac:	00008067          	ret

0000000080003bb0 <console_handler>:
    80003bb0:	fe010113          	addi	sp,sp,-32
    80003bb4:	00813823          	sd	s0,16(sp)
    80003bb8:	00113c23          	sd	ra,24(sp)
    80003bbc:	00913423          	sd	s1,8(sp)
    80003bc0:	02010413          	addi	s0,sp,32
    80003bc4:	14202773          	csrr	a4,scause
    80003bc8:	100027f3          	csrr	a5,sstatus
    80003bcc:	0027f793          	andi	a5,a5,2
    80003bd0:	06079e63          	bnez	a5,80003c4c <console_handler+0x9c>
    80003bd4:	00074c63          	bltz	a4,80003bec <console_handler+0x3c>
    80003bd8:	01813083          	ld	ra,24(sp)
    80003bdc:	01013403          	ld	s0,16(sp)
    80003be0:	00813483          	ld	s1,8(sp)
    80003be4:	02010113          	addi	sp,sp,32
    80003be8:	00008067          	ret
    80003bec:	0ff77713          	andi	a4,a4,255
    80003bf0:	00900793          	li	a5,9
    80003bf4:	fef712e3          	bne	a4,a5,80003bd8 <console_handler+0x28>
    80003bf8:	ffffe097          	auipc	ra,0xffffe
    80003bfc:	6dc080e7          	jalr	1756(ra) # 800022d4 <plic_claim>
    80003c00:	00a00793          	li	a5,10
    80003c04:	00050493          	mv	s1,a0
    80003c08:	02f50c63          	beq	a0,a5,80003c40 <console_handler+0x90>
    80003c0c:	fc0506e3          	beqz	a0,80003bd8 <console_handler+0x28>
    80003c10:	00050593          	mv	a1,a0
    80003c14:	00000517          	auipc	a0,0x0
    80003c18:	52c50513          	addi	a0,a0,1324 # 80004140 <CONSOLE_STATUS+0x130>
    80003c1c:	fffff097          	auipc	ra,0xfffff
    80003c20:	afc080e7          	jalr	-1284(ra) # 80002718 <__printf>
    80003c24:	01013403          	ld	s0,16(sp)
    80003c28:	01813083          	ld	ra,24(sp)
    80003c2c:	00048513          	mv	a0,s1
    80003c30:	00813483          	ld	s1,8(sp)
    80003c34:	02010113          	addi	sp,sp,32
    80003c38:	ffffe317          	auipc	t1,0xffffe
    80003c3c:	6d430067          	jr	1748(t1) # 8000230c <plic_complete>
    80003c40:	fffff097          	auipc	ra,0xfffff
    80003c44:	3e0080e7          	jalr	992(ra) # 80003020 <uartintr>
    80003c48:	fddff06f          	j	80003c24 <console_handler+0x74>
    80003c4c:	00000517          	auipc	a0,0x0
    80003c50:	5f450513          	addi	a0,a0,1524 # 80004240 <digits+0x78>
    80003c54:	fffff097          	auipc	ra,0xfffff
    80003c58:	a68080e7          	jalr	-1432(ra) # 800026bc <panic>
	...
