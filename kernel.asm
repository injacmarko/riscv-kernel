
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00005117          	auipc	sp,0x5
    80000004:	84813103          	ld	sp,-1976(sp) # 80004848 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	605010ef          	jal	ra,80001e20 <start>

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
    80001094:	3ad000ef          	jal	ra,80001c40 <set_sp>

    call trap_dispatch
    80001098:	3e5000ef          	jal	ra,80001c7c <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	369000ef          	jal	ra,80001c04 <get_sp>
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
    80001160:	3fc080e7          	jalr	1020(ra) # 80001558 <_ZN15MemoryAllocator8blockifyEm>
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
    80001214:	51c080e7          	jalr	1308(ra) # 8000172c <_ZN15MemoryAllocator13allocateStackEv>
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

00000000800012f4 <_ZN7KThread7wrapperEPS_>:
KThread* KThread::running = nullptr;
time_t KThread::timeLeft = 0;

int KThread::lockLevel = 0;

void KThread::wrapper(KThread* t) {
    800012f4:	ff010113          	addi	sp,sp,-16
    800012f8:	00113423          	sd	ra,8(sp)
    800012fc:	00813023          	sd	s0,0(sp)
    80001300:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    80001304:	01053783          	ld	a5,16(a0)
    80001308:	01853503          	ld	a0,24(a0)
    8000130c:	000780e7          	jalr	a5
    thread_exit();
    80001310:	00000097          	auipc	ra,0x0
    80001314:	f50080e7          	jalr	-176(ra) # 80001260 <thread_exit>
}
    80001318:	00813083          	ld	ra,8(sp)
    8000131c:	00013403          	ld	s0,0(sp)
    80001320:	01010113          	addi	sp,sp,16
    80001324:	00008067          	ret

0000000080001328 <_ZN7KThread10threadExitEv>:

int KThread::threadExit() {
    80001328:	fe010113          	addi	sp,sp,-32
    8000132c:	00113c23          	sd	ra,24(sp)
    80001330:	00813823          	sd	s0,16(sp)
    80001334:	00913423          	sd	s1,8(sp)
    80001338:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    8000133c:	00003797          	auipc	a5,0x3
    80001340:	5747b783          	ld	a5,1396(a5) # 800048b0 <_ZN7KThread7runningE>
    80001344:	0087b503          	ld	a0,8(a5)
    80001348:	00000097          	auipc	ra,0x0
    8000134c:	428080e7          	jalr	1064(ra) # 80001770 <_ZN15MemoryAllocator7memFreeEPv>
    80001350:	04051263          	bnez	a0,80001394 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001354:	00003517          	auipc	a0,0x3
    80001358:	55c53503          	ld	a0,1372(a0) # 800048b0 <_ZN7KThread7runningE>
    8000135c:	00000097          	auipc	ra,0x0
    80001360:	414080e7          	jalr	1044(ra) # 80001770 <_ZN15MemoryAllocator7memFreeEPv>
    80001364:	00050493          	mv	s1,a0
    80001368:	02051a63          	bnez	a0,8000139c <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    8000136c:	00003797          	auipc	a5,0x3
    80001370:	5407b223          	sd	zero,1348(a5) # 800048b0 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001374:	00000097          	auipc	ra,0x0
    80001378:	18c080e7          	jalr	396(ra) # 80001500 <_ZN9Scheduler5yieldEv>
    return 0;
}
    8000137c:	00048513          	mv	a0,s1
    80001380:	01813083          	ld	ra,24(sp)
    80001384:	01013403          	ld	s0,16(sp)
    80001388:	00813483          	ld	s1,8(sp)
    8000138c:	02010113          	addi	sp,sp,32
    80001390:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001394:	fff00493          	li	s1,-1
    80001398:	fe5ff06f          	j	8000137c <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    8000139c:	ffe00493          	li	s1,-2
    800013a0:	fddff06f          	j	8000137c <_ZN7KThread10threadExitEv+0x54>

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
    800013dc:	180080e7          	jalr	384(ra) # 80001558 <_ZN15MemoryAllocator8blockifyEm>
    800013e0:	00000097          	auipc	ra,0x0
    800013e4:	21c080e7          	jalr	540(ra) # 800015fc <_ZN15MemoryAllocator8memAllocEm>
    800013e8:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    800013ec:	08050463          	beqz	a0,80001474 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xd0>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    800013f0:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    800013f4:	fffff7b7          	lui	a5,0xfffff
    800013f8:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff9490>
    800013fc:	00f487b3          	add	a5,s1,a5
    80001400:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    80001404:	01453823          	sd	s4,16(a0)
    t->arg = arg;
    80001408:	01353c23          	sd	s3,24(a0)
    t->nextReady = nullptr;
    8000140c:	02053023          	sd	zero,32(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    80001410:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    80001414:	00000797          	auipc	a5,0x0
    80001418:	ee078793          	addi	a5,a5,-288 # 800012f4 <_ZN7KThread7wrapperEPS_>
    8000141c:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    80001420:	02000793          	li	a5,32
    80001424:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001428:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    8000142c:	fe843c23          	sd	s0,-8(s0)
    80001430:	f0040413          	addi	s0,s0,-256
    80001434:	0e943823          	sd	s1,240(s0)
    80001438:	0f243423          	sd	s2,232(s0)
    8000143c:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    80001440:	00040793          	mv	a5,s0
    80001444:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    80001448:	00000097          	auipc	ra,0x0
    8000144c:	034080e7          	jalr	52(ra) # 8000147c <_ZN9Scheduler3putEP7KThread>
    return 0;
    80001450:	00000513          	li	a0,0
    80001454:	02813083          	ld	ra,40(sp)
    80001458:	02013403          	ld	s0,32(sp)
    8000145c:	01813483          	ld	s1,24(sp)
    80001460:	01013903          	ld	s2,16(sp)
    80001464:	00813983          	ld	s3,8(sp)
    80001468:	00013a03          	ld	s4,0(sp)
    8000146c:	03010113          	addi	sp,sp,48
    80001470:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001474:	fff00513          	li	a0,-1
    80001478:	fddff06f          	j	80001454 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xb0>

000000008000147c <_ZN9Scheduler3putEP7KThread>:
    put(KThread::running);
    KThread::running = get();
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    8000147c:	ff010113          	addi	sp,sp,-16
    80001480:	00813423          	sd	s0,8(sp)
    80001484:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    80001488:	02050263          	beqz	a0,800014ac <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    8000148c:	00003797          	auipc	a5,0x3
    80001490:	43c7b783          	ld	a5,1084(a5) # 800048c8 <_ZN9Scheduler9readyHeadE>
    80001494:	02078263          	beqz	a5,800014b8 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    80001498:	00003797          	auipc	a5,0x3
    8000149c:	43078793          	addi	a5,a5,1072 # 800048c8 <_ZN9Scheduler9readyHeadE>
    800014a0:	0087b703          	ld	a4,8(a5)
    800014a4:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    800014a8:	00a7b423          	sd	a0,8(a5)
    }
}
    800014ac:	00813403          	ld	s0,8(sp)
    800014b0:	01010113          	addi	sp,sp,16
    800014b4:	00008067          	ret
        readyHead = readyTail = t;
    800014b8:	00003797          	auipc	a5,0x3
    800014bc:	41078793          	addi	a5,a5,1040 # 800048c8 <_ZN9Scheduler9readyHeadE>
    800014c0:	00a7b423          	sd	a0,8(a5)
    800014c4:	00a7b023          	sd	a0,0(a5)
    800014c8:	fe5ff06f          	j	800014ac <_ZN9Scheduler3putEP7KThread+0x30>

00000000800014cc <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800014cc:	ff010113          	addi	sp,sp,-16
    800014d0:	00813423          	sd	s0,8(sp)
    800014d4:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    800014d8:	00003517          	auipc	a0,0x3
    800014dc:	3f053503          	ld	a0,1008(a0) # 800048c8 <_ZN9Scheduler9readyHeadE>
    800014e0:	00050a63          	beqz	a0,800014f4 <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    800014e4:	02053783          	ld	a5,32(a0)
    800014e8:	00003717          	auipc	a4,0x3
    800014ec:	3ef73023          	sd	a5,992(a4) # 800048c8 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    800014f0:	02053023          	sd	zero,32(a0)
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
    80001518:	3544b483          	ld	s1,852(s1) # 80004868 <_GLOBAL_OFFSET_TABLE_+0x38>
    8000151c:	0004b503          	ld	a0,0(s1)
    80001520:	00000097          	auipc	ra,0x0
    80001524:	f5c080e7          	jalr	-164(ra) # 8000147c <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001528:	00000097          	auipc	ra,0x0
    8000152c:	fa4080e7          	jalr	-92(ra) # 800014cc <_ZN9Scheduler3getEv>
    80001530:	00a4b023          	sd	a0,0(s1)
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001534:	00003797          	auipc	a5,0x3
    80001538:	32c7b783          	ld	a5,812(a5) # 80004860 <_GLOBAL_OFFSET_TABLE_+0x30>
    8000153c:	00200713          	li	a4,2
    80001540:	00e7b023          	sd	a4,0(a5)
}
    80001544:	01813083          	ld	ra,24(sp)
    80001548:	01013403          	ld	s0,16(sp)
    8000154c:	00813483          	ld	s1,8(sp)
    80001550:	02010113          	addi	sp,sp,32
    80001554:	00008067          	ret

0000000080001558 <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001558:	ff010113          	addi	sp,sp,-16
    8000155c:	00813423          	sd	s0,8(sp)
    80001560:	01010413          	addi	s0,sp,16
    return (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80001564:	03f50513          	addi	a0,a0,63
}
    80001568:	00655513          	srli	a0,a0,0x6
    8000156c:	00813403          	ld	s0,8(sp)
    80001570:	01010113          	addi	sp,sp,16
    80001574:	00008067          	ret

0000000080001578 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    80001578:	ff010113          	addi	sp,sp,-16
    8000157c:	00813423          	sd	s0,8(sp)
    80001580:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001584:	00003797          	auipc	a5,0x3
    80001588:	2b47b783          	ld	a5,692(a5) # 80004838 <_GLOBAL_OFFSET_TABLE_+0x8>
    8000158c:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001590:	00003717          	auipc	a4,0x3
    80001594:	2c873703          	ld	a4,712(a4) # 80004858 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001598:	00073703          	ld	a4,0(a4)
    8000159c:	40f70733          	sub	a4,a4,a5
    800015a0:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    800015a4:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    800015a8:	00003717          	auipc	a4,0x3
    800015ac:	32f73c23          	sd	a5,824(a4) # 800048e0 <_ZN15MemoryAllocator6fmHeadE>
}
    800015b0:	00813403          	ld	s0,8(sp)
    800015b4:	01010113          	addi	sp,sp,16
    800015b8:	00008067          	ret

00000000800015bc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    800015bc:	ff010113          	addi	sp,sp,-16
    800015c0:	00813423          	sd	s0,8(sp)
    800015c4:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    800015c8:	02050463          	beqz	a0,800015f0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    800015cc:	02058263          	beqz	a1,800015f0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    800015d0:	00053783          	ld	a5,0(a0)
    800015d4:	00f50733          	add	a4,a0,a5
    800015d8:	00b71c63          	bne	a4,a1,800015f0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    800015dc:	0085b703          	ld	a4,8(a1)
    800015e0:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    800015e4:	0005b703          	ld	a4,0(a1)
    800015e8:	00e787b3          	add	a5,a5,a4
    800015ec:	00f53023          	sd	a5,0(a0)
}
    800015f0:	00813403          	ld	s0,8(sp)
    800015f4:	01010113          	addi	sp,sp,16
    800015f8:	00008067          	ret

00000000800015fc <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    800015fc:	fd010113          	addi	sp,sp,-48
    80001600:	02113423          	sd	ra,40(sp)
    80001604:	02813023          	sd	s0,32(sp)
    80001608:	00913c23          	sd	s1,24(sp)
    8000160c:	01213823          	sd	s2,16(sp)
    80001610:	01313423          	sd	s3,8(sp)
    80001614:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001618:	10050663          	beqz	a0,80001724 <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    8000161c:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    80001620:	00003797          	auipc	a5,0x3
    80001624:	2c07b783          	ld	a5,704(a5) # 800048e0 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001628:	00003717          	auipc	a4,0x3
    8000162c:	23073703          	ld	a4,560(a4) # 80004858 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001630:	00073683          	ld	a3,0(a4)
    80001634:	00003717          	auipc	a4,0x3
    80001638:	20473703          	ld	a4,516(a4) # 80004838 <_GLOBAL_OFFSET_TABLE_+0x8>
    8000163c:	00073703          	ld	a4,0(a4)
    80001640:	40e686b3          	sub	a3,a3,a4
    80001644:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001648:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    8000164c:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001650:	00000613          	li	a2,0
    80001654:	00c0006f          	j	80001660 <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001658:	00078613          	mv	a2,a5
        fm = fm->next;
    8000165c:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001660:	02078263          	beqz	a5,80001684 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001664:	0007b703          	ld	a4,0(a5)
    80001668:	fe9768e3          	bltu	a4,s1,80001658 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    8000166c:	40970733          	sub	a4,a4,s1
    80001670:	fed774e3          	bgeu	a4,a3,80001658 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    80001674:	00060513          	mv	a0,a2
            best_fit = fm;
    80001678:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    8000167c:	00070693          	mv	a3,a4
    80001680:	fd9ff06f          	j	80001658 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    80001684:	06090a63          	beqz	s2,800016f8 <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001688:	00f00793          	li	a5,15
    8000168c:	02d7e263          	bltu	a5,a3,800016b0 <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    80001690:	00050863          	beqz	a0,800016a0 <_ZN15MemoryAllocator8memAllocEm+0xa4>
    80001694:	00893783          	ld	a5,8(s2)
    80001698:	00f53423          	sd	a5,8(a0)
    8000169c:	0480006f          	j	800016e4 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    800016a0:	00893783          	ld	a5,8(s2)
    800016a4:	00003717          	auipc	a4,0x3
    800016a8:	22f73e23          	sd	a5,572(a4) # 800048e0 <_ZN15MemoryAllocator6fmHeadE>
    800016ac:	0380006f          	j	800016e4 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800016b0:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    800016b4:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    800016b8:	06050063          	beqz	a0,80001718 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    800016bc:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    800016c0:	00893783          	ld	a5,8(s2)
    800016c4:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    800016c8:	00098593          	mv	a1,s3
    800016cc:	00000097          	auipc	ra,0x0
    800016d0:	ef0080e7          	jalr	-272(ra) # 800015bc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    800016d4:	0089b583          	ld	a1,8(s3)
    800016d8:	00098513          	mv	a0,s3
    800016dc:	00000097          	auipc	ra,0x0
    800016e0:	ee0080e7          	jalr	-288(ra) # 800015bc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    800016e4:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    800016e8:	00003797          	auipc	a5,0x3
    800016ec:	9387b783          	ld	a5,-1736(a5) # 80004020 <CONSOLE_STATUS+0x10>
    800016f0:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    800016f4:	01090913          	addi	s2,s2,16
    return alloc;
}
    800016f8:	00090513          	mv	a0,s2
    800016fc:	02813083          	ld	ra,40(sp)
    80001700:	02013403          	ld	s0,32(sp)
    80001704:	01813483          	ld	s1,24(sp)
    80001708:	01013903          	ld	s2,16(sp)
    8000170c:	00813983          	ld	s3,8(sp)
    80001710:	03010113          	addi	sp,sp,48
    80001714:	00008067          	ret
        else fmHead = remainder;
    80001718:	00003797          	auipc	a5,0x3
    8000171c:	1d37b423          	sd	s3,456(a5) # 800048e0 <_ZN15MemoryAllocator6fmHeadE>
    80001720:	fa1ff06f          	j	800016c0 <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001724:	00000913          	li	s2,0
    80001728:	fd1ff06f          	j	800016f8 <_ZN15MemoryAllocator8memAllocEm+0xfc>

000000008000172c <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    8000172c:	ff010113          	addi	sp,sp,-16
    80001730:	00113423          	sd	ra,8(sp)
    80001734:	00813023          	sd	s0,0(sp)
    80001738:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    8000173c:	00001537          	lui	a0,0x1
    80001740:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001744:	00000097          	auipc	ra,0x0
    80001748:	e14080e7          	jalr	-492(ra) # 80001558 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    8000174c:	00000097          	auipc	ra,0x0
    80001750:	eb0080e7          	jalr	-336(ra) # 800015fc <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    80001754:	ff053783          	ld	a5,-16(a0)
    80001758:	00f50533          	add	a0,a0,a5
}
    8000175c:	ff050513          	addi	a0,a0,-16
    80001760:	00813083          	ld	ra,8(sp)
    80001764:	00013403          	ld	s0,0(sp)
    80001768:	01010113          	addi	sp,sp,16
    8000176c:	00008067          	ret

0000000080001770 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001770:	0a050e63          	beqz	a0,8000182c <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    80001774:	ff853703          	ld	a4,-8(a0)
    80001778:	00003797          	auipc	a5,0x3
    8000177c:	8a87b783          	ld	a5,-1880(a5) # 80004020 <CONSOLE_STATUS+0x10>
    80001780:	0af71a63          	bne	a4,a5,80001834 <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    80001784:	fe010113          	addi	sp,sp,-32
    80001788:	00113c23          	sd	ra,24(sp)
    8000178c:	00813823          	sd	s0,16(sp)
    80001790:	00913423          	sd	s1,8(sp)
    80001794:	01213023          	sd	s2,0(sp)
    80001798:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    8000179c:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    800017a0:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    800017a4:	00003597          	auipc	a1,0x3
    800017a8:	13c5b583          	ld	a1,316(a1) # 800048e0 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    800017ac:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    800017b0:	00058a63          	beqz	a1,800017c4 <_ZN15MemoryAllocator7memFreeEPv+0x54>
    800017b4:	0095f863          	bgeu	a1,s1,800017c4 <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    800017b8:	00058913          	mv	s2,a1
        fm = fm->next;
    800017bc:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    800017c0:	ff1ff06f          	j	800017b0 <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    800017c4:	00f487b3          	add	a5,s1,a5
    800017c8:	00003717          	auipc	a4,0x3
    800017cc:	09073703          	ld	a4,144(a4) # 80004858 <_GLOBAL_OFFSET_TABLE_+0x28>
    800017d0:	00073703          	ld	a4,0(a4)
    800017d4:	06f76463          	bltu	a4,a5,8000183c <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    800017d8:	06f5e663          	bltu	a1,a5,80001844 <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    800017dc:	04090263          	beqz	s2,80001820 <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    800017e0:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    800017e4:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    800017e8:	00048513          	mv	a0,s1
    800017ec:	00000097          	auipc	ra,0x0
    800017f0:	dd0080e7          	jalr	-560(ra) # 800015bc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    800017f4:	00048593          	mv	a1,s1
    800017f8:	00090513          	mv	a0,s2
    800017fc:	00000097          	auipc	ra,0x0
    80001800:	dc0080e7          	jalr	-576(ra) # 800015bc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001804:	00000513          	li	a0,0
    80001808:	01813083          	ld	ra,24(sp)
    8000180c:	01013403          	ld	s0,16(sp)
    80001810:	00813483          	ld	s1,8(sp)
    80001814:	00013903          	ld	s2,0(sp)
    80001818:	02010113          	addi	sp,sp,32
    8000181c:	00008067          	ret
    else fmHead = new_fm;
    80001820:	00003797          	auipc	a5,0x3
    80001824:	0c97b023          	sd	s1,192(a5) # 800048e0 <_ZN15MemoryAllocator6fmHeadE>
    80001828:	fbdff06f          	j	800017e4 <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    8000182c:	fff00513          	li	a0,-1
    80001830:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001834:	ffe00513          	li	a0,-2
    80001838:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    8000183c:	ffd00513          	li	a0,-3
    80001840:	fc9ff06f          	j	80001808 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001844:	ffd00513          	li	a0,-3
    80001848:	fc1ff06f          	j	80001808 <_ZN15MemoryAllocator7memFreeEPv+0x98>

000000008000184c <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    8000184c:	fe010113          	addi	sp,sp,-32
    80001850:	00113c23          	sd	ra,24(sp)
    80001854:	00813823          	sd	s0,16(sp)
    80001858:	00913423          	sd	s1,8(sp)
    8000185c:	01213023          	sd	s2,0(sp)
    80001860:	02010413          	addi	s0,sp,32
    80001864:	00050493          	mv	s1,a0
    80001868:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    8000186c:	01800513          	li	a0,24
    80001870:	00000097          	auipc	ra,0x0
    80001874:	ce8080e7          	jalr	-792(ra) # 80001558 <_ZN15MemoryAllocator8blockifyEm>
    80001878:	00000097          	auipc	ra,0x0
    8000187c:	d84080e7          	jalr	-636(ra) # 800015fc <_ZN15MemoryAllocator8memAllocEm>
    80001880:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001884:	02050263          	beqz	a0,800018a8 <_ZN10KSemaphore7semOpenEPP4_semj+0x5c>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001888:	01252023          	sw	s2,0(a0)
    return 0;
    8000188c:	00000513          	li	a0,0
}
    80001890:	01813083          	ld	ra,24(sp)
    80001894:	01013403          	ld	s0,16(sp)
    80001898:	00813483          	ld	s1,8(sp)
    8000189c:	00013903          	ld	s2,0(sp)
    800018a0:	02010113          	addi	sp,sp,32
    800018a4:	00008067          	ret
    if (*handle == nullptr) return -1;
    800018a8:	fff00513          	li	a0,-1
    800018ac:	fe5ff06f          	j	80001890 <_ZN10KSemaphore7semOpenEPP4_semj+0x44>

00000000800018b0 <_ZN10KSemaphore8semCloseEPP4_sem>:

int KSemaphore::semClose(sem_t *handle) {
    800018b0:	fe010113          	addi	sp,sp,-32
    800018b4:	00113c23          	sd	ra,24(sp)
    800018b8:	00813823          	sd	s0,16(sp)
    800018bc:	00913423          	sd	s1,8(sp)
    800018c0:	02010413          	addi	s0,sp,32
    800018c4:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(*handle) != 0) return -1;
    800018c8:	00053503          	ld	a0,0(a0)
    800018cc:	00000097          	auipc	ra,0x0
    800018d0:	ea4080e7          	jalr	-348(ra) # 80001770 <_ZN15MemoryAllocator7memFreeEPv>
    800018d4:	00051e63          	bnez	a0,800018f0 <_ZN10KSemaphore8semCloseEPP4_sem+0x40>
    *handle = nullptr;
    800018d8:	0004b023          	sd	zero,0(s1)
    return 0;
}
    800018dc:	01813083          	ld	ra,24(sp)
    800018e0:	01013403          	ld	s0,16(sp)
    800018e4:	00813483          	ld	s1,8(sp)
    800018e8:	02010113          	addi	sp,sp,32
    800018ec:	00008067          	ret
    if (MemoryAllocator::memFree(*handle) != 0) return -1;
    800018f0:	fff00513          	li	a0,-1
    800018f4:	fe9ff06f          	j	800018dc <_ZN10KSemaphore8semCloseEPP4_sem+0x2c>

00000000800018f8 <_ZN10KSemaphore5blockEv>:
int KSemaphore::signal() {
    if (++val <= 0) unblock();
    return 0;
}

void KSemaphore::block() {
    800018f8:	ff010113          	addi	sp,sp,-16
    800018fc:	00113423          	sd	ra,8(sp)
    80001900:	00813023          	sd	s0,0(sp)
    80001904:	01010413          	addi	s0,sp,16
    if (!blockedHead) {
    80001908:	00853783          	ld	a5,8(a0)
    8000190c:	02078e63          	beqz	a5,80001948 <_ZN10KSemaphore5blockEv+0x50>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001910:	01053783          	ld	a5,16(a0)
    80001914:	00003717          	auipc	a4,0x3
    80001918:	f5473703          	ld	a4,-172(a4) # 80004868 <_GLOBAL_OFFSET_TABLE_+0x38>
    8000191c:	00073703          	ld	a4,0(a4)
    80001920:	02e7b423          	sd	a4,40(a5)
        blockedTail = blockedTail->nextBlocked;
    80001924:	01053783          	ld	a5,16(a0)
    80001928:	0287b783          	ld	a5,40(a5)
    8000192c:	00f53823          	sd	a5,16(a0)
    }
    Scheduler::yield();
    80001930:	00000097          	auipc	ra,0x0
    80001934:	bd0080e7          	jalr	-1072(ra) # 80001500 <_ZN9Scheduler5yieldEv>
}
    80001938:	00813083          	ld	ra,8(sp)
    8000193c:	00013403          	ld	s0,0(sp)
    80001940:	01010113          	addi	sp,sp,16
    80001944:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001948:	00003797          	auipc	a5,0x3
    8000194c:	f207b783          	ld	a5,-224(a5) # 80004868 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001950:	0007b783          	ld	a5,0(a5)
    80001954:	00f53423          	sd	a5,8(a0)
    80001958:	00f53823          	sd	a5,16(a0)
    8000195c:	fd5ff06f          	j	80001930 <_ZN10KSemaphore5blockEv+0x38>

0000000080001960 <_ZN10KSemaphore4waitEv>:
    if (--val < 0) block();
    80001960:	00052783          	lw	a5,0(a0)
    80001964:	fff7879b          	addiw	a5,a5,-1
    80001968:	00f52023          	sw	a5,0(a0)
    8000196c:	02079713          	slli	a4,a5,0x20
    80001970:	00074663          	bltz	a4,8000197c <_ZN10KSemaphore4waitEv+0x1c>
}
    80001974:	00000513          	li	a0,0
    80001978:	00008067          	ret
int KSemaphore::wait() {
    8000197c:	ff010113          	addi	sp,sp,-16
    80001980:	00113423          	sd	ra,8(sp)
    80001984:	00813023          	sd	s0,0(sp)
    80001988:	01010413          	addi	s0,sp,16
    if (--val < 0) block();
    8000198c:	00000097          	auipc	ra,0x0
    80001990:	f6c080e7          	jalr	-148(ra) # 800018f8 <_ZN10KSemaphore5blockEv>
}
    80001994:	00000513          	li	a0,0
    80001998:	00813083          	ld	ra,8(sp)
    8000199c:	00013403          	ld	s0,0(sp)
    800019a0:	01010113          	addi	sp,sp,16
    800019a4:	00008067          	ret

00000000800019a8 <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    800019a8:	fe010113          	addi	sp,sp,-32
    800019ac:	00113c23          	sd	ra,24(sp)
    800019b0:	00813823          	sd	s0,16(sp)
    800019b4:	00913423          	sd	s1,8(sp)
    800019b8:	02010413          	addi	s0,sp,32
    800019bc:	00050493          	mv	s1,a0
    if (!blockedHead) return;
    800019c0:	00853503          	ld	a0,8(a0)
    800019c4:	00050e63          	beqz	a0,800019e0 <_ZN10KSemaphore7unblockEv+0x38>

    Scheduler::put(blockedHead);
    800019c8:	00000097          	auipc	ra,0x0
    800019cc:	ab4080e7          	jalr	-1356(ra) # 8000147c <_ZN9Scheduler3putEP7KThread>
    KThread* t = blockedHead;
    800019d0:	0084b783          	ld	a5,8(s1)
    blockedHead = blockedHead->nextBlocked;
    800019d4:	0287b703          	ld	a4,40(a5)
    800019d8:	00e4b423          	sd	a4,8(s1)
    t->nextBlocked = nullptr;
    800019dc:	0207b423          	sd	zero,40(a5)
}
    800019e0:	01813083          	ld	ra,24(sp)
    800019e4:	01013403          	ld	s0,16(sp)
    800019e8:	00813483          	ld	s1,8(sp)
    800019ec:	02010113          	addi	sp,sp,32
    800019f0:	00008067          	ret

00000000800019f4 <_ZN10KSemaphore6signalEv>:
    if (++val <= 0) unblock();
    800019f4:	00052783          	lw	a5,0(a0)
    800019f8:	0017879b          	addiw	a5,a5,1
    800019fc:	0007871b          	sext.w	a4,a5
    80001a00:	00f52023          	sw	a5,0(a0)
    80001a04:	00e05663          	blez	a4,80001a10 <_ZN10KSemaphore6signalEv+0x1c>
}
    80001a08:	00000513          	li	a0,0
    80001a0c:	00008067          	ret
int KSemaphore::signal() {
    80001a10:	ff010113          	addi	sp,sp,-16
    80001a14:	00113423          	sd	ra,8(sp)
    80001a18:	00813023          	sd	s0,0(sp)
    80001a1c:	01010413          	addi	s0,sp,16
    if (++val <= 0) unblock();
    80001a20:	00000097          	auipc	ra,0x0
    80001a24:	f88080e7          	jalr	-120(ra) # 800019a8 <_ZN10KSemaphore7unblockEv>
}
    80001a28:	00000513          	li	a0,0
    80001a2c:	00813083          	ld	ra,8(sp)
    80001a30:	00013403          	ld	s0,0(sp)
    80001a34:	01010113          	addi	sp,sp,16
    80001a38:	00008067          	ret

0000000080001a3c <_Z1aPv>:
#include "../h/syscall_c.h"
#include "../lib/console.h"

void a(void*) {
    80001a3c:	fe010113          	addi	sp,sp,-32
    80001a40:	00113c23          	sd	ra,24(sp)
    80001a44:	00813823          	sd	s0,16(sp)
    80001a48:	00913423          	sd	s1,8(sp)
    80001a4c:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 100000; i++) {
    80001a50:	00000493          	li	s1,0
    80001a54:	000187b7          	lui	a5,0x18
    80001a58:	69f78793          	addi	a5,a5,1695 # 1869f <_entry-0x7ffe7961>
    80001a5c:	0297c263          	blt	a5,s1,80001a80 <_Z1aPv+0x44>
        __putc('a');
    80001a60:	06100513          	li	a0,97
    80001a64:	00002097          	auipc	ra,0x2
    80001a68:	478080e7          	jalr	1144(ra) # 80003edc <__putc>
        __putc(' ');
    80001a6c:	02000513          	li	a0,32
    80001a70:	00002097          	auipc	ra,0x2
    80001a74:	46c080e7          	jalr	1132(ra) # 80003edc <__putc>
    for (int i = 0; i < 100000; i++) {
    80001a78:	0014849b          	addiw	s1,s1,1
    80001a7c:	fd9ff06f          	j	80001a54 <_Z1aPv+0x18>
    }
}
    80001a80:	01813083          	ld	ra,24(sp)
    80001a84:	01013403          	ld	s0,16(sp)
    80001a88:	00813483          	ld	s1,8(sp)
    80001a8c:	02010113          	addi	sp,sp,32
    80001a90:	00008067          	ret

0000000080001a94 <_Z1bPv>:

void b(void*) {
    80001a94:	fe010113          	addi	sp,sp,-32
    80001a98:	00113c23          	sd	ra,24(sp)
    80001a9c:	00813823          	sd	s0,16(sp)
    80001aa0:	00913423          	sd	s1,8(sp)
    80001aa4:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 100000; i++) {
    80001aa8:	00000493          	li	s1,0
    80001aac:	000187b7          	lui	a5,0x18
    80001ab0:	69f78793          	addi	a5,a5,1695 # 1869f <_entry-0x7ffe7961>
    80001ab4:	0297c263          	blt	a5,s1,80001ad8 <_Z1bPv+0x44>
        __putc('b');
    80001ab8:	06200513          	li	a0,98
    80001abc:	00002097          	auipc	ra,0x2
    80001ac0:	420080e7          	jalr	1056(ra) # 80003edc <__putc>
        __putc(' ');
    80001ac4:	02000513          	li	a0,32
    80001ac8:	00002097          	auipc	ra,0x2
    80001acc:	414080e7          	jalr	1044(ra) # 80003edc <__putc>
    for (int i = 0; i < 100000; i++) {
    80001ad0:	0014849b          	addiw	s1,s1,1
    80001ad4:	fd9ff06f          	j	80001aac <_Z1bPv+0x18>
    }
}
    80001ad8:	01813083          	ld	ra,24(sp)
    80001adc:	01013403          	ld	s0,16(sp)
    80001ae0:	00813483          	ld	s1,8(sp)
    80001ae4:	02010113          	addi	sp,sp,32
    80001ae8:	00008067          	ret

0000000080001aec <userMain>:

extern "C" void userMain() {
    80001aec:	fe010113          	addi	sp,sp,-32
    80001af0:	00113c23          	sd	ra,24(sp)
    80001af4:	00813823          	sd	s0,16(sp)
    80001af8:	02010413          	addi	s0,sp,32
    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    80001afc:	00000613          	li	a2,0
    80001b00:	00000597          	auipc	a1,0x0
    80001b04:	f3c58593          	addi	a1,a1,-196 # 80001a3c <_Z1aPv>
    80001b08:	fe840513          	addi	a0,s0,-24
    80001b0c:	fffff097          	auipc	ra,0xfffff
    80001b10:	6dc080e7          	jalr	1756(ra) # 800011e8 <thread_create>
    thread_create(&t2, &b, 0);
    80001b14:	00000613          	li	a2,0
    80001b18:	00000597          	auipc	a1,0x0
    80001b1c:	f7c58593          	addi	a1,a1,-132 # 80001a94 <_Z1bPv>
    80001b20:	fe040513          	addi	a0,s0,-32
    80001b24:	fffff097          	auipc	ra,0xfffff
    80001b28:	6c4080e7          	jalr	1732(ra) # 800011e8 <thread_create>

    __putc('m');
    80001b2c:	06d00513          	li	a0,109
    80001b30:	00002097          	auipc	ra,0x2
    80001b34:	3ac080e7          	jalr	940(ra) # 80003edc <__putc>
}
    80001b38:	01813083          	ld	ra,24(sp)
    80001b3c:	01013403          	ld	s0,16(sp)
    80001b40:	02010113          	addi	sp,sp,32
    80001b44:	00008067          	ret

0000000080001b48 <user_entry>:
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    80001b48:	ff010113          	addi	sp,sp,-16
    80001b4c:	00113423          	sd	ra,8(sp)
    80001b50:	00813023          	sd	s0,0(sp)
    80001b54:	01010413          	addi	s0,sp,16
    __putc('h');
    80001b58:	06800513          	li	a0,104
    80001b5c:	00002097          	auipc	ra,0x2
    80001b60:	380080e7          	jalr	896(ra) # 80003edc <__putc>
    __putc('i');
    80001b64:	06900513          	li	a0,105
    80001b68:	00002097          	auipc	ra,0x2
    80001b6c:	374080e7          	jalr	884(ra) # 80003edc <__putc>
    __putc('\n');
    80001b70:	00a00513          	li	a0,10
    80001b74:	00002097          	auipc	ra,0x2
    80001b78:	368080e7          	jalr	872(ra) # 80003edc <__putc>

    userMain();
    80001b7c:	00000097          	auipc	ra,0x0
    80001b80:	f70080e7          	jalr	-144(ra) # 80001aec <userMain>
}
    80001b84:	00813083          	ld	ra,8(sp)
    80001b88:	00013403          	ld	s0,0(sp)
    80001b8c:	01010113          	addi	sp,sp,16
    80001b90:	00008067          	ret

0000000080001b94 <main>:

extern "C" void main() {
    80001b94:	fd010113          	addi	sp,sp,-48
    80001b98:	02113423          	sd	ra,40(sp)
    80001b9c:	02813023          	sd	s0,32(sp)
    80001ba0:	00913c23          	sd	s1,24(sp)
    80001ba4:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    80001ba8:	00000097          	auipc	ra,0x0
    80001bac:	9d0080e7          	jalr	-1584(ra) # 80001578 <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    80001bb0:	00003297          	auipc	t0,0x3
    80001bb4:	ca02b283          	ld	t0,-864(t0) # 80004850 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    80001bb8:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    80001bbc:	00000097          	auipc	ra,0x0
    80001bc0:	b70080e7          	jalr	-1168(ra) # 8000172c <_ZN15MemoryAllocator13allocateStackEv>
    80001bc4:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    80001bc8:	00048693          	mv	a3,s1
    80001bcc:	00000613          	li	a2,0
    80001bd0:	00000597          	auipc	a1,0x0
    80001bd4:	f7858593          	addi	a1,a1,-136 # 80001b48 <user_entry>
    80001bd8:	fd840513          	addi	a0,s0,-40
    80001bdc:	fffff097          	auipc	ra,0xfffff
    80001be0:	7c8080e7          	jalr	1992(ra) # 800013a4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80001be4:	fe0512e3          	bnez	a0,80001bc8 <main+0x34>

    // poziv za promenu konteksta
    thread_dispatch();
    80001be8:	fffff097          	auipc	ra,0xfffff
    80001bec:	6c4080e7          	jalr	1732(ra) # 800012ac <thread_dispatch>
    80001bf0:	02813083          	ld	ra,40(sp)
    80001bf4:	02013403          	ld	s0,32(sp)
    80001bf8:	01813483          	ld	s1,24(sp)
    80001bfc:	03010113          	addi	sp,sp,48
    80001c00:	00008067          	ret

0000000080001c04 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    80001c04:	ff010113          	addi	sp,sp,-16
    80001c08:	00813423          	sd	s0,8(sp)
    80001c0c:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    80001c10:	00003797          	auipc	a5,0x3
    80001c14:	c587b783          	ld	a5,-936(a5) # 80004868 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c18:	0007b783          	ld	a5,0(a5)
    80001c1c:	00078a63          	beqz	a5,80001c30 <get_sp+0x2c>
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    uint64 getSp() { return sp; }
    void setSp(uint64 new_sp) {sp = new_sp; }

    80001c20:	0007b503          	ld	a0,0(a5)
    else return Scheduler::bootSp;
}
    80001c24:	00813403          	ld	s0,8(sp)
    80001c28:	01010113          	addi	sp,sp,16
    80001c2c:	00008067          	ret
    else return Scheduler::bootSp;
    80001c30:	00003797          	auipc	a5,0x3
    80001c34:	c107b783          	ld	a5,-1008(a5) # 80004840 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001c38:	0007b503          	ld	a0,0(a5)
    80001c3c:	fe9ff06f          	j	80001c24 <get_sp+0x20>

0000000080001c40 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    80001c40:	ff010113          	addi	sp,sp,-16
    80001c44:	00813423          	sd	s0,8(sp)
    80001c48:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    80001c4c:	00003797          	auipc	a5,0x3
    80001c50:	c1c7b783          	ld	a5,-996(a5) # 80004868 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c54:	0007b783          	ld	a5,0(a5)
    80001c58:	00078a63          	beqz	a5,80001c6c <set_sp+0x2c>
    static KThread* running;
    80001c5c:	00a7b023          	sd	a0,0(a5)
    else Scheduler::bootSp = new_sp;
}
    80001c60:	00813403          	ld	s0,8(sp)
    80001c64:	01010113          	addi	sp,sp,16
    80001c68:	00008067          	ret
    else Scheduler::bootSp = new_sp;
    80001c6c:	00003797          	auipc	a5,0x3
    80001c70:	bd47b783          	ld	a5,-1068(a5) # 80004840 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001c74:	00a7b023          	sd	a0,0(a5)
}
    80001c78:	fe9ff06f          	j	80001c60 <set_sp+0x20>

0000000080001c7c <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    80001c7c:	fe010113          	addi	sp,sp,-32
    80001c80:	00113c23          	sd	ra,24(sp)
    80001c84:	00813823          	sd	s0,16(sp)
    80001c88:	00913423          	sd	s1,8(sp)
    80001c8c:	01213023          	sd	s2,0(sp)
    80001c90:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80001c94:	00053783          	ld	a5,0(a0)
    80001c98:	fff00493          	li	s1,-1
    80001c9c:	0014d493          	srli	s1,s1,0x1
    80001ca0:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    80001ca4:	1007c663          	bltz	a5,80001db0 <trap_dispatch+0x134>
    80001ca8:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    80001cac:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    80001cb0:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    80001cb4:	00000097          	auipc	ra,0x0
    80001cb8:	f50080e7          	jalr	-176(ra) # 80001c04 <get_sp>
    80001cbc:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    80001cc0:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    80001cc4:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    80001cc8:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    80001ccc:	00700793          	li	a5,7
    80001cd0:	00f48c63          	beq	s1,a5,80001ce8 <trap_dispatch+0x6c>
    80001cd4:	0297e263          	bltu	a5,s1,80001cf8 <trap_dispatch+0x7c>
    80001cd8:	00200793          	li	a5,2
    80001cdc:	0af48a63          	beq	s1,a5,80001d90 <trap_dispatch+0x114>
    80001ce0:	00500793          	li	a5,5
    80001ce4:	0af49e63          	bne	s1,a5,80001da0 <trap_dispatch+0x124>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80001ce8:	06e00513          	li	a0,110
    80001cec:	00002097          	auipc	ra,0x2
    80001cf0:	1f0080e7          	jalr	496(ra) # 80003edc <__putc>
                break;
    80001cf4:	0cc0006f          	j	80001dc0 <trap_dispatch+0x144>
        switch (cause) {
    80001cf8:	ff848493          	addi	s1,s1,-8
    80001cfc:	00100793          	li	a5,1
    80001d00:	0a97e063          	bltu	a5,s1,80001da0 <trap_dispatch+0x124>
                switch (tf->a0) {
    80001d04:	00893783          	ld	a5,8(s2)
    80001d08:	01300713          	li	a4,19
    80001d0c:	0af76a63          	bltu	a4,a5,80001dc0 <trap_dispatch+0x144>
    80001d10:	00279793          	slli	a5,a5,0x2
    80001d14:	00002717          	auipc	a4,0x2
    80001d18:	31470713          	addi	a4,a4,788 # 80004028 <CONSOLE_STATUS+0x18>
    80001d1c:	00e787b3          	add	a5,a5,a4
    80001d20:	0007a783          	lw	a5,0(a5)
    80001d24:	00e787b3          	add	a5,a5,a4
    80001d28:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    80001d2c:	01093503          	ld	a0,16(s2)
    80001d30:	00000097          	auipc	ra,0x0
    80001d34:	8cc080e7          	jalr	-1844(ra) # 800015fc <_ZN15MemoryAllocator8memAllocEm>
    80001d38:	00a93423          	sd	a0,8(s2)
                        break;
    80001d3c:	0840006f          	j	80001dc0 <trap_dispatch+0x144>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    80001d40:	01093503          	ld	a0,16(s2)
    80001d44:	00000097          	auipc	ra,0x0
    80001d48:	a2c080e7          	jalr	-1492(ra) # 80001770 <_ZN15MemoryAllocator7memFreeEPv>
    80001d4c:	00a93423          	sd	a0,8(s2)
                        break;
    80001d50:	0700006f          	j	80001dc0 <trap_dispatch+0x144>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, (void*)tf->a4);
    80001d54:	02893683          	ld	a3,40(s2)
    80001d58:	02093603          	ld	a2,32(s2)
    80001d5c:	01893583          	ld	a1,24(s2)
    80001d60:	01093503          	ld	a0,16(s2)
    80001d64:	fffff097          	auipc	ra,0xfffff
    80001d68:	640080e7          	jalr	1600(ra) # 800013a4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80001d6c:	00a93423          	sd	a0,8(s2)
                        break;
    80001d70:	0500006f          	j	80001dc0 <trap_dispatch+0x144>
                        tf->a0 = KThread::threadExit();
    80001d74:	fffff097          	auipc	ra,0xfffff
    80001d78:	5b4080e7          	jalr	1460(ra) # 80001328 <_ZN7KThread10threadExitEv>
    80001d7c:	00a93423          	sd	a0,8(s2)
                        break;
    80001d80:	0400006f          	j	80001dc0 <trap_dispatch+0x144>
                        Scheduler::yield();
    80001d84:	fffff097          	auipc	ra,0xfffff
    80001d88:	77c080e7          	jalr	1916(ra) # 80001500 <_ZN9Scheduler5yieldEv>
                        break;
    80001d8c:	0340006f          	j	80001dc0 <trap_dispatch+0x144>
                __putc('f');
    80001d90:	06600513          	li	a0,102
    80001d94:	00002097          	auipc	ra,0x2
    80001d98:	148080e7          	jalr	328(ra) # 80003edc <__putc>
                break;
    80001d9c:	0240006f          	j	80001dc0 <trap_dispatch+0x144>
            default:
                __putc('d');
    80001da0:	06400513          	li	a0,100
    80001da4:	00002097          	auipc	ra,0x2
    80001da8:	138080e7          	jalr	312(ra) # 80003edc <__putc>
    80001dac:	0140006f          	j	80001dc0 <trap_dispatch+0x144>
        }
    } else {
        if (cause == 1) {
    80001db0:	00100793          	li	a5,1
    80001db4:	02f48263          	beq	s1,a5,80001dd8 <trap_dispatch+0x15c>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
        }
        if (cause == 9) {
    80001db8:	00900793          	li	a5,9
    80001dbc:	04f48463          	beq	s1,a5,80001e04 <trap_dispatch+0x188>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    80001dc0:	01813083          	ld	ra,24(sp)
    80001dc4:	01013403          	ld	s0,16(sp)
    80001dc8:	00813483          	ld	s1,8(sp)
    80001dcc:	00013903          	ld	s2,0(sp)
    80001dd0:	02010113          	addi	sp,sp,32
    80001dd4:	00008067          	ret
            asm volatile("li t0, 0x2");
    80001dd8:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    80001ddc:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    80001de0:	00003717          	auipc	a4,0x3
    80001de4:	a8073703          	ld	a4,-1408(a4) # 80004860 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001de8:	00073783          	ld	a5,0(a4)
    80001dec:	fff78793          	addi	a5,a5,-1
    80001df0:	00f73023          	sd	a5,0(a4)
    80001df4:	fc0792e3          	bnez	a5,80001db8 <trap_dispatch+0x13c>
    80001df8:	fffff097          	auipc	ra,0xfffff
    80001dfc:	708080e7          	jalr	1800(ra) # 80001500 <_ZN9Scheduler5yieldEv>
    80001e00:	fb9ff06f          	j	80001db8 <trap_dispatch+0x13c>
            asm volatile("li t0, 0x200");
    80001e04:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    80001e08:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    80001e0c:	00001097          	auipc	ra,0x1
    80001e10:	868080e7          	jalr	-1944(ra) # 80002674 <plic_claim>
            plic_complete(id);
    80001e14:	00001097          	auipc	ra,0x1
    80001e18:	898080e7          	jalr	-1896(ra) # 800026ac <plic_complete>
    80001e1c:	fa5ff06f          	j	80001dc0 <trap_dispatch+0x144>

0000000080001e20 <start>:
    80001e20:	ff010113          	addi	sp,sp,-16
    80001e24:	00813423          	sd	s0,8(sp)
    80001e28:	01010413          	addi	s0,sp,16
    80001e2c:	300027f3          	csrr	a5,mstatus
    80001e30:	ffffe737          	lui	a4,0xffffe
    80001e34:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff8cbf>
    80001e38:	00e7f7b3          	and	a5,a5,a4
    80001e3c:	00001737          	lui	a4,0x1
    80001e40:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001e44:	00e7e7b3          	or	a5,a5,a4
    80001e48:	30079073          	csrw	mstatus,a5
    80001e4c:	00000797          	auipc	a5,0x0
    80001e50:	16078793          	addi	a5,a5,352 # 80001fac <system_main>
    80001e54:	34179073          	csrw	mepc,a5
    80001e58:	00000793          	li	a5,0
    80001e5c:	18079073          	csrw	satp,a5
    80001e60:	000107b7          	lui	a5,0x10
    80001e64:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001e68:	30279073          	csrw	medeleg,a5
    80001e6c:	30379073          	csrw	mideleg,a5
    80001e70:	104027f3          	csrr	a5,sie
    80001e74:	2227e793          	ori	a5,a5,546
    80001e78:	10479073          	csrw	sie,a5
    80001e7c:	fff00793          	li	a5,-1
    80001e80:	00a7d793          	srli	a5,a5,0xa
    80001e84:	3b079073          	csrw	pmpaddr0,a5
    80001e88:	00f00793          	li	a5,15
    80001e8c:	3a079073          	csrw	pmpcfg0,a5
    80001e90:	f14027f3          	csrr	a5,mhartid
    80001e94:	0200c737          	lui	a4,0x200c
    80001e98:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001e9c:	0007869b          	sext.w	a3,a5
    80001ea0:	00269713          	slli	a4,a3,0x2
    80001ea4:	000f4637          	lui	a2,0xf4
    80001ea8:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001eac:	00d70733          	add	a4,a4,a3
    80001eb0:	0037979b          	slliw	a5,a5,0x3
    80001eb4:	020046b7          	lui	a3,0x2004
    80001eb8:	00d787b3          	add	a5,a5,a3
    80001ebc:	00c585b3          	add	a1,a1,a2
    80001ec0:	00371693          	slli	a3,a4,0x3
    80001ec4:	00003717          	auipc	a4,0x3
    80001ec8:	a2c70713          	addi	a4,a4,-1492 # 800048f0 <timer_scratch>
    80001ecc:	00b7b023          	sd	a1,0(a5)
    80001ed0:	00d70733          	add	a4,a4,a3
    80001ed4:	00f73c23          	sd	a5,24(a4)
    80001ed8:	02c73023          	sd	a2,32(a4)
    80001edc:	34071073          	csrw	mscratch,a4
    80001ee0:	00000797          	auipc	a5,0x0
    80001ee4:	6e078793          	addi	a5,a5,1760 # 800025c0 <timervec>
    80001ee8:	30579073          	csrw	mtvec,a5
    80001eec:	300027f3          	csrr	a5,mstatus
    80001ef0:	0087e793          	ori	a5,a5,8
    80001ef4:	30079073          	csrw	mstatus,a5
    80001ef8:	304027f3          	csrr	a5,mie
    80001efc:	0807e793          	ori	a5,a5,128
    80001f00:	30479073          	csrw	mie,a5
    80001f04:	f14027f3          	csrr	a5,mhartid
    80001f08:	0007879b          	sext.w	a5,a5
    80001f0c:	00078213          	mv	tp,a5
    80001f10:	30200073          	mret
    80001f14:	00813403          	ld	s0,8(sp)
    80001f18:	01010113          	addi	sp,sp,16
    80001f1c:	00008067          	ret

0000000080001f20 <timerinit>:
    80001f20:	ff010113          	addi	sp,sp,-16
    80001f24:	00813423          	sd	s0,8(sp)
    80001f28:	01010413          	addi	s0,sp,16
    80001f2c:	f14027f3          	csrr	a5,mhartid
    80001f30:	0200c737          	lui	a4,0x200c
    80001f34:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001f38:	0007869b          	sext.w	a3,a5
    80001f3c:	00269713          	slli	a4,a3,0x2
    80001f40:	000f4637          	lui	a2,0xf4
    80001f44:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001f48:	00d70733          	add	a4,a4,a3
    80001f4c:	0037979b          	slliw	a5,a5,0x3
    80001f50:	020046b7          	lui	a3,0x2004
    80001f54:	00d787b3          	add	a5,a5,a3
    80001f58:	00c585b3          	add	a1,a1,a2
    80001f5c:	00371693          	slli	a3,a4,0x3
    80001f60:	00003717          	auipc	a4,0x3
    80001f64:	99070713          	addi	a4,a4,-1648 # 800048f0 <timer_scratch>
    80001f68:	00b7b023          	sd	a1,0(a5)
    80001f6c:	00d70733          	add	a4,a4,a3
    80001f70:	00f73c23          	sd	a5,24(a4)
    80001f74:	02c73023          	sd	a2,32(a4)
    80001f78:	34071073          	csrw	mscratch,a4
    80001f7c:	00000797          	auipc	a5,0x0
    80001f80:	64478793          	addi	a5,a5,1604 # 800025c0 <timervec>
    80001f84:	30579073          	csrw	mtvec,a5
    80001f88:	300027f3          	csrr	a5,mstatus
    80001f8c:	0087e793          	ori	a5,a5,8
    80001f90:	30079073          	csrw	mstatus,a5
    80001f94:	304027f3          	csrr	a5,mie
    80001f98:	0807e793          	ori	a5,a5,128
    80001f9c:	30479073          	csrw	mie,a5
    80001fa0:	00813403          	ld	s0,8(sp)
    80001fa4:	01010113          	addi	sp,sp,16
    80001fa8:	00008067          	ret

0000000080001fac <system_main>:
    80001fac:	fe010113          	addi	sp,sp,-32
    80001fb0:	00813823          	sd	s0,16(sp)
    80001fb4:	00913423          	sd	s1,8(sp)
    80001fb8:	00113c23          	sd	ra,24(sp)
    80001fbc:	02010413          	addi	s0,sp,32
    80001fc0:	00000097          	auipc	ra,0x0
    80001fc4:	0c4080e7          	jalr	196(ra) # 80002084 <cpuid>
    80001fc8:	00003497          	auipc	s1,0x3
    80001fcc:	8b848493          	addi	s1,s1,-1864 # 80004880 <started>
    80001fd0:	02050263          	beqz	a0,80001ff4 <system_main+0x48>
    80001fd4:	0004a783          	lw	a5,0(s1)
    80001fd8:	0007879b          	sext.w	a5,a5
    80001fdc:	fe078ce3          	beqz	a5,80001fd4 <system_main+0x28>
    80001fe0:	0ff0000f          	fence
    80001fe4:	00002517          	auipc	a0,0x2
    80001fe8:	0c450513          	addi	a0,a0,196 # 800040a8 <CONSOLE_STATUS+0x98>
    80001fec:	00001097          	auipc	ra,0x1
    80001ff0:	a70080e7          	jalr	-1424(ra) # 80002a5c <panic>
    80001ff4:	00001097          	auipc	ra,0x1
    80001ff8:	9c4080e7          	jalr	-1596(ra) # 800029b8 <consoleinit>
    80001ffc:	00001097          	auipc	ra,0x1
    80002000:	150080e7          	jalr	336(ra) # 8000314c <printfinit>
    80002004:	00002517          	auipc	a0,0x2
    80002008:	18450513          	addi	a0,a0,388 # 80004188 <CONSOLE_STATUS+0x178>
    8000200c:	00001097          	auipc	ra,0x1
    80002010:	aac080e7          	jalr	-1364(ra) # 80002ab8 <__printf>
    80002014:	00002517          	auipc	a0,0x2
    80002018:	06450513          	addi	a0,a0,100 # 80004078 <CONSOLE_STATUS+0x68>
    8000201c:	00001097          	auipc	ra,0x1
    80002020:	a9c080e7          	jalr	-1380(ra) # 80002ab8 <__printf>
    80002024:	00002517          	auipc	a0,0x2
    80002028:	16450513          	addi	a0,a0,356 # 80004188 <CONSOLE_STATUS+0x178>
    8000202c:	00001097          	auipc	ra,0x1
    80002030:	a8c080e7          	jalr	-1396(ra) # 80002ab8 <__printf>
    80002034:	00001097          	auipc	ra,0x1
    80002038:	4a4080e7          	jalr	1188(ra) # 800034d8 <kinit>
    8000203c:	00000097          	auipc	ra,0x0
    80002040:	148080e7          	jalr	328(ra) # 80002184 <trapinit>
    80002044:	00000097          	auipc	ra,0x0
    80002048:	16c080e7          	jalr	364(ra) # 800021b0 <trapinithart>
    8000204c:	00000097          	auipc	ra,0x0
    80002050:	5b4080e7          	jalr	1460(ra) # 80002600 <plicinit>
    80002054:	00000097          	auipc	ra,0x0
    80002058:	5d4080e7          	jalr	1492(ra) # 80002628 <plicinithart>
    8000205c:	00000097          	auipc	ra,0x0
    80002060:	078080e7          	jalr	120(ra) # 800020d4 <userinit>
    80002064:	0ff0000f          	fence
    80002068:	00100793          	li	a5,1
    8000206c:	00002517          	auipc	a0,0x2
    80002070:	02450513          	addi	a0,a0,36 # 80004090 <CONSOLE_STATUS+0x80>
    80002074:	00f4a023          	sw	a5,0(s1)
    80002078:	00001097          	auipc	ra,0x1
    8000207c:	a40080e7          	jalr	-1472(ra) # 80002ab8 <__printf>
    80002080:	0000006f          	j	80002080 <system_main+0xd4>

0000000080002084 <cpuid>:
    80002084:	ff010113          	addi	sp,sp,-16
    80002088:	00813423          	sd	s0,8(sp)
    8000208c:	01010413          	addi	s0,sp,16
    80002090:	00020513          	mv	a0,tp
    80002094:	00813403          	ld	s0,8(sp)
    80002098:	0005051b          	sext.w	a0,a0
    8000209c:	01010113          	addi	sp,sp,16
    800020a0:	00008067          	ret

00000000800020a4 <mycpu>:
    800020a4:	ff010113          	addi	sp,sp,-16
    800020a8:	00813423          	sd	s0,8(sp)
    800020ac:	01010413          	addi	s0,sp,16
    800020b0:	00020793          	mv	a5,tp
    800020b4:	00813403          	ld	s0,8(sp)
    800020b8:	0007879b          	sext.w	a5,a5
    800020bc:	00779793          	slli	a5,a5,0x7
    800020c0:	00004517          	auipc	a0,0x4
    800020c4:	86050513          	addi	a0,a0,-1952 # 80005920 <cpus>
    800020c8:	00f50533          	add	a0,a0,a5
    800020cc:	01010113          	addi	sp,sp,16
    800020d0:	00008067          	ret

00000000800020d4 <userinit>:
    800020d4:	ff010113          	addi	sp,sp,-16
    800020d8:	00813423          	sd	s0,8(sp)
    800020dc:	01010413          	addi	s0,sp,16
    800020e0:	00813403          	ld	s0,8(sp)
    800020e4:	01010113          	addi	sp,sp,16
    800020e8:	00000317          	auipc	t1,0x0
    800020ec:	aac30067          	jr	-1364(t1) # 80001b94 <main>

00000000800020f0 <either_copyout>:
    800020f0:	ff010113          	addi	sp,sp,-16
    800020f4:	00813023          	sd	s0,0(sp)
    800020f8:	00113423          	sd	ra,8(sp)
    800020fc:	01010413          	addi	s0,sp,16
    80002100:	02051663          	bnez	a0,8000212c <either_copyout+0x3c>
    80002104:	00058513          	mv	a0,a1
    80002108:	00060593          	mv	a1,a2
    8000210c:	0006861b          	sext.w	a2,a3
    80002110:	00002097          	auipc	ra,0x2
    80002114:	c54080e7          	jalr	-940(ra) # 80003d64 <__memmove>
    80002118:	00813083          	ld	ra,8(sp)
    8000211c:	00013403          	ld	s0,0(sp)
    80002120:	00000513          	li	a0,0
    80002124:	01010113          	addi	sp,sp,16
    80002128:	00008067          	ret
    8000212c:	00002517          	auipc	a0,0x2
    80002130:	fa450513          	addi	a0,a0,-92 # 800040d0 <CONSOLE_STATUS+0xc0>
    80002134:	00001097          	auipc	ra,0x1
    80002138:	928080e7          	jalr	-1752(ra) # 80002a5c <panic>

000000008000213c <either_copyin>:
    8000213c:	ff010113          	addi	sp,sp,-16
    80002140:	00813023          	sd	s0,0(sp)
    80002144:	00113423          	sd	ra,8(sp)
    80002148:	01010413          	addi	s0,sp,16
    8000214c:	02059463          	bnez	a1,80002174 <either_copyin+0x38>
    80002150:	00060593          	mv	a1,a2
    80002154:	0006861b          	sext.w	a2,a3
    80002158:	00002097          	auipc	ra,0x2
    8000215c:	c0c080e7          	jalr	-1012(ra) # 80003d64 <__memmove>
    80002160:	00813083          	ld	ra,8(sp)
    80002164:	00013403          	ld	s0,0(sp)
    80002168:	00000513          	li	a0,0
    8000216c:	01010113          	addi	sp,sp,16
    80002170:	00008067          	ret
    80002174:	00002517          	auipc	a0,0x2
    80002178:	f8450513          	addi	a0,a0,-124 # 800040f8 <CONSOLE_STATUS+0xe8>
    8000217c:	00001097          	auipc	ra,0x1
    80002180:	8e0080e7          	jalr	-1824(ra) # 80002a5c <panic>

0000000080002184 <trapinit>:
    80002184:	ff010113          	addi	sp,sp,-16
    80002188:	00813423          	sd	s0,8(sp)
    8000218c:	01010413          	addi	s0,sp,16
    80002190:	00813403          	ld	s0,8(sp)
    80002194:	00002597          	auipc	a1,0x2
    80002198:	f8c58593          	addi	a1,a1,-116 # 80004120 <CONSOLE_STATUS+0x110>
    8000219c:	00004517          	auipc	a0,0x4
    800021a0:	80450513          	addi	a0,a0,-2044 # 800059a0 <tickslock>
    800021a4:	01010113          	addi	sp,sp,16
    800021a8:	00001317          	auipc	t1,0x1
    800021ac:	5c030067          	jr	1472(t1) # 80003768 <initlock>

00000000800021b0 <trapinithart>:
    800021b0:	ff010113          	addi	sp,sp,-16
    800021b4:	00813423          	sd	s0,8(sp)
    800021b8:	01010413          	addi	s0,sp,16
    800021bc:	00000797          	auipc	a5,0x0
    800021c0:	2f478793          	addi	a5,a5,756 # 800024b0 <kernelvec>
    800021c4:	10579073          	csrw	stvec,a5
    800021c8:	00813403          	ld	s0,8(sp)
    800021cc:	01010113          	addi	sp,sp,16
    800021d0:	00008067          	ret

00000000800021d4 <usertrap>:
    800021d4:	ff010113          	addi	sp,sp,-16
    800021d8:	00813423          	sd	s0,8(sp)
    800021dc:	01010413          	addi	s0,sp,16
    800021e0:	00813403          	ld	s0,8(sp)
    800021e4:	01010113          	addi	sp,sp,16
    800021e8:	00008067          	ret

00000000800021ec <usertrapret>:
    800021ec:	ff010113          	addi	sp,sp,-16
    800021f0:	00813423          	sd	s0,8(sp)
    800021f4:	01010413          	addi	s0,sp,16
    800021f8:	00813403          	ld	s0,8(sp)
    800021fc:	01010113          	addi	sp,sp,16
    80002200:	00008067          	ret

0000000080002204 <kerneltrap>:
    80002204:	fe010113          	addi	sp,sp,-32
    80002208:	00813823          	sd	s0,16(sp)
    8000220c:	00113c23          	sd	ra,24(sp)
    80002210:	00913423          	sd	s1,8(sp)
    80002214:	02010413          	addi	s0,sp,32
    80002218:	142025f3          	csrr	a1,scause
    8000221c:	100027f3          	csrr	a5,sstatus
    80002220:	0027f793          	andi	a5,a5,2
    80002224:	10079c63          	bnez	a5,8000233c <kerneltrap+0x138>
    80002228:	142027f3          	csrr	a5,scause
    8000222c:	0207ce63          	bltz	a5,80002268 <kerneltrap+0x64>
    80002230:	00002517          	auipc	a0,0x2
    80002234:	f3850513          	addi	a0,a0,-200 # 80004168 <CONSOLE_STATUS+0x158>
    80002238:	00001097          	auipc	ra,0x1
    8000223c:	880080e7          	jalr	-1920(ra) # 80002ab8 <__printf>
    80002240:	141025f3          	csrr	a1,sepc
    80002244:	14302673          	csrr	a2,stval
    80002248:	00002517          	auipc	a0,0x2
    8000224c:	f3050513          	addi	a0,a0,-208 # 80004178 <CONSOLE_STATUS+0x168>
    80002250:	00001097          	auipc	ra,0x1
    80002254:	868080e7          	jalr	-1944(ra) # 80002ab8 <__printf>
    80002258:	00002517          	auipc	a0,0x2
    8000225c:	f3850513          	addi	a0,a0,-200 # 80004190 <CONSOLE_STATUS+0x180>
    80002260:	00000097          	auipc	ra,0x0
    80002264:	7fc080e7          	jalr	2044(ra) # 80002a5c <panic>
    80002268:	0ff7f713          	andi	a4,a5,255
    8000226c:	00900693          	li	a3,9
    80002270:	04d70063          	beq	a4,a3,800022b0 <kerneltrap+0xac>
    80002274:	fff00713          	li	a4,-1
    80002278:	03f71713          	slli	a4,a4,0x3f
    8000227c:	00170713          	addi	a4,a4,1
    80002280:	fae798e3          	bne	a5,a4,80002230 <kerneltrap+0x2c>
    80002284:	00000097          	auipc	ra,0x0
    80002288:	e00080e7          	jalr	-512(ra) # 80002084 <cpuid>
    8000228c:	06050663          	beqz	a0,800022f8 <kerneltrap+0xf4>
    80002290:	144027f3          	csrr	a5,sip
    80002294:	ffd7f793          	andi	a5,a5,-3
    80002298:	14479073          	csrw	sip,a5
    8000229c:	01813083          	ld	ra,24(sp)
    800022a0:	01013403          	ld	s0,16(sp)
    800022a4:	00813483          	ld	s1,8(sp)
    800022a8:	02010113          	addi	sp,sp,32
    800022ac:	00008067          	ret
    800022b0:	00000097          	auipc	ra,0x0
    800022b4:	3c4080e7          	jalr	964(ra) # 80002674 <plic_claim>
    800022b8:	00a00793          	li	a5,10
    800022bc:	00050493          	mv	s1,a0
    800022c0:	06f50863          	beq	a0,a5,80002330 <kerneltrap+0x12c>
    800022c4:	fc050ce3          	beqz	a0,8000229c <kerneltrap+0x98>
    800022c8:	00050593          	mv	a1,a0
    800022cc:	00002517          	auipc	a0,0x2
    800022d0:	e7c50513          	addi	a0,a0,-388 # 80004148 <CONSOLE_STATUS+0x138>
    800022d4:	00000097          	auipc	ra,0x0
    800022d8:	7e4080e7          	jalr	2020(ra) # 80002ab8 <__printf>
    800022dc:	01013403          	ld	s0,16(sp)
    800022e0:	01813083          	ld	ra,24(sp)
    800022e4:	00048513          	mv	a0,s1
    800022e8:	00813483          	ld	s1,8(sp)
    800022ec:	02010113          	addi	sp,sp,32
    800022f0:	00000317          	auipc	t1,0x0
    800022f4:	3bc30067          	jr	956(t1) # 800026ac <plic_complete>
    800022f8:	00003517          	auipc	a0,0x3
    800022fc:	6a850513          	addi	a0,a0,1704 # 800059a0 <tickslock>
    80002300:	00001097          	auipc	ra,0x1
    80002304:	48c080e7          	jalr	1164(ra) # 8000378c <acquire>
    80002308:	00002717          	auipc	a4,0x2
    8000230c:	57c70713          	addi	a4,a4,1404 # 80004884 <ticks>
    80002310:	00072783          	lw	a5,0(a4)
    80002314:	00003517          	auipc	a0,0x3
    80002318:	68c50513          	addi	a0,a0,1676 # 800059a0 <tickslock>
    8000231c:	0017879b          	addiw	a5,a5,1
    80002320:	00f72023          	sw	a5,0(a4)
    80002324:	00001097          	auipc	ra,0x1
    80002328:	534080e7          	jalr	1332(ra) # 80003858 <release>
    8000232c:	f65ff06f          	j	80002290 <kerneltrap+0x8c>
    80002330:	00001097          	auipc	ra,0x1
    80002334:	090080e7          	jalr	144(ra) # 800033c0 <uartintr>
    80002338:	fa5ff06f          	j	800022dc <kerneltrap+0xd8>
    8000233c:	00002517          	auipc	a0,0x2
    80002340:	dec50513          	addi	a0,a0,-532 # 80004128 <CONSOLE_STATUS+0x118>
    80002344:	00000097          	auipc	ra,0x0
    80002348:	718080e7          	jalr	1816(ra) # 80002a5c <panic>

000000008000234c <clockintr>:
    8000234c:	fe010113          	addi	sp,sp,-32
    80002350:	00813823          	sd	s0,16(sp)
    80002354:	00913423          	sd	s1,8(sp)
    80002358:	00113c23          	sd	ra,24(sp)
    8000235c:	02010413          	addi	s0,sp,32
    80002360:	00003497          	auipc	s1,0x3
    80002364:	64048493          	addi	s1,s1,1600 # 800059a0 <tickslock>
    80002368:	00048513          	mv	a0,s1
    8000236c:	00001097          	auipc	ra,0x1
    80002370:	420080e7          	jalr	1056(ra) # 8000378c <acquire>
    80002374:	00002717          	auipc	a4,0x2
    80002378:	51070713          	addi	a4,a4,1296 # 80004884 <ticks>
    8000237c:	00072783          	lw	a5,0(a4)
    80002380:	01013403          	ld	s0,16(sp)
    80002384:	01813083          	ld	ra,24(sp)
    80002388:	00048513          	mv	a0,s1
    8000238c:	0017879b          	addiw	a5,a5,1
    80002390:	00813483          	ld	s1,8(sp)
    80002394:	00f72023          	sw	a5,0(a4)
    80002398:	02010113          	addi	sp,sp,32
    8000239c:	00001317          	auipc	t1,0x1
    800023a0:	4bc30067          	jr	1212(t1) # 80003858 <release>

00000000800023a4 <devintr>:
    800023a4:	142027f3          	csrr	a5,scause
    800023a8:	00000513          	li	a0,0
    800023ac:	0007c463          	bltz	a5,800023b4 <devintr+0x10>
    800023b0:	00008067          	ret
    800023b4:	fe010113          	addi	sp,sp,-32
    800023b8:	00813823          	sd	s0,16(sp)
    800023bc:	00113c23          	sd	ra,24(sp)
    800023c0:	00913423          	sd	s1,8(sp)
    800023c4:	02010413          	addi	s0,sp,32
    800023c8:	0ff7f713          	andi	a4,a5,255
    800023cc:	00900693          	li	a3,9
    800023d0:	04d70c63          	beq	a4,a3,80002428 <devintr+0x84>
    800023d4:	fff00713          	li	a4,-1
    800023d8:	03f71713          	slli	a4,a4,0x3f
    800023dc:	00170713          	addi	a4,a4,1
    800023e0:	00e78c63          	beq	a5,a4,800023f8 <devintr+0x54>
    800023e4:	01813083          	ld	ra,24(sp)
    800023e8:	01013403          	ld	s0,16(sp)
    800023ec:	00813483          	ld	s1,8(sp)
    800023f0:	02010113          	addi	sp,sp,32
    800023f4:	00008067          	ret
    800023f8:	00000097          	auipc	ra,0x0
    800023fc:	c8c080e7          	jalr	-884(ra) # 80002084 <cpuid>
    80002400:	06050663          	beqz	a0,8000246c <devintr+0xc8>
    80002404:	144027f3          	csrr	a5,sip
    80002408:	ffd7f793          	andi	a5,a5,-3
    8000240c:	14479073          	csrw	sip,a5
    80002410:	01813083          	ld	ra,24(sp)
    80002414:	01013403          	ld	s0,16(sp)
    80002418:	00813483          	ld	s1,8(sp)
    8000241c:	00200513          	li	a0,2
    80002420:	02010113          	addi	sp,sp,32
    80002424:	00008067          	ret
    80002428:	00000097          	auipc	ra,0x0
    8000242c:	24c080e7          	jalr	588(ra) # 80002674 <plic_claim>
    80002430:	00a00793          	li	a5,10
    80002434:	00050493          	mv	s1,a0
    80002438:	06f50663          	beq	a0,a5,800024a4 <devintr+0x100>
    8000243c:	00100513          	li	a0,1
    80002440:	fa0482e3          	beqz	s1,800023e4 <devintr+0x40>
    80002444:	00048593          	mv	a1,s1
    80002448:	00002517          	auipc	a0,0x2
    8000244c:	d0050513          	addi	a0,a0,-768 # 80004148 <CONSOLE_STATUS+0x138>
    80002450:	00000097          	auipc	ra,0x0
    80002454:	668080e7          	jalr	1640(ra) # 80002ab8 <__printf>
    80002458:	00048513          	mv	a0,s1
    8000245c:	00000097          	auipc	ra,0x0
    80002460:	250080e7          	jalr	592(ra) # 800026ac <plic_complete>
    80002464:	00100513          	li	a0,1
    80002468:	f7dff06f          	j	800023e4 <devintr+0x40>
    8000246c:	00003517          	auipc	a0,0x3
    80002470:	53450513          	addi	a0,a0,1332 # 800059a0 <tickslock>
    80002474:	00001097          	auipc	ra,0x1
    80002478:	318080e7          	jalr	792(ra) # 8000378c <acquire>
    8000247c:	00002717          	auipc	a4,0x2
    80002480:	40870713          	addi	a4,a4,1032 # 80004884 <ticks>
    80002484:	00072783          	lw	a5,0(a4)
    80002488:	00003517          	auipc	a0,0x3
    8000248c:	51850513          	addi	a0,a0,1304 # 800059a0 <tickslock>
    80002490:	0017879b          	addiw	a5,a5,1
    80002494:	00f72023          	sw	a5,0(a4)
    80002498:	00001097          	auipc	ra,0x1
    8000249c:	3c0080e7          	jalr	960(ra) # 80003858 <release>
    800024a0:	f65ff06f          	j	80002404 <devintr+0x60>
    800024a4:	00001097          	auipc	ra,0x1
    800024a8:	f1c080e7          	jalr	-228(ra) # 800033c0 <uartintr>
    800024ac:	fadff06f          	j	80002458 <devintr+0xb4>

00000000800024b0 <kernelvec>:
    800024b0:	f0010113          	addi	sp,sp,-256
    800024b4:	00113023          	sd	ra,0(sp)
    800024b8:	00213423          	sd	sp,8(sp)
    800024bc:	00313823          	sd	gp,16(sp)
    800024c0:	00413c23          	sd	tp,24(sp)
    800024c4:	02513023          	sd	t0,32(sp)
    800024c8:	02613423          	sd	t1,40(sp)
    800024cc:	02713823          	sd	t2,48(sp)
    800024d0:	02813c23          	sd	s0,56(sp)
    800024d4:	04913023          	sd	s1,64(sp)
    800024d8:	04a13423          	sd	a0,72(sp)
    800024dc:	04b13823          	sd	a1,80(sp)
    800024e0:	04c13c23          	sd	a2,88(sp)
    800024e4:	06d13023          	sd	a3,96(sp)
    800024e8:	06e13423          	sd	a4,104(sp)
    800024ec:	06f13823          	sd	a5,112(sp)
    800024f0:	07013c23          	sd	a6,120(sp)
    800024f4:	09113023          	sd	a7,128(sp)
    800024f8:	09213423          	sd	s2,136(sp)
    800024fc:	09313823          	sd	s3,144(sp)
    80002500:	09413c23          	sd	s4,152(sp)
    80002504:	0b513023          	sd	s5,160(sp)
    80002508:	0b613423          	sd	s6,168(sp)
    8000250c:	0b713823          	sd	s7,176(sp)
    80002510:	0b813c23          	sd	s8,184(sp)
    80002514:	0d913023          	sd	s9,192(sp)
    80002518:	0da13423          	sd	s10,200(sp)
    8000251c:	0db13823          	sd	s11,208(sp)
    80002520:	0dc13c23          	sd	t3,216(sp)
    80002524:	0fd13023          	sd	t4,224(sp)
    80002528:	0fe13423          	sd	t5,232(sp)
    8000252c:	0ff13823          	sd	t6,240(sp)
    80002530:	cd5ff0ef          	jal	ra,80002204 <kerneltrap>
    80002534:	00013083          	ld	ra,0(sp)
    80002538:	00813103          	ld	sp,8(sp)
    8000253c:	01013183          	ld	gp,16(sp)
    80002540:	02013283          	ld	t0,32(sp)
    80002544:	02813303          	ld	t1,40(sp)
    80002548:	03013383          	ld	t2,48(sp)
    8000254c:	03813403          	ld	s0,56(sp)
    80002550:	04013483          	ld	s1,64(sp)
    80002554:	04813503          	ld	a0,72(sp)
    80002558:	05013583          	ld	a1,80(sp)
    8000255c:	05813603          	ld	a2,88(sp)
    80002560:	06013683          	ld	a3,96(sp)
    80002564:	06813703          	ld	a4,104(sp)
    80002568:	07013783          	ld	a5,112(sp)
    8000256c:	07813803          	ld	a6,120(sp)
    80002570:	08013883          	ld	a7,128(sp)
    80002574:	08813903          	ld	s2,136(sp)
    80002578:	09013983          	ld	s3,144(sp)
    8000257c:	09813a03          	ld	s4,152(sp)
    80002580:	0a013a83          	ld	s5,160(sp)
    80002584:	0a813b03          	ld	s6,168(sp)
    80002588:	0b013b83          	ld	s7,176(sp)
    8000258c:	0b813c03          	ld	s8,184(sp)
    80002590:	0c013c83          	ld	s9,192(sp)
    80002594:	0c813d03          	ld	s10,200(sp)
    80002598:	0d013d83          	ld	s11,208(sp)
    8000259c:	0d813e03          	ld	t3,216(sp)
    800025a0:	0e013e83          	ld	t4,224(sp)
    800025a4:	0e813f03          	ld	t5,232(sp)
    800025a8:	0f013f83          	ld	t6,240(sp)
    800025ac:	10010113          	addi	sp,sp,256
    800025b0:	10200073          	sret
    800025b4:	00000013          	nop
    800025b8:	00000013          	nop
    800025bc:	00000013          	nop

00000000800025c0 <timervec>:
    800025c0:	34051573          	csrrw	a0,mscratch,a0
    800025c4:	00b53023          	sd	a1,0(a0)
    800025c8:	00c53423          	sd	a2,8(a0)
    800025cc:	00d53823          	sd	a3,16(a0)
    800025d0:	01853583          	ld	a1,24(a0)
    800025d4:	02053603          	ld	a2,32(a0)
    800025d8:	0005b683          	ld	a3,0(a1)
    800025dc:	00c686b3          	add	a3,a3,a2
    800025e0:	00d5b023          	sd	a3,0(a1)
    800025e4:	00200593          	li	a1,2
    800025e8:	14459073          	csrw	sip,a1
    800025ec:	01053683          	ld	a3,16(a0)
    800025f0:	00853603          	ld	a2,8(a0)
    800025f4:	00053583          	ld	a1,0(a0)
    800025f8:	34051573          	csrrw	a0,mscratch,a0
    800025fc:	30200073          	mret

0000000080002600 <plicinit>:
    80002600:	ff010113          	addi	sp,sp,-16
    80002604:	00813423          	sd	s0,8(sp)
    80002608:	01010413          	addi	s0,sp,16
    8000260c:	00813403          	ld	s0,8(sp)
    80002610:	0c0007b7          	lui	a5,0xc000
    80002614:	00100713          	li	a4,1
    80002618:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000261c:	00e7a223          	sw	a4,4(a5)
    80002620:	01010113          	addi	sp,sp,16
    80002624:	00008067          	ret

0000000080002628 <plicinithart>:
    80002628:	ff010113          	addi	sp,sp,-16
    8000262c:	00813023          	sd	s0,0(sp)
    80002630:	00113423          	sd	ra,8(sp)
    80002634:	01010413          	addi	s0,sp,16
    80002638:	00000097          	auipc	ra,0x0
    8000263c:	a4c080e7          	jalr	-1460(ra) # 80002084 <cpuid>
    80002640:	0085171b          	slliw	a4,a0,0x8
    80002644:	0c0027b7          	lui	a5,0xc002
    80002648:	00e787b3          	add	a5,a5,a4
    8000264c:	40200713          	li	a4,1026
    80002650:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80002654:	00813083          	ld	ra,8(sp)
    80002658:	00013403          	ld	s0,0(sp)
    8000265c:	00d5151b          	slliw	a0,a0,0xd
    80002660:	0c2017b7          	lui	a5,0xc201
    80002664:	00a78533          	add	a0,a5,a0
    80002668:	00052023          	sw	zero,0(a0)
    8000266c:	01010113          	addi	sp,sp,16
    80002670:	00008067          	ret

0000000080002674 <plic_claim>:
    80002674:	ff010113          	addi	sp,sp,-16
    80002678:	00813023          	sd	s0,0(sp)
    8000267c:	00113423          	sd	ra,8(sp)
    80002680:	01010413          	addi	s0,sp,16
    80002684:	00000097          	auipc	ra,0x0
    80002688:	a00080e7          	jalr	-1536(ra) # 80002084 <cpuid>
    8000268c:	00813083          	ld	ra,8(sp)
    80002690:	00013403          	ld	s0,0(sp)
    80002694:	00d5151b          	slliw	a0,a0,0xd
    80002698:	0c2017b7          	lui	a5,0xc201
    8000269c:	00a78533          	add	a0,a5,a0
    800026a0:	00452503          	lw	a0,4(a0)
    800026a4:	01010113          	addi	sp,sp,16
    800026a8:	00008067          	ret

00000000800026ac <plic_complete>:
    800026ac:	fe010113          	addi	sp,sp,-32
    800026b0:	00813823          	sd	s0,16(sp)
    800026b4:	00913423          	sd	s1,8(sp)
    800026b8:	00113c23          	sd	ra,24(sp)
    800026bc:	02010413          	addi	s0,sp,32
    800026c0:	00050493          	mv	s1,a0
    800026c4:	00000097          	auipc	ra,0x0
    800026c8:	9c0080e7          	jalr	-1600(ra) # 80002084 <cpuid>
    800026cc:	01813083          	ld	ra,24(sp)
    800026d0:	01013403          	ld	s0,16(sp)
    800026d4:	00d5179b          	slliw	a5,a0,0xd
    800026d8:	0c201737          	lui	a4,0xc201
    800026dc:	00f707b3          	add	a5,a4,a5
    800026e0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800026e4:	00813483          	ld	s1,8(sp)
    800026e8:	02010113          	addi	sp,sp,32
    800026ec:	00008067          	ret

00000000800026f0 <consolewrite>:
    800026f0:	fb010113          	addi	sp,sp,-80
    800026f4:	04813023          	sd	s0,64(sp)
    800026f8:	04113423          	sd	ra,72(sp)
    800026fc:	02913c23          	sd	s1,56(sp)
    80002700:	03213823          	sd	s2,48(sp)
    80002704:	03313423          	sd	s3,40(sp)
    80002708:	03413023          	sd	s4,32(sp)
    8000270c:	01513c23          	sd	s5,24(sp)
    80002710:	05010413          	addi	s0,sp,80
    80002714:	06c05c63          	blez	a2,8000278c <consolewrite+0x9c>
    80002718:	00060993          	mv	s3,a2
    8000271c:	00050a13          	mv	s4,a0
    80002720:	00058493          	mv	s1,a1
    80002724:	00000913          	li	s2,0
    80002728:	fff00a93          	li	s5,-1
    8000272c:	01c0006f          	j	80002748 <consolewrite+0x58>
    80002730:	fbf44503          	lbu	a0,-65(s0)
    80002734:	0019091b          	addiw	s2,s2,1
    80002738:	00148493          	addi	s1,s1,1
    8000273c:	00001097          	auipc	ra,0x1
    80002740:	a9c080e7          	jalr	-1380(ra) # 800031d8 <uartputc>
    80002744:	03298063          	beq	s3,s2,80002764 <consolewrite+0x74>
    80002748:	00048613          	mv	a2,s1
    8000274c:	00100693          	li	a3,1
    80002750:	000a0593          	mv	a1,s4
    80002754:	fbf40513          	addi	a0,s0,-65
    80002758:	00000097          	auipc	ra,0x0
    8000275c:	9e4080e7          	jalr	-1564(ra) # 8000213c <either_copyin>
    80002760:	fd5518e3          	bne	a0,s5,80002730 <consolewrite+0x40>
    80002764:	04813083          	ld	ra,72(sp)
    80002768:	04013403          	ld	s0,64(sp)
    8000276c:	03813483          	ld	s1,56(sp)
    80002770:	02813983          	ld	s3,40(sp)
    80002774:	02013a03          	ld	s4,32(sp)
    80002778:	01813a83          	ld	s5,24(sp)
    8000277c:	00090513          	mv	a0,s2
    80002780:	03013903          	ld	s2,48(sp)
    80002784:	05010113          	addi	sp,sp,80
    80002788:	00008067          	ret
    8000278c:	00000913          	li	s2,0
    80002790:	fd5ff06f          	j	80002764 <consolewrite+0x74>

0000000080002794 <consoleread>:
    80002794:	f9010113          	addi	sp,sp,-112
    80002798:	06813023          	sd	s0,96(sp)
    8000279c:	04913c23          	sd	s1,88(sp)
    800027a0:	05213823          	sd	s2,80(sp)
    800027a4:	05313423          	sd	s3,72(sp)
    800027a8:	05413023          	sd	s4,64(sp)
    800027ac:	03513c23          	sd	s5,56(sp)
    800027b0:	03613823          	sd	s6,48(sp)
    800027b4:	03713423          	sd	s7,40(sp)
    800027b8:	03813023          	sd	s8,32(sp)
    800027bc:	06113423          	sd	ra,104(sp)
    800027c0:	01913c23          	sd	s9,24(sp)
    800027c4:	07010413          	addi	s0,sp,112
    800027c8:	00060b93          	mv	s7,a2
    800027cc:	00050913          	mv	s2,a0
    800027d0:	00058c13          	mv	s8,a1
    800027d4:	00060b1b          	sext.w	s6,a2
    800027d8:	00003497          	auipc	s1,0x3
    800027dc:	1e048493          	addi	s1,s1,480 # 800059b8 <cons>
    800027e0:	00400993          	li	s3,4
    800027e4:	fff00a13          	li	s4,-1
    800027e8:	00a00a93          	li	s5,10
    800027ec:	05705e63          	blez	s7,80002848 <consoleread+0xb4>
    800027f0:	09c4a703          	lw	a4,156(s1)
    800027f4:	0984a783          	lw	a5,152(s1)
    800027f8:	0007071b          	sext.w	a4,a4
    800027fc:	08e78463          	beq	a5,a4,80002884 <consoleread+0xf0>
    80002800:	07f7f713          	andi	a4,a5,127
    80002804:	00e48733          	add	a4,s1,a4
    80002808:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000280c:	0017869b          	addiw	a3,a5,1
    80002810:	08d4ac23          	sw	a3,152(s1)
    80002814:	00070c9b          	sext.w	s9,a4
    80002818:	0b370663          	beq	a4,s3,800028c4 <consoleread+0x130>
    8000281c:	00100693          	li	a3,1
    80002820:	f9f40613          	addi	a2,s0,-97
    80002824:	000c0593          	mv	a1,s8
    80002828:	00090513          	mv	a0,s2
    8000282c:	f8e40fa3          	sb	a4,-97(s0)
    80002830:	00000097          	auipc	ra,0x0
    80002834:	8c0080e7          	jalr	-1856(ra) # 800020f0 <either_copyout>
    80002838:	01450863          	beq	a0,s4,80002848 <consoleread+0xb4>
    8000283c:	001c0c13          	addi	s8,s8,1
    80002840:	fffb8b9b          	addiw	s7,s7,-1
    80002844:	fb5c94e3          	bne	s9,s5,800027ec <consoleread+0x58>
    80002848:	000b851b          	sext.w	a0,s7
    8000284c:	06813083          	ld	ra,104(sp)
    80002850:	06013403          	ld	s0,96(sp)
    80002854:	05813483          	ld	s1,88(sp)
    80002858:	05013903          	ld	s2,80(sp)
    8000285c:	04813983          	ld	s3,72(sp)
    80002860:	04013a03          	ld	s4,64(sp)
    80002864:	03813a83          	ld	s5,56(sp)
    80002868:	02813b83          	ld	s7,40(sp)
    8000286c:	02013c03          	ld	s8,32(sp)
    80002870:	01813c83          	ld	s9,24(sp)
    80002874:	40ab053b          	subw	a0,s6,a0
    80002878:	03013b03          	ld	s6,48(sp)
    8000287c:	07010113          	addi	sp,sp,112
    80002880:	00008067          	ret
    80002884:	00001097          	auipc	ra,0x1
    80002888:	1d8080e7          	jalr	472(ra) # 80003a5c <push_on>
    8000288c:	0984a703          	lw	a4,152(s1)
    80002890:	09c4a783          	lw	a5,156(s1)
    80002894:	0007879b          	sext.w	a5,a5
    80002898:	fef70ce3          	beq	a4,a5,80002890 <consoleread+0xfc>
    8000289c:	00001097          	auipc	ra,0x1
    800028a0:	234080e7          	jalr	564(ra) # 80003ad0 <pop_on>
    800028a4:	0984a783          	lw	a5,152(s1)
    800028a8:	07f7f713          	andi	a4,a5,127
    800028ac:	00e48733          	add	a4,s1,a4
    800028b0:	01874703          	lbu	a4,24(a4)
    800028b4:	0017869b          	addiw	a3,a5,1
    800028b8:	08d4ac23          	sw	a3,152(s1)
    800028bc:	00070c9b          	sext.w	s9,a4
    800028c0:	f5371ee3          	bne	a4,s3,8000281c <consoleread+0x88>
    800028c4:	000b851b          	sext.w	a0,s7
    800028c8:	f96bf2e3          	bgeu	s7,s6,8000284c <consoleread+0xb8>
    800028cc:	08f4ac23          	sw	a5,152(s1)
    800028d0:	f7dff06f          	j	8000284c <consoleread+0xb8>

00000000800028d4 <consputc>:
    800028d4:	10000793          	li	a5,256
    800028d8:	00f50663          	beq	a0,a5,800028e4 <consputc+0x10>
    800028dc:	00001317          	auipc	t1,0x1
    800028e0:	9f430067          	jr	-1548(t1) # 800032d0 <uartputc_sync>
    800028e4:	ff010113          	addi	sp,sp,-16
    800028e8:	00113423          	sd	ra,8(sp)
    800028ec:	00813023          	sd	s0,0(sp)
    800028f0:	01010413          	addi	s0,sp,16
    800028f4:	00800513          	li	a0,8
    800028f8:	00001097          	auipc	ra,0x1
    800028fc:	9d8080e7          	jalr	-1576(ra) # 800032d0 <uartputc_sync>
    80002900:	02000513          	li	a0,32
    80002904:	00001097          	auipc	ra,0x1
    80002908:	9cc080e7          	jalr	-1588(ra) # 800032d0 <uartputc_sync>
    8000290c:	00013403          	ld	s0,0(sp)
    80002910:	00813083          	ld	ra,8(sp)
    80002914:	00800513          	li	a0,8
    80002918:	01010113          	addi	sp,sp,16
    8000291c:	00001317          	auipc	t1,0x1
    80002920:	9b430067          	jr	-1612(t1) # 800032d0 <uartputc_sync>

0000000080002924 <consoleintr>:
    80002924:	fe010113          	addi	sp,sp,-32
    80002928:	00813823          	sd	s0,16(sp)
    8000292c:	00913423          	sd	s1,8(sp)
    80002930:	01213023          	sd	s2,0(sp)
    80002934:	00113c23          	sd	ra,24(sp)
    80002938:	02010413          	addi	s0,sp,32
    8000293c:	00003917          	auipc	s2,0x3
    80002940:	07c90913          	addi	s2,s2,124 # 800059b8 <cons>
    80002944:	00050493          	mv	s1,a0
    80002948:	00090513          	mv	a0,s2
    8000294c:	00001097          	auipc	ra,0x1
    80002950:	e40080e7          	jalr	-448(ra) # 8000378c <acquire>
    80002954:	02048c63          	beqz	s1,8000298c <consoleintr+0x68>
    80002958:	0a092783          	lw	a5,160(s2)
    8000295c:	09892703          	lw	a4,152(s2)
    80002960:	07f00693          	li	a3,127
    80002964:	40e7873b          	subw	a4,a5,a4
    80002968:	02e6e263          	bltu	a3,a4,8000298c <consoleintr+0x68>
    8000296c:	00d00713          	li	a4,13
    80002970:	04e48063          	beq	s1,a4,800029b0 <consoleintr+0x8c>
    80002974:	07f7f713          	andi	a4,a5,127
    80002978:	00e90733          	add	a4,s2,a4
    8000297c:	0017879b          	addiw	a5,a5,1
    80002980:	0af92023          	sw	a5,160(s2)
    80002984:	00970c23          	sb	s1,24(a4)
    80002988:	08f92e23          	sw	a5,156(s2)
    8000298c:	01013403          	ld	s0,16(sp)
    80002990:	01813083          	ld	ra,24(sp)
    80002994:	00813483          	ld	s1,8(sp)
    80002998:	00013903          	ld	s2,0(sp)
    8000299c:	00003517          	auipc	a0,0x3
    800029a0:	01c50513          	addi	a0,a0,28 # 800059b8 <cons>
    800029a4:	02010113          	addi	sp,sp,32
    800029a8:	00001317          	auipc	t1,0x1
    800029ac:	eb030067          	jr	-336(t1) # 80003858 <release>
    800029b0:	00a00493          	li	s1,10
    800029b4:	fc1ff06f          	j	80002974 <consoleintr+0x50>

00000000800029b8 <consoleinit>:
    800029b8:	fe010113          	addi	sp,sp,-32
    800029bc:	00113c23          	sd	ra,24(sp)
    800029c0:	00813823          	sd	s0,16(sp)
    800029c4:	00913423          	sd	s1,8(sp)
    800029c8:	02010413          	addi	s0,sp,32
    800029cc:	00003497          	auipc	s1,0x3
    800029d0:	fec48493          	addi	s1,s1,-20 # 800059b8 <cons>
    800029d4:	00048513          	mv	a0,s1
    800029d8:	00001597          	auipc	a1,0x1
    800029dc:	7c858593          	addi	a1,a1,1992 # 800041a0 <CONSOLE_STATUS+0x190>
    800029e0:	00001097          	auipc	ra,0x1
    800029e4:	d88080e7          	jalr	-632(ra) # 80003768 <initlock>
    800029e8:	00000097          	auipc	ra,0x0
    800029ec:	7ac080e7          	jalr	1964(ra) # 80003194 <uartinit>
    800029f0:	01813083          	ld	ra,24(sp)
    800029f4:	01013403          	ld	s0,16(sp)
    800029f8:	00000797          	auipc	a5,0x0
    800029fc:	d9c78793          	addi	a5,a5,-612 # 80002794 <consoleread>
    80002a00:	0af4bc23          	sd	a5,184(s1)
    80002a04:	00000797          	auipc	a5,0x0
    80002a08:	cec78793          	addi	a5,a5,-788 # 800026f0 <consolewrite>
    80002a0c:	0cf4b023          	sd	a5,192(s1)
    80002a10:	00813483          	ld	s1,8(sp)
    80002a14:	02010113          	addi	sp,sp,32
    80002a18:	00008067          	ret

0000000080002a1c <console_read>:
    80002a1c:	ff010113          	addi	sp,sp,-16
    80002a20:	00813423          	sd	s0,8(sp)
    80002a24:	01010413          	addi	s0,sp,16
    80002a28:	00813403          	ld	s0,8(sp)
    80002a2c:	00003317          	auipc	t1,0x3
    80002a30:	04433303          	ld	t1,68(t1) # 80005a70 <devsw+0x10>
    80002a34:	01010113          	addi	sp,sp,16
    80002a38:	00030067          	jr	t1

0000000080002a3c <console_write>:
    80002a3c:	ff010113          	addi	sp,sp,-16
    80002a40:	00813423          	sd	s0,8(sp)
    80002a44:	01010413          	addi	s0,sp,16
    80002a48:	00813403          	ld	s0,8(sp)
    80002a4c:	00003317          	auipc	t1,0x3
    80002a50:	02c33303          	ld	t1,44(t1) # 80005a78 <devsw+0x18>
    80002a54:	01010113          	addi	sp,sp,16
    80002a58:	00030067          	jr	t1

0000000080002a5c <panic>:
    80002a5c:	fe010113          	addi	sp,sp,-32
    80002a60:	00113c23          	sd	ra,24(sp)
    80002a64:	00813823          	sd	s0,16(sp)
    80002a68:	00913423          	sd	s1,8(sp)
    80002a6c:	02010413          	addi	s0,sp,32
    80002a70:	00050493          	mv	s1,a0
    80002a74:	00001517          	auipc	a0,0x1
    80002a78:	73450513          	addi	a0,a0,1844 # 800041a8 <CONSOLE_STATUS+0x198>
    80002a7c:	00003797          	auipc	a5,0x3
    80002a80:	0807ae23          	sw	zero,156(a5) # 80005b18 <pr+0x18>
    80002a84:	00000097          	auipc	ra,0x0
    80002a88:	034080e7          	jalr	52(ra) # 80002ab8 <__printf>
    80002a8c:	00048513          	mv	a0,s1
    80002a90:	00000097          	auipc	ra,0x0
    80002a94:	028080e7          	jalr	40(ra) # 80002ab8 <__printf>
    80002a98:	00001517          	auipc	a0,0x1
    80002a9c:	6f050513          	addi	a0,a0,1776 # 80004188 <CONSOLE_STATUS+0x178>
    80002aa0:	00000097          	auipc	ra,0x0
    80002aa4:	018080e7          	jalr	24(ra) # 80002ab8 <__printf>
    80002aa8:	00100793          	li	a5,1
    80002aac:	00002717          	auipc	a4,0x2
    80002ab0:	dcf72e23          	sw	a5,-548(a4) # 80004888 <panicked>
    80002ab4:	0000006f          	j	80002ab4 <panic+0x58>

0000000080002ab8 <__printf>:
    80002ab8:	f3010113          	addi	sp,sp,-208
    80002abc:	08813023          	sd	s0,128(sp)
    80002ac0:	07313423          	sd	s3,104(sp)
    80002ac4:	09010413          	addi	s0,sp,144
    80002ac8:	05813023          	sd	s8,64(sp)
    80002acc:	08113423          	sd	ra,136(sp)
    80002ad0:	06913c23          	sd	s1,120(sp)
    80002ad4:	07213823          	sd	s2,112(sp)
    80002ad8:	07413023          	sd	s4,96(sp)
    80002adc:	05513c23          	sd	s5,88(sp)
    80002ae0:	05613823          	sd	s6,80(sp)
    80002ae4:	05713423          	sd	s7,72(sp)
    80002ae8:	03913c23          	sd	s9,56(sp)
    80002aec:	03a13823          	sd	s10,48(sp)
    80002af0:	03b13423          	sd	s11,40(sp)
    80002af4:	00003317          	auipc	t1,0x3
    80002af8:	00c30313          	addi	t1,t1,12 # 80005b00 <pr>
    80002afc:	01832c03          	lw	s8,24(t1)
    80002b00:	00b43423          	sd	a1,8(s0)
    80002b04:	00c43823          	sd	a2,16(s0)
    80002b08:	00d43c23          	sd	a3,24(s0)
    80002b0c:	02e43023          	sd	a4,32(s0)
    80002b10:	02f43423          	sd	a5,40(s0)
    80002b14:	03043823          	sd	a6,48(s0)
    80002b18:	03143c23          	sd	a7,56(s0)
    80002b1c:	00050993          	mv	s3,a0
    80002b20:	4a0c1663          	bnez	s8,80002fcc <__printf+0x514>
    80002b24:	60098c63          	beqz	s3,8000313c <__printf+0x684>
    80002b28:	0009c503          	lbu	a0,0(s3)
    80002b2c:	00840793          	addi	a5,s0,8
    80002b30:	f6f43c23          	sd	a5,-136(s0)
    80002b34:	00000493          	li	s1,0
    80002b38:	22050063          	beqz	a0,80002d58 <__printf+0x2a0>
    80002b3c:	00002a37          	lui	s4,0x2
    80002b40:	00018ab7          	lui	s5,0x18
    80002b44:	000f4b37          	lui	s6,0xf4
    80002b48:	00989bb7          	lui	s7,0x989
    80002b4c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80002b50:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80002b54:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80002b58:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80002b5c:	00148c9b          	addiw	s9,s1,1
    80002b60:	02500793          	li	a5,37
    80002b64:	01998933          	add	s2,s3,s9
    80002b68:	38f51263          	bne	a0,a5,80002eec <__printf+0x434>
    80002b6c:	00094783          	lbu	a5,0(s2)
    80002b70:	00078c9b          	sext.w	s9,a5
    80002b74:	1e078263          	beqz	a5,80002d58 <__printf+0x2a0>
    80002b78:	0024849b          	addiw	s1,s1,2
    80002b7c:	07000713          	li	a4,112
    80002b80:	00998933          	add	s2,s3,s1
    80002b84:	38e78a63          	beq	a5,a4,80002f18 <__printf+0x460>
    80002b88:	20f76863          	bltu	a4,a5,80002d98 <__printf+0x2e0>
    80002b8c:	42a78863          	beq	a5,a0,80002fbc <__printf+0x504>
    80002b90:	06400713          	li	a4,100
    80002b94:	40e79663          	bne	a5,a4,80002fa0 <__printf+0x4e8>
    80002b98:	f7843783          	ld	a5,-136(s0)
    80002b9c:	0007a603          	lw	a2,0(a5)
    80002ba0:	00878793          	addi	a5,a5,8
    80002ba4:	f6f43c23          	sd	a5,-136(s0)
    80002ba8:	42064a63          	bltz	a2,80002fdc <__printf+0x524>
    80002bac:	00a00713          	li	a4,10
    80002bb0:	02e677bb          	remuw	a5,a2,a4
    80002bb4:	00001d97          	auipc	s11,0x1
    80002bb8:	61cd8d93          	addi	s11,s11,1564 # 800041d0 <digits>
    80002bbc:	00900593          	li	a1,9
    80002bc0:	0006051b          	sext.w	a0,a2
    80002bc4:	00000c93          	li	s9,0
    80002bc8:	02079793          	slli	a5,a5,0x20
    80002bcc:	0207d793          	srli	a5,a5,0x20
    80002bd0:	00fd87b3          	add	a5,s11,a5
    80002bd4:	0007c783          	lbu	a5,0(a5)
    80002bd8:	02e656bb          	divuw	a3,a2,a4
    80002bdc:	f8f40023          	sb	a5,-128(s0)
    80002be0:	14c5d863          	bge	a1,a2,80002d30 <__printf+0x278>
    80002be4:	06300593          	li	a1,99
    80002be8:	00100c93          	li	s9,1
    80002bec:	02e6f7bb          	remuw	a5,a3,a4
    80002bf0:	02079793          	slli	a5,a5,0x20
    80002bf4:	0207d793          	srli	a5,a5,0x20
    80002bf8:	00fd87b3          	add	a5,s11,a5
    80002bfc:	0007c783          	lbu	a5,0(a5)
    80002c00:	02e6d73b          	divuw	a4,a3,a4
    80002c04:	f8f400a3          	sb	a5,-127(s0)
    80002c08:	12a5f463          	bgeu	a1,a0,80002d30 <__printf+0x278>
    80002c0c:	00a00693          	li	a3,10
    80002c10:	00900593          	li	a1,9
    80002c14:	02d777bb          	remuw	a5,a4,a3
    80002c18:	02079793          	slli	a5,a5,0x20
    80002c1c:	0207d793          	srli	a5,a5,0x20
    80002c20:	00fd87b3          	add	a5,s11,a5
    80002c24:	0007c503          	lbu	a0,0(a5)
    80002c28:	02d757bb          	divuw	a5,a4,a3
    80002c2c:	f8a40123          	sb	a0,-126(s0)
    80002c30:	48e5f263          	bgeu	a1,a4,800030b4 <__printf+0x5fc>
    80002c34:	06300513          	li	a0,99
    80002c38:	02d7f5bb          	remuw	a1,a5,a3
    80002c3c:	02059593          	slli	a1,a1,0x20
    80002c40:	0205d593          	srli	a1,a1,0x20
    80002c44:	00bd85b3          	add	a1,s11,a1
    80002c48:	0005c583          	lbu	a1,0(a1)
    80002c4c:	02d7d7bb          	divuw	a5,a5,a3
    80002c50:	f8b401a3          	sb	a1,-125(s0)
    80002c54:	48e57263          	bgeu	a0,a4,800030d8 <__printf+0x620>
    80002c58:	3e700513          	li	a0,999
    80002c5c:	02d7f5bb          	remuw	a1,a5,a3
    80002c60:	02059593          	slli	a1,a1,0x20
    80002c64:	0205d593          	srli	a1,a1,0x20
    80002c68:	00bd85b3          	add	a1,s11,a1
    80002c6c:	0005c583          	lbu	a1,0(a1)
    80002c70:	02d7d7bb          	divuw	a5,a5,a3
    80002c74:	f8b40223          	sb	a1,-124(s0)
    80002c78:	46e57663          	bgeu	a0,a4,800030e4 <__printf+0x62c>
    80002c7c:	02d7f5bb          	remuw	a1,a5,a3
    80002c80:	02059593          	slli	a1,a1,0x20
    80002c84:	0205d593          	srli	a1,a1,0x20
    80002c88:	00bd85b3          	add	a1,s11,a1
    80002c8c:	0005c583          	lbu	a1,0(a1)
    80002c90:	02d7d7bb          	divuw	a5,a5,a3
    80002c94:	f8b402a3          	sb	a1,-123(s0)
    80002c98:	46ea7863          	bgeu	s4,a4,80003108 <__printf+0x650>
    80002c9c:	02d7f5bb          	remuw	a1,a5,a3
    80002ca0:	02059593          	slli	a1,a1,0x20
    80002ca4:	0205d593          	srli	a1,a1,0x20
    80002ca8:	00bd85b3          	add	a1,s11,a1
    80002cac:	0005c583          	lbu	a1,0(a1)
    80002cb0:	02d7d7bb          	divuw	a5,a5,a3
    80002cb4:	f8b40323          	sb	a1,-122(s0)
    80002cb8:	3eeaf863          	bgeu	s5,a4,800030a8 <__printf+0x5f0>
    80002cbc:	02d7f5bb          	remuw	a1,a5,a3
    80002cc0:	02059593          	slli	a1,a1,0x20
    80002cc4:	0205d593          	srli	a1,a1,0x20
    80002cc8:	00bd85b3          	add	a1,s11,a1
    80002ccc:	0005c583          	lbu	a1,0(a1)
    80002cd0:	02d7d7bb          	divuw	a5,a5,a3
    80002cd4:	f8b403a3          	sb	a1,-121(s0)
    80002cd8:	42eb7e63          	bgeu	s6,a4,80003114 <__printf+0x65c>
    80002cdc:	02d7f5bb          	remuw	a1,a5,a3
    80002ce0:	02059593          	slli	a1,a1,0x20
    80002ce4:	0205d593          	srli	a1,a1,0x20
    80002ce8:	00bd85b3          	add	a1,s11,a1
    80002cec:	0005c583          	lbu	a1,0(a1)
    80002cf0:	02d7d7bb          	divuw	a5,a5,a3
    80002cf4:	f8b40423          	sb	a1,-120(s0)
    80002cf8:	42ebfc63          	bgeu	s7,a4,80003130 <__printf+0x678>
    80002cfc:	02079793          	slli	a5,a5,0x20
    80002d00:	0207d793          	srli	a5,a5,0x20
    80002d04:	00fd8db3          	add	s11,s11,a5
    80002d08:	000dc703          	lbu	a4,0(s11)
    80002d0c:	00a00793          	li	a5,10
    80002d10:	00900c93          	li	s9,9
    80002d14:	f8e404a3          	sb	a4,-119(s0)
    80002d18:	00065c63          	bgez	a2,80002d30 <__printf+0x278>
    80002d1c:	f9040713          	addi	a4,s0,-112
    80002d20:	00f70733          	add	a4,a4,a5
    80002d24:	02d00693          	li	a3,45
    80002d28:	fed70823          	sb	a3,-16(a4)
    80002d2c:	00078c93          	mv	s9,a5
    80002d30:	f8040793          	addi	a5,s0,-128
    80002d34:	01978cb3          	add	s9,a5,s9
    80002d38:	f7f40d13          	addi	s10,s0,-129
    80002d3c:	000cc503          	lbu	a0,0(s9)
    80002d40:	fffc8c93          	addi	s9,s9,-1
    80002d44:	00000097          	auipc	ra,0x0
    80002d48:	b90080e7          	jalr	-1136(ra) # 800028d4 <consputc>
    80002d4c:	ffac98e3          	bne	s9,s10,80002d3c <__printf+0x284>
    80002d50:	00094503          	lbu	a0,0(s2)
    80002d54:	e00514e3          	bnez	a0,80002b5c <__printf+0xa4>
    80002d58:	1a0c1663          	bnez	s8,80002f04 <__printf+0x44c>
    80002d5c:	08813083          	ld	ra,136(sp)
    80002d60:	08013403          	ld	s0,128(sp)
    80002d64:	07813483          	ld	s1,120(sp)
    80002d68:	07013903          	ld	s2,112(sp)
    80002d6c:	06813983          	ld	s3,104(sp)
    80002d70:	06013a03          	ld	s4,96(sp)
    80002d74:	05813a83          	ld	s5,88(sp)
    80002d78:	05013b03          	ld	s6,80(sp)
    80002d7c:	04813b83          	ld	s7,72(sp)
    80002d80:	04013c03          	ld	s8,64(sp)
    80002d84:	03813c83          	ld	s9,56(sp)
    80002d88:	03013d03          	ld	s10,48(sp)
    80002d8c:	02813d83          	ld	s11,40(sp)
    80002d90:	0d010113          	addi	sp,sp,208
    80002d94:	00008067          	ret
    80002d98:	07300713          	li	a4,115
    80002d9c:	1ce78a63          	beq	a5,a4,80002f70 <__printf+0x4b8>
    80002da0:	07800713          	li	a4,120
    80002da4:	1ee79e63          	bne	a5,a4,80002fa0 <__printf+0x4e8>
    80002da8:	f7843783          	ld	a5,-136(s0)
    80002dac:	0007a703          	lw	a4,0(a5)
    80002db0:	00878793          	addi	a5,a5,8
    80002db4:	f6f43c23          	sd	a5,-136(s0)
    80002db8:	28074263          	bltz	a4,8000303c <__printf+0x584>
    80002dbc:	00001d97          	auipc	s11,0x1
    80002dc0:	414d8d93          	addi	s11,s11,1044 # 800041d0 <digits>
    80002dc4:	00f77793          	andi	a5,a4,15
    80002dc8:	00fd87b3          	add	a5,s11,a5
    80002dcc:	0007c683          	lbu	a3,0(a5)
    80002dd0:	00f00613          	li	a2,15
    80002dd4:	0007079b          	sext.w	a5,a4
    80002dd8:	f8d40023          	sb	a3,-128(s0)
    80002ddc:	0047559b          	srliw	a1,a4,0x4
    80002de0:	0047569b          	srliw	a3,a4,0x4
    80002de4:	00000c93          	li	s9,0
    80002de8:	0ee65063          	bge	a2,a4,80002ec8 <__printf+0x410>
    80002dec:	00f6f693          	andi	a3,a3,15
    80002df0:	00dd86b3          	add	a3,s11,a3
    80002df4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80002df8:	0087d79b          	srliw	a5,a5,0x8
    80002dfc:	00100c93          	li	s9,1
    80002e00:	f8d400a3          	sb	a3,-127(s0)
    80002e04:	0cb67263          	bgeu	a2,a1,80002ec8 <__printf+0x410>
    80002e08:	00f7f693          	andi	a3,a5,15
    80002e0c:	00dd86b3          	add	a3,s11,a3
    80002e10:	0006c583          	lbu	a1,0(a3)
    80002e14:	00f00613          	li	a2,15
    80002e18:	0047d69b          	srliw	a3,a5,0x4
    80002e1c:	f8b40123          	sb	a1,-126(s0)
    80002e20:	0047d593          	srli	a1,a5,0x4
    80002e24:	28f67e63          	bgeu	a2,a5,800030c0 <__printf+0x608>
    80002e28:	00f6f693          	andi	a3,a3,15
    80002e2c:	00dd86b3          	add	a3,s11,a3
    80002e30:	0006c503          	lbu	a0,0(a3)
    80002e34:	0087d813          	srli	a6,a5,0x8
    80002e38:	0087d69b          	srliw	a3,a5,0x8
    80002e3c:	f8a401a3          	sb	a0,-125(s0)
    80002e40:	28b67663          	bgeu	a2,a1,800030cc <__printf+0x614>
    80002e44:	00f6f693          	andi	a3,a3,15
    80002e48:	00dd86b3          	add	a3,s11,a3
    80002e4c:	0006c583          	lbu	a1,0(a3)
    80002e50:	00c7d513          	srli	a0,a5,0xc
    80002e54:	00c7d69b          	srliw	a3,a5,0xc
    80002e58:	f8b40223          	sb	a1,-124(s0)
    80002e5c:	29067a63          	bgeu	a2,a6,800030f0 <__printf+0x638>
    80002e60:	00f6f693          	andi	a3,a3,15
    80002e64:	00dd86b3          	add	a3,s11,a3
    80002e68:	0006c583          	lbu	a1,0(a3)
    80002e6c:	0107d813          	srli	a6,a5,0x10
    80002e70:	0107d69b          	srliw	a3,a5,0x10
    80002e74:	f8b402a3          	sb	a1,-123(s0)
    80002e78:	28a67263          	bgeu	a2,a0,800030fc <__printf+0x644>
    80002e7c:	00f6f693          	andi	a3,a3,15
    80002e80:	00dd86b3          	add	a3,s11,a3
    80002e84:	0006c683          	lbu	a3,0(a3)
    80002e88:	0147d79b          	srliw	a5,a5,0x14
    80002e8c:	f8d40323          	sb	a3,-122(s0)
    80002e90:	21067663          	bgeu	a2,a6,8000309c <__printf+0x5e4>
    80002e94:	02079793          	slli	a5,a5,0x20
    80002e98:	0207d793          	srli	a5,a5,0x20
    80002e9c:	00fd8db3          	add	s11,s11,a5
    80002ea0:	000dc683          	lbu	a3,0(s11)
    80002ea4:	00800793          	li	a5,8
    80002ea8:	00700c93          	li	s9,7
    80002eac:	f8d403a3          	sb	a3,-121(s0)
    80002eb0:	00075c63          	bgez	a4,80002ec8 <__printf+0x410>
    80002eb4:	f9040713          	addi	a4,s0,-112
    80002eb8:	00f70733          	add	a4,a4,a5
    80002ebc:	02d00693          	li	a3,45
    80002ec0:	fed70823          	sb	a3,-16(a4)
    80002ec4:	00078c93          	mv	s9,a5
    80002ec8:	f8040793          	addi	a5,s0,-128
    80002ecc:	01978cb3          	add	s9,a5,s9
    80002ed0:	f7f40d13          	addi	s10,s0,-129
    80002ed4:	000cc503          	lbu	a0,0(s9)
    80002ed8:	fffc8c93          	addi	s9,s9,-1
    80002edc:	00000097          	auipc	ra,0x0
    80002ee0:	9f8080e7          	jalr	-1544(ra) # 800028d4 <consputc>
    80002ee4:	ff9d18e3          	bne	s10,s9,80002ed4 <__printf+0x41c>
    80002ee8:	0100006f          	j	80002ef8 <__printf+0x440>
    80002eec:	00000097          	auipc	ra,0x0
    80002ef0:	9e8080e7          	jalr	-1560(ra) # 800028d4 <consputc>
    80002ef4:	000c8493          	mv	s1,s9
    80002ef8:	00094503          	lbu	a0,0(s2)
    80002efc:	c60510e3          	bnez	a0,80002b5c <__printf+0xa4>
    80002f00:	e40c0ee3          	beqz	s8,80002d5c <__printf+0x2a4>
    80002f04:	00003517          	auipc	a0,0x3
    80002f08:	bfc50513          	addi	a0,a0,-1028 # 80005b00 <pr>
    80002f0c:	00001097          	auipc	ra,0x1
    80002f10:	94c080e7          	jalr	-1716(ra) # 80003858 <release>
    80002f14:	e49ff06f          	j	80002d5c <__printf+0x2a4>
    80002f18:	f7843783          	ld	a5,-136(s0)
    80002f1c:	03000513          	li	a0,48
    80002f20:	01000d13          	li	s10,16
    80002f24:	00878713          	addi	a4,a5,8
    80002f28:	0007bc83          	ld	s9,0(a5)
    80002f2c:	f6e43c23          	sd	a4,-136(s0)
    80002f30:	00000097          	auipc	ra,0x0
    80002f34:	9a4080e7          	jalr	-1628(ra) # 800028d4 <consputc>
    80002f38:	07800513          	li	a0,120
    80002f3c:	00000097          	auipc	ra,0x0
    80002f40:	998080e7          	jalr	-1640(ra) # 800028d4 <consputc>
    80002f44:	00001d97          	auipc	s11,0x1
    80002f48:	28cd8d93          	addi	s11,s11,652 # 800041d0 <digits>
    80002f4c:	03ccd793          	srli	a5,s9,0x3c
    80002f50:	00fd87b3          	add	a5,s11,a5
    80002f54:	0007c503          	lbu	a0,0(a5)
    80002f58:	fffd0d1b          	addiw	s10,s10,-1
    80002f5c:	004c9c93          	slli	s9,s9,0x4
    80002f60:	00000097          	auipc	ra,0x0
    80002f64:	974080e7          	jalr	-1676(ra) # 800028d4 <consputc>
    80002f68:	fe0d12e3          	bnez	s10,80002f4c <__printf+0x494>
    80002f6c:	f8dff06f          	j	80002ef8 <__printf+0x440>
    80002f70:	f7843783          	ld	a5,-136(s0)
    80002f74:	0007bc83          	ld	s9,0(a5)
    80002f78:	00878793          	addi	a5,a5,8
    80002f7c:	f6f43c23          	sd	a5,-136(s0)
    80002f80:	000c9a63          	bnez	s9,80002f94 <__printf+0x4dc>
    80002f84:	1080006f          	j	8000308c <__printf+0x5d4>
    80002f88:	001c8c93          	addi	s9,s9,1
    80002f8c:	00000097          	auipc	ra,0x0
    80002f90:	948080e7          	jalr	-1720(ra) # 800028d4 <consputc>
    80002f94:	000cc503          	lbu	a0,0(s9)
    80002f98:	fe0518e3          	bnez	a0,80002f88 <__printf+0x4d0>
    80002f9c:	f5dff06f          	j	80002ef8 <__printf+0x440>
    80002fa0:	02500513          	li	a0,37
    80002fa4:	00000097          	auipc	ra,0x0
    80002fa8:	930080e7          	jalr	-1744(ra) # 800028d4 <consputc>
    80002fac:	000c8513          	mv	a0,s9
    80002fb0:	00000097          	auipc	ra,0x0
    80002fb4:	924080e7          	jalr	-1756(ra) # 800028d4 <consputc>
    80002fb8:	f41ff06f          	j	80002ef8 <__printf+0x440>
    80002fbc:	02500513          	li	a0,37
    80002fc0:	00000097          	auipc	ra,0x0
    80002fc4:	914080e7          	jalr	-1772(ra) # 800028d4 <consputc>
    80002fc8:	f31ff06f          	j	80002ef8 <__printf+0x440>
    80002fcc:	00030513          	mv	a0,t1
    80002fd0:	00000097          	auipc	ra,0x0
    80002fd4:	7bc080e7          	jalr	1980(ra) # 8000378c <acquire>
    80002fd8:	b4dff06f          	j	80002b24 <__printf+0x6c>
    80002fdc:	40c0053b          	negw	a0,a2
    80002fe0:	00a00713          	li	a4,10
    80002fe4:	02e576bb          	remuw	a3,a0,a4
    80002fe8:	00001d97          	auipc	s11,0x1
    80002fec:	1e8d8d93          	addi	s11,s11,488 # 800041d0 <digits>
    80002ff0:	ff700593          	li	a1,-9
    80002ff4:	02069693          	slli	a3,a3,0x20
    80002ff8:	0206d693          	srli	a3,a3,0x20
    80002ffc:	00dd86b3          	add	a3,s11,a3
    80003000:	0006c683          	lbu	a3,0(a3)
    80003004:	02e557bb          	divuw	a5,a0,a4
    80003008:	f8d40023          	sb	a3,-128(s0)
    8000300c:	10b65e63          	bge	a2,a1,80003128 <__printf+0x670>
    80003010:	06300593          	li	a1,99
    80003014:	02e7f6bb          	remuw	a3,a5,a4
    80003018:	02069693          	slli	a3,a3,0x20
    8000301c:	0206d693          	srli	a3,a3,0x20
    80003020:	00dd86b3          	add	a3,s11,a3
    80003024:	0006c683          	lbu	a3,0(a3)
    80003028:	02e7d73b          	divuw	a4,a5,a4
    8000302c:	00200793          	li	a5,2
    80003030:	f8d400a3          	sb	a3,-127(s0)
    80003034:	bca5ece3          	bltu	a1,a0,80002c0c <__printf+0x154>
    80003038:	ce5ff06f          	j	80002d1c <__printf+0x264>
    8000303c:	40e007bb          	negw	a5,a4
    80003040:	00001d97          	auipc	s11,0x1
    80003044:	190d8d93          	addi	s11,s11,400 # 800041d0 <digits>
    80003048:	00f7f693          	andi	a3,a5,15
    8000304c:	00dd86b3          	add	a3,s11,a3
    80003050:	0006c583          	lbu	a1,0(a3)
    80003054:	ff100613          	li	a2,-15
    80003058:	0047d69b          	srliw	a3,a5,0x4
    8000305c:	f8b40023          	sb	a1,-128(s0)
    80003060:	0047d59b          	srliw	a1,a5,0x4
    80003064:	0ac75e63          	bge	a4,a2,80003120 <__printf+0x668>
    80003068:	00f6f693          	andi	a3,a3,15
    8000306c:	00dd86b3          	add	a3,s11,a3
    80003070:	0006c603          	lbu	a2,0(a3)
    80003074:	00f00693          	li	a3,15
    80003078:	0087d79b          	srliw	a5,a5,0x8
    8000307c:	f8c400a3          	sb	a2,-127(s0)
    80003080:	d8b6e4e3          	bltu	a3,a1,80002e08 <__printf+0x350>
    80003084:	00200793          	li	a5,2
    80003088:	e2dff06f          	j	80002eb4 <__printf+0x3fc>
    8000308c:	00001c97          	auipc	s9,0x1
    80003090:	124c8c93          	addi	s9,s9,292 # 800041b0 <CONSOLE_STATUS+0x1a0>
    80003094:	02800513          	li	a0,40
    80003098:	ef1ff06f          	j	80002f88 <__printf+0x4d0>
    8000309c:	00700793          	li	a5,7
    800030a0:	00600c93          	li	s9,6
    800030a4:	e0dff06f          	j	80002eb0 <__printf+0x3f8>
    800030a8:	00700793          	li	a5,7
    800030ac:	00600c93          	li	s9,6
    800030b0:	c69ff06f          	j	80002d18 <__printf+0x260>
    800030b4:	00300793          	li	a5,3
    800030b8:	00200c93          	li	s9,2
    800030bc:	c5dff06f          	j	80002d18 <__printf+0x260>
    800030c0:	00300793          	li	a5,3
    800030c4:	00200c93          	li	s9,2
    800030c8:	de9ff06f          	j	80002eb0 <__printf+0x3f8>
    800030cc:	00400793          	li	a5,4
    800030d0:	00300c93          	li	s9,3
    800030d4:	dddff06f          	j	80002eb0 <__printf+0x3f8>
    800030d8:	00400793          	li	a5,4
    800030dc:	00300c93          	li	s9,3
    800030e0:	c39ff06f          	j	80002d18 <__printf+0x260>
    800030e4:	00500793          	li	a5,5
    800030e8:	00400c93          	li	s9,4
    800030ec:	c2dff06f          	j	80002d18 <__printf+0x260>
    800030f0:	00500793          	li	a5,5
    800030f4:	00400c93          	li	s9,4
    800030f8:	db9ff06f          	j	80002eb0 <__printf+0x3f8>
    800030fc:	00600793          	li	a5,6
    80003100:	00500c93          	li	s9,5
    80003104:	dadff06f          	j	80002eb0 <__printf+0x3f8>
    80003108:	00600793          	li	a5,6
    8000310c:	00500c93          	li	s9,5
    80003110:	c09ff06f          	j	80002d18 <__printf+0x260>
    80003114:	00800793          	li	a5,8
    80003118:	00700c93          	li	s9,7
    8000311c:	bfdff06f          	j	80002d18 <__printf+0x260>
    80003120:	00100793          	li	a5,1
    80003124:	d91ff06f          	j	80002eb4 <__printf+0x3fc>
    80003128:	00100793          	li	a5,1
    8000312c:	bf1ff06f          	j	80002d1c <__printf+0x264>
    80003130:	00900793          	li	a5,9
    80003134:	00800c93          	li	s9,8
    80003138:	be1ff06f          	j	80002d18 <__printf+0x260>
    8000313c:	00001517          	auipc	a0,0x1
    80003140:	07c50513          	addi	a0,a0,124 # 800041b8 <CONSOLE_STATUS+0x1a8>
    80003144:	00000097          	auipc	ra,0x0
    80003148:	918080e7          	jalr	-1768(ra) # 80002a5c <panic>

000000008000314c <printfinit>:
    8000314c:	fe010113          	addi	sp,sp,-32
    80003150:	00813823          	sd	s0,16(sp)
    80003154:	00913423          	sd	s1,8(sp)
    80003158:	00113c23          	sd	ra,24(sp)
    8000315c:	02010413          	addi	s0,sp,32
    80003160:	00003497          	auipc	s1,0x3
    80003164:	9a048493          	addi	s1,s1,-1632 # 80005b00 <pr>
    80003168:	00048513          	mv	a0,s1
    8000316c:	00001597          	auipc	a1,0x1
    80003170:	05c58593          	addi	a1,a1,92 # 800041c8 <CONSOLE_STATUS+0x1b8>
    80003174:	00000097          	auipc	ra,0x0
    80003178:	5f4080e7          	jalr	1524(ra) # 80003768 <initlock>
    8000317c:	01813083          	ld	ra,24(sp)
    80003180:	01013403          	ld	s0,16(sp)
    80003184:	0004ac23          	sw	zero,24(s1)
    80003188:	00813483          	ld	s1,8(sp)
    8000318c:	02010113          	addi	sp,sp,32
    80003190:	00008067          	ret

0000000080003194 <uartinit>:
    80003194:	ff010113          	addi	sp,sp,-16
    80003198:	00813423          	sd	s0,8(sp)
    8000319c:	01010413          	addi	s0,sp,16
    800031a0:	100007b7          	lui	a5,0x10000
    800031a4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800031a8:	f8000713          	li	a4,-128
    800031ac:	00e781a3          	sb	a4,3(a5)
    800031b0:	00300713          	li	a4,3
    800031b4:	00e78023          	sb	a4,0(a5)
    800031b8:	000780a3          	sb	zero,1(a5)
    800031bc:	00e781a3          	sb	a4,3(a5)
    800031c0:	00700693          	li	a3,7
    800031c4:	00d78123          	sb	a3,2(a5)
    800031c8:	00e780a3          	sb	a4,1(a5)
    800031cc:	00813403          	ld	s0,8(sp)
    800031d0:	01010113          	addi	sp,sp,16
    800031d4:	00008067          	ret

00000000800031d8 <uartputc>:
    800031d8:	00001797          	auipc	a5,0x1
    800031dc:	6b07a783          	lw	a5,1712(a5) # 80004888 <panicked>
    800031e0:	00078463          	beqz	a5,800031e8 <uartputc+0x10>
    800031e4:	0000006f          	j	800031e4 <uartputc+0xc>
    800031e8:	fd010113          	addi	sp,sp,-48
    800031ec:	02813023          	sd	s0,32(sp)
    800031f0:	00913c23          	sd	s1,24(sp)
    800031f4:	01213823          	sd	s2,16(sp)
    800031f8:	01313423          	sd	s3,8(sp)
    800031fc:	02113423          	sd	ra,40(sp)
    80003200:	03010413          	addi	s0,sp,48
    80003204:	00001917          	auipc	s2,0x1
    80003208:	68c90913          	addi	s2,s2,1676 # 80004890 <uart_tx_r>
    8000320c:	00093783          	ld	a5,0(s2)
    80003210:	00001497          	auipc	s1,0x1
    80003214:	68848493          	addi	s1,s1,1672 # 80004898 <uart_tx_w>
    80003218:	0004b703          	ld	a4,0(s1)
    8000321c:	02078693          	addi	a3,a5,32
    80003220:	00050993          	mv	s3,a0
    80003224:	02e69c63          	bne	a3,a4,8000325c <uartputc+0x84>
    80003228:	00001097          	auipc	ra,0x1
    8000322c:	834080e7          	jalr	-1996(ra) # 80003a5c <push_on>
    80003230:	00093783          	ld	a5,0(s2)
    80003234:	0004b703          	ld	a4,0(s1)
    80003238:	02078793          	addi	a5,a5,32
    8000323c:	00e79463          	bne	a5,a4,80003244 <uartputc+0x6c>
    80003240:	0000006f          	j	80003240 <uartputc+0x68>
    80003244:	00001097          	auipc	ra,0x1
    80003248:	88c080e7          	jalr	-1908(ra) # 80003ad0 <pop_on>
    8000324c:	00093783          	ld	a5,0(s2)
    80003250:	0004b703          	ld	a4,0(s1)
    80003254:	02078693          	addi	a3,a5,32
    80003258:	fce688e3          	beq	a3,a4,80003228 <uartputc+0x50>
    8000325c:	01f77693          	andi	a3,a4,31
    80003260:	00003597          	auipc	a1,0x3
    80003264:	8c058593          	addi	a1,a1,-1856 # 80005b20 <uart_tx_buf>
    80003268:	00d586b3          	add	a3,a1,a3
    8000326c:	00170713          	addi	a4,a4,1
    80003270:	01368023          	sb	s3,0(a3)
    80003274:	00e4b023          	sd	a4,0(s1)
    80003278:	10000637          	lui	a2,0x10000
    8000327c:	02f71063          	bne	a4,a5,8000329c <uartputc+0xc4>
    80003280:	0340006f          	j	800032b4 <uartputc+0xdc>
    80003284:	00074703          	lbu	a4,0(a4)
    80003288:	00f93023          	sd	a5,0(s2)
    8000328c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003290:	00093783          	ld	a5,0(s2)
    80003294:	0004b703          	ld	a4,0(s1)
    80003298:	00f70e63          	beq	a4,a5,800032b4 <uartputc+0xdc>
    8000329c:	00564683          	lbu	a3,5(a2)
    800032a0:	01f7f713          	andi	a4,a5,31
    800032a4:	00e58733          	add	a4,a1,a4
    800032a8:	0206f693          	andi	a3,a3,32
    800032ac:	00178793          	addi	a5,a5,1
    800032b0:	fc069ae3          	bnez	a3,80003284 <uartputc+0xac>
    800032b4:	02813083          	ld	ra,40(sp)
    800032b8:	02013403          	ld	s0,32(sp)
    800032bc:	01813483          	ld	s1,24(sp)
    800032c0:	01013903          	ld	s2,16(sp)
    800032c4:	00813983          	ld	s3,8(sp)
    800032c8:	03010113          	addi	sp,sp,48
    800032cc:	00008067          	ret

00000000800032d0 <uartputc_sync>:
    800032d0:	ff010113          	addi	sp,sp,-16
    800032d4:	00813423          	sd	s0,8(sp)
    800032d8:	01010413          	addi	s0,sp,16
    800032dc:	00001717          	auipc	a4,0x1
    800032e0:	5ac72703          	lw	a4,1452(a4) # 80004888 <panicked>
    800032e4:	02071663          	bnez	a4,80003310 <uartputc_sync+0x40>
    800032e8:	00050793          	mv	a5,a0
    800032ec:	100006b7          	lui	a3,0x10000
    800032f0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    800032f4:	02077713          	andi	a4,a4,32
    800032f8:	fe070ce3          	beqz	a4,800032f0 <uartputc_sync+0x20>
    800032fc:	0ff7f793          	andi	a5,a5,255
    80003300:	00f68023          	sb	a5,0(a3)
    80003304:	00813403          	ld	s0,8(sp)
    80003308:	01010113          	addi	sp,sp,16
    8000330c:	00008067          	ret
    80003310:	0000006f          	j	80003310 <uartputc_sync+0x40>

0000000080003314 <uartstart>:
    80003314:	ff010113          	addi	sp,sp,-16
    80003318:	00813423          	sd	s0,8(sp)
    8000331c:	01010413          	addi	s0,sp,16
    80003320:	00001617          	auipc	a2,0x1
    80003324:	57060613          	addi	a2,a2,1392 # 80004890 <uart_tx_r>
    80003328:	00001517          	auipc	a0,0x1
    8000332c:	57050513          	addi	a0,a0,1392 # 80004898 <uart_tx_w>
    80003330:	00063783          	ld	a5,0(a2)
    80003334:	00053703          	ld	a4,0(a0)
    80003338:	04f70263          	beq	a4,a5,8000337c <uartstart+0x68>
    8000333c:	100005b7          	lui	a1,0x10000
    80003340:	00002817          	auipc	a6,0x2
    80003344:	7e080813          	addi	a6,a6,2016 # 80005b20 <uart_tx_buf>
    80003348:	01c0006f          	j	80003364 <uartstart+0x50>
    8000334c:	0006c703          	lbu	a4,0(a3)
    80003350:	00f63023          	sd	a5,0(a2)
    80003354:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003358:	00063783          	ld	a5,0(a2)
    8000335c:	00053703          	ld	a4,0(a0)
    80003360:	00f70e63          	beq	a4,a5,8000337c <uartstart+0x68>
    80003364:	01f7f713          	andi	a4,a5,31
    80003368:	00e806b3          	add	a3,a6,a4
    8000336c:	0055c703          	lbu	a4,5(a1)
    80003370:	00178793          	addi	a5,a5,1
    80003374:	02077713          	andi	a4,a4,32
    80003378:	fc071ae3          	bnez	a4,8000334c <uartstart+0x38>
    8000337c:	00813403          	ld	s0,8(sp)
    80003380:	01010113          	addi	sp,sp,16
    80003384:	00008067          	ret

0000000080003388 <uartgetc>:
    80003388:	ff010113          	addi	sp,sp,-16
    8000338c:	00813423          	sd	s0,8(sp)
    80003390:	01010413          	addi	s0,sp,16
    80003394:	10000737          	lui	a4,0x10000
    80003398:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000339c:	0017f793          	andi	a5,a5,1
    800033a0:	00078c63          	beqz	a5,800033b8 <uartgetc+0x30>
    800033a4:	00074503          	lbu	a0,0(a4)
    800033a8:	0ff57513          	andi	a0,a0,255
    800033ac:	00813403          	ld	s0,8(sp)
    800033b0:	01010113          	addi	sp,sp,16
    800033b4:	00008067          	ret
    800033b8:	fff00513          	li	a0,-1
    800033bc:	ff1ff06f          	j	800033ac <uartgetc+0x24>

00000000800033c0 <uartintr>:
    800033c0:	100007b7          	lui	a5,0x10000
    800033c4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    800033c8:	0017f793          	andi	a5,a5,1
    800033cc:	0a078463          	beqz	a5,80003474 <uartintr+0xb4>
    800033d0:	fe010113          	addi	sp,sp,-32
    800033d4:	00813823          	sd	s0,16(sp)
    800033d8:	00913423          	sd	s1,8(sp)
    800033dc:	00113c23          	sd	ra,24(sp)
    800033e0:	02010413          	addi	s0,sp,32
    800033e4:	100004b7          	lui	s1,0x10000
    800033e8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    800033ec:	0ff57513          	andi	a0,a0,255
    800033f0:	fffff097          	auipc	ra,0xfffff
    800033f4:	534080e7          	jalr	1332(ra) # 80002924 <consoleintr>
    800033f8:	0054c783          	lbu	a5,5(s1)
    800033fc:	0017f793          	andi	a5,a5,1
    80003400:	fe0794e3          	bnez	a5,800033e8 <uartintr+0x28>
    80003404:	00001617          	auipc	a2,0x1
    80003408:	48c60613          	addi	a2,a2,1164 # 80004890 <uart_tx_r>
    8000340c:	00001517          	auipc	a0,0x1
    80003410:	48c50513          	addi	a0,a0,1164 # 80004898 <uart_tx_w>
    80003414:	00063783          	ld	a5,0(a2)
    80003418:	00053703          	ld	a4,0(a0)
    8000341c:	04f70263          	beq	a4,a5,80003460 <uartintr+0xa0>
    80003420:	100005b7          	lui	a1,0x10000
    80003424:	00002817          	auipc	a6,0x2
    80003428:	6fc80813          	addi	a6,a6,1788 # 80005b20 <uart_tx_buf>
    8000342c:	01c0006f          	j	80003448 <uartintr+0x88>
    80003430:	0006c703          	lbu	a4,0(a3)
    80003434:	00f63023          	sd	a5,0(a2)
    80003438:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000343c:	00063783          	ld	a5,0(a2)
    80003440:	00053703          	ld	a4,0(a0)
    80003444:	00f70e63          	beq	a4,a5,80003460 <uartintr+0xa0>
    80003448:	01f7f713          	andi	a4,a5,31
    8000344c:	00e806b3          	add	a3,a6,a4
    80003450:	0055c703          	lbu	a4,5(a1)
    80003454:	00178793          	addi	a5,a5,1
    80003458:	02077713          	andi	a4,a4,32
    8000345c:	fc071ae3          	bnez	a4,80003430 <uartintr+0x70>
    80003460:	01813083          	ld	ra,24(sp)
    80003464:	01013403          	ld	s0,16(sp)
    80003468:	00813483          	ld	s1,8(sp)
    8000346c:	02010113          	addi	sp,sp,32
    80003470:	00008067          	ret
    80003474:	00001617          	auipc	a2,0x1
    80003478:	41c60613          	addi	a2,a2,1052 # 80004890 <uart_tx_r>
    8000347c:	00001517          	auipc	a0,0x1
    80003480:	41c50513          	addi	a0,a0,1052 # 80004898 <uart_tx_w>
    80003484:	00063783          	ld	a5,0(a2)
    80003488:	00053703          	ld	a4,0(a0)
    8000348c:	04f70263          	beq	a4,a5,800034d0 <uartintr+0x110>
    80003490:	100005b7          	lui	a1,0x10000
    80003494:	00002817          	auipc	a6,0x2
    80003498:	68c80813          	addi	a6,a6,1676 # 80005b20 <uart_tx_buf>
    8000349c:	01c0006f          	j	800034b8 <uartintr+0xf8>
    800034a0:	0006c703          	lbu	a4,0(a3)
    800034a4:	00f63023          	sd	a5,0(a2)
    800034a8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800034ac:	00063783          	ld	a5,0(a2)
    800034b0:	00053703          	ld	a4,0(a0)
    800034b4:	02f70063          	beq	a4,a5,800034d4 <uartintr+0x114>
    800034b8:	01f7f713          	andi	a4,a5,31
    800034bc:	00e806b3          	add	a3,a6,a4
    800034c0:	0055c703          	lbu	a4,5(a1)
    800034c4:	00178793          	addi	a5,a5,1
    800034c8:	02077713          	andi	a4,a4,32
    800034cc:	fc071ae3          	bnez	a4,800034a0 <uartintr+0xe0>
    800034d0:	00008067          	ret
    800034d4:	00008067          	ret

00000000800034d8 <kinit>:
    800034d8:	fc010113          	addi	sp,sp,-64
    800034dc:	02913423          	sd	s1,40(sp)
    800034e0:	fffff7b7          	lui	a5,0xfffff
    800034e4:	00003497          	auipc	s1,0x3
    800034e8:	65b48493          	addi	s1,s1,1627 # 80006b3f <end+0xfff>
    800034ec:	02813823          	sd	s0,48(sp)
    800034f0:	01313c23          	sd	s3,24(sp)
    800034f4:	00f4f4b3          	and	s1,s1,a5
    800034f8:	02113c23          	sd	ra,56(sp)
    800034fc:	03213023          	sd	s2,32(sp)
    80003500:	01413823          	sd	s4,16(sp)
    80003504:	01513423          	sd	s5,8(sp)
    80003508:	04010413          	addi	s0,sp,64
    8000350c:	000017b7          	lui	a5,0x1
    80003510:	01100993          	li	s3,17
    80003514:	00f487b3          	add	a5,s1,a5
    80003518:	01b99993          	slli	s3,s3,0x1b
    8000351c:	06f9e063          	bltu	s3,a5,8000357c <kinit+0xa4>
    80003520:	00002a97          	auipc	s5,0x2
    80003524:	620a8a93          	addi	s5,s5,1568 # 80005b40 <end>
    80003528:	0754ec63          	bltu	s1,s5,800035a0 <kinit+0xc8>
    8000352c:	0734fa63          	bgeu	s1,s3,800035a0 <kinit+0xc8>
    80003530:	00088a37          	lui	s4,0x88
    80003534:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80003538:	00001917          	auipc	s2,0x1
    8000353c:	36890913          	addi	s2,s2,872 # 800048a0 <kmem>
    80003540:	00ca1a13          	slli	s4,s4,0xc
    80003544:	0140006f          	j	80003558 <kinit+0x80>
    80003548:	000017b7          	lui	a5,0x1
    8000354c:	00f484b3          	add	s1,s1,a5
    80003550:	0554e863          	bltu	s1,s5,800035a0 <kinit+0xc8>
    80003554:	0534f663          	bgeu	s1,s3,800035a0 <kinit+0xc8>
    80003558:	00001637          	lui	a2,0x1
    8000355c:	00100593          	li	a1,1
    80003560:	00048513          	mv	a0,s1
    80003564:	00000097          	auipc	ra,0x0
    80003568:	5e4080e7          	jalr	1508(ra) # 80003b48 <__memset>
    8000356c:	00093783          	ld	a5,0(s2)
    80003570:	00f4b023          	sd	a5,0(s1)
    80003574:	00993023          	sd	s1,0(s2)
    80003578:	fd4498e3          	bne	s1,s4,80003548 <kinit+0x70>
    8000357c:	03813083          	ld	ra,56(sp)
    80003580:	03013403          	ld	s0,48(sp)
    80003584:	02813483          	ld	s1,40(sp)
    80003588:	02013903          	ld	s2,32(sp)
    8000358c:	01813983          	ld	s3,24(sp)
    80003590:	01013a03          	ld	s4,16(sp)
    80003594:	00813a83          	ld	s5,8(sp)
    80003598:	04010113          	addi	sp,sp,64
    8000359c:	00008067          	ret
    800035a0:	00001517          	auipc	a0,0x1
    800035a4:	c4850513          	addi	a0,a0,-952 # 800041e8 <digits+0x18>
    800035a8:	fffff097          	auipc	ra,0xfffff
    800035ac:	4b4080e7          	jalr	1204(ra) # 80002a5c <panic>

00000000800035b0 <freerange>:
    800035b0:	fc010113          	addi	sp,sp,-64
    800035b4:	000017b7          	lui	a5,0x1
    800035b8:	02913423          	sd	s1,40(sp)
    800035bc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    800035c0:	009504b3          	add	s1,a0,s1
    800035c4:	fffff537          	lui	a0,0xfffff
    800035c8:	02813823          	sd	s0,48(sp)
    800035cc:	02113c23          	sd	ra,56(sp)
    800035d0:	03213023          	sd	s2,32(sp)
    800035d4:	01313c23          	sd	s3,24(sp)
    800035d8:	01413823          	sd	s4,16(sp)
    800035dc:	01513423          	sd	s5,8(sp)
    800035e0:	01613023          	sd	s6,0(sp)
    800035e4:	04010413          	addi	s0,sp,64
    800035e8:	00a4f4b3          	and	s1,s1,a0
    800035ec:	00f487b3          	add	a5,s1,a5
    800035f0:	06f5e463          	bltu	a1,a5,80003658 <freerange+0xa8>
    800035f4:	00002a97          	auipc	s5,0x2
    800035f8:	54ca8a93          	addi	s5,s5,1356 # 80005b40 <end>
    800035fc:	0954e263          	bltu	s1,s5,80003680 <freerange+0xd0>
    80003600:	01100993          	li	s3,17
    80003604:	01b99993          	slli	s3,s3,0x1b
    80003608:	0734fc63          	bgeu	s1,s3,80003680 <freerange+0xd0>
    8000360c:	00058a13          	mv	s4,a1
    80003610:	00001917          	auipc	s2,0x1
    80003614:	29090913          	addi	s2,s2,656 # 800048a0 <kmem>
    80003618:	00002b37          	lui	s6,0x2
    8000361c:	0140006f          	j	80003630 <freerange+0x80>
    80003620:	000017b7          	lui	a5,0x1
    80003624:	00f484b3          	add	s1,s1,a5
    80003628:	0554ec63          	bltu	s1,s5,80003680 <freerange+0xd0>
    8000362c:	0534fa63          	bgeu	s1,s3,80003680 <freerange+0xd0>
    80003630:	00001637          	lui	a2,0x1
    80003634:	00100593          	li	a1,1
    80003638:	00048513          	mv	a0,s1
    8000363c:	00000097          	auipc	ra,0x0
    80003640:	50c080e7          	jalr	1292(ra) # 80003b48 <__memset>
    80003644:	00093703          	ld	a4,0(s2)
    80003648:	016487b3          	add	a5,s1,s6
    8000364c:	00e4b023          	sd	a4,0(s1)
    80003650:	00993023          	sd	s1,0(s2)
    80003654:	fcfa76e3          	bgeu	s4,a5,80003620 <freerange+0x70>
    80003658:	03813083          	ld	ra,56(sp)
    8000365c:	03013403          	ld	s0,48(sp)
    80003660:	02813483          	ld	s1,40(sp)
    80003664:	02013903          	ld	s2,32(sp)
    80003668:	01813983          	ld	s3,24(sp)
    8000366c:	01013a03          	ld	s4,16(sp)
    80003670:	00813a83          	ld	s5,8(sp)
    80003674:	00013b03          	ld	s6,0(sp)
    80003678:	04010113          	addi	sp,sp,64
    8000367c:	00008067          	ret
    80003680:	00001517          	auipc	a0,0x1
    80003684:	b6850513          	addi	a0,a0,-1176 # 800041e8 <digits+0x18>
    80003688:	fffff097          	auipc	ra,0xfffff
    8000368c:	3d4080e7          	jalr	980(ra) # 80002a5c <panic>

0000000080003690 <kfree>:
    80003690:	fe010113          	addi	sp,sp,-32
    80003694:	00813823          	sd	s0,16(sp)
    80003698:	00113c23          	sd	ra,24(sp)
    8000369c:	00913423          	sd	s1,8(sp)
    800036a0:	02010413          	addi	s0,sp,32
    800036a4:	03451793          	slli	a5,a0,0x34
    800036a8:	04079c63          	bnez	a5,80003700 <kfree+0x70>
    800036ac:	00002797          	auipc	a5,0x2
    800036b0:	49478793          	addi	a5,a5,1172 # 80005b40 <end>
    800036b4:	00050493          	mv	s1,a0
    800036b8:	04f56463          	bltu	a0,a5,80003700 <kfree+0x70>
    800036bc:	01100793          	li	a5,17
    800036c0:	01b79793          	slli	a5,a5,0x1b
    800036c4:	02f57e63          	bgeu	a0,a5,80003700 <kfree+0x70>
    800036c8:	00001637          	lui	a2,0x1
    800036cc:	00100593          	li	a1,1
    800036d0:	00000097          	auipc	ra,0x0
    800036d4:	478080e7          	jalr	1144(ra) # 80003b48 <__memset>
    800036d8:	00001797          	auipc	a5,0x1
    800036dc:	1c878793          	addi	a5,a5,456 # 800048a0 <kmem>
    800036e0:	0007b703          	ld	a4,0(a5)
    800036e4:	01813083          	ld	ra,24(sp)
    800036e8:	01013403          	ld	s0,16(sp)
    800036ec:	00e4b023          	sd	a4,0(s1)
    800036f0:	0097b023          	sd	s1,0(a5)
    800036f4:	00813483          	ld	s1,8(sp)
    800036f8:	02010113          	addi	sp,sp,32
    800036fc:	00008067          	ret
    80003700:	00001517          	auipc	a0,0x1
    80003704:	ae850513          	addi	a0,a0,-1304 # 800041e8 <digits+0x18>
    80003708:	fffff097          	auipc	ra,0xfffff
    8000370c:	354080e7          	jalr	852(ra) # 80002a5c <panic>

0000000080003710 <kalloc>:
    80003710:	fe010113          	addi	sp,sp,-32
    80003714:	00813823          	sd	s0,16(sp)
    80003718:	00913423          	sd	s1,8(sp)
    8000371c:	00113c23          	sd	ra,24(sp)
    80003720:	02010413          	addi	s0,sp,32
    80003724:	00001797          	auipc	a5,0x1
    80003728:	17c78793          	addi	a5,a5,380 # 800048a0 <kmem>
    8000372c:	0007b483          	ld	s1,0(a5)
    80003730:	02048063          	beqz	s1,80003750 <kalloc+0x40>
    80003734:	0004b703          	ld	a4,0(s1)
    80003738:	00001637          	lui	a2,0x1
    8000373c:	00500593          	li	a1,5
    80003740:	00048513          	mv	a0,s1
    80003744:	00e7b023          	sd	a4,0(a5)
    80003748:	00000097          	auipc	ra,0x0
    8000374c:	400080e7          	jalr	1024(ra) # 80003b48 <__memset>
    80003750:	01813083          	ld	ra,24(sp)
    80003754:	01013403          	ld	s0,16(sp)
    80003758:	00048513          	mv	a0,s1
    8000375c:	00813483          	ld	s1,8(sp)
    80003760:	02010113          	addi	sp,sp,32
    80003764:	00008067          	ret

0000000080003768 <initlock>:
    80003768:	ff010113          	addi	sp,sp,-16
    8000376c:	00813423          	sd	s0,8(sp)
    80003770:	01010413          	addi	s0,sp,16
    80003774:	00813403          	ld	s0,8(sp)
    80003778:	00b53423          	sd	a1,8(a0)
    8000377c:	00052023          	sw	zero,0(a0)
    80003780:	00053823          	sd	zero,16(a0)
    80003784:	01010113          	addi	sp,sp,16
    80003788:	00008067          	ret

000000008000378c <acquire>:
    8000378c:	fe010113          	addi	sp,sp,-32
    80003790:	00813823          	sd	s0,16(sp)
    80003794:	00913423          	sd	s1,8(sp)
    80003798:	00113c23          	sd	ra,24(sp)
    8000379c:	01213023          	sd	s2,0(sp)
    800037a0:	02010413          	addi	s0,sp,32
    800037a4:	00050493          	mv	s1,a0
    800037a8:	10002973          	csrr	s2,sstatus
    800037ac:	100027f3          	csrr	a5,sstatus
    800037b0:	ffd7f793          	andi	a5,a5,-3
    800037b4:	10079073          	csrw	sstatus,a5
    800037b8:	fffff097          	auipc	ra,0xfffff
    800037bc:	8ec080e7          	jalr	-1812(ra) # 800020a4 <mycpu>
    800037c0:	07852783          	lw	a5,120(a0)
    800037c4:	06078e63          	beqz	a5,80003840 <acquire+0xb4>
    800037c8:	fffff097          	auipc	ra,0xfffff
    800037cc:	8dc080e7          	jalr	-1828(ra) # 800020a4 <mycpu>
    800037d0:	07852783          	lw	a5,120(a0)
    800037d4:	0004a703          	lw	a4,0(s1)
    800037d8:	0017879b          	addiw	a5,a5,1
    800037dc:	06f52c23          	sw	a5,120(a0)
    800037e0:	04071063          	bnez	a4,80003820 <acquire+0x94>
    800037e4:	00100713          	li	a4,1
    800037e8:	00070793          	mv	a5,a4
    800037ec:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800037f0:	0007879b          	sext.w	a5,a5
    800037f4:	fe079ae3          	bnez	a5,800037e8 <acquire+0x5c>
    800037f8:	0ff0000f          	fence
    800037fc:	fffff097          	auipc	ra,0xfffff
    80003800:	8a8080e7          	jalr	-1880(ra) # 800020a4 <mycpu>
    80003804:	01813083          	ld	ra,24(sp)
    80003808:	01013403          	ld	s0,16(sp)
    8000380c:	00a4b823          	sd	a0,16(s1)
    80003810:	00013903          	ld	s2,0(sp)
    80003814:	00813483          	ld	s1,8(sp)
    80003818:	02010113          	addi	sp,sp,32
    8000381c:	00008067          	ret
    80003820:	0104b903          	ld	s2,16(s1)
    80003824:	fffff097          	auipc	ra,0xfffff
    80003828:	880080e7          	jalr	-1920(ra) # 800020a4 <mycpu>
    8000382c:	faa91ce3          	bne	s2,a0,800037e4 <acquire+0x58>
    80003830:	00001517          	auipc	a0,0x1
    80003834:	9c050513          	addi	a0,a0,-1600 # 800041f0 <digits+0x20>
    80003838:	fffff097          	auipc	ra,0xfffff
    8000383c:	224080e7          	jalr	548(ra) # 80002a5c <panic>
    80003840:	00195913          	srli	s2,s2,0x1
    80003844:	fffff097          	auipc	ra,0xfffff
    80003848:	860080e7          	jalr	-1952(ra) # 800020a4 <mycpu>
    8000384c:	00197913          	andi	s2,s2,1
    80003850:	07252e23          	sw	s2,124(a0)
    80003854:	f75ff06f          	j	800037c8 <acquire+0x3c>

0000000080003858 <release>:
    80003858:	fe010113          	addi	sp,sp,-32
    8000385c:	00813823          	sd	s0,16(sp)
    80003860:	00113c23          	sd	ra,24(sp)
    80003864:	00913423          	sd	s1,8(sp)
    80003868:	01213023          	sd	s2,0(sp)
    8000386c:	02010413          	addi	s0,sp,32
    80003870:	00052783          	lw	a5,0(a0)
    80003874:	00079a63          	bnez	a5,80003888 <release+0x30>
    80003878:	00001517          	auipc	a0,0x1
    8000387c:	98050513          	addi	a0,a0,-1664 # 800041f8 <digits+0x28>
    80003880:	fffff097          	auipc	ra,0xfffff
    80003884:	1dc080e7          	jalr	476(ra) # 80002a5c <panic>
    80003888:	01053903          	ld	s2,16(a0)
    8000388c:	00050493          	mv	s1,a0
    80003890:	fffff097          	auipc	ra,0xfffff
    80003894:	814080e7          	jalr	-2028(ra) # 800020a4 <mycpu>
    80003898:	fea910e3          	bne	s2,a0,80003878 <release+0x20>
    8000389c:	0004b823          	sd	zero,16(s1)
    800038a0:	0ff0000f          	fence
    800038a4:	0f50000f          	fence	iorw,ow
    800038a8:	0804a02f          	amoswap.w	zero,zero,(s1)
    800038ac:	ffffe097          	auipc	ra,0xffffe
    800038b0:	7f8080e7          	jalr	2040(ra) # 800020a4 <mycpu>
    800038b4:	100027f3          	csrr	a5,sstatus
    800038b8:	0027f793          	andi	a5,a5,2
    800038bc:	04079a63          	bnez	a5,80003910 <release+0xb8>
    800038c0:	07852783          	lw	a5,120(a0)
    800038c4:	02f05e63          	blez	a5,80003900 <release+0xa8>
    800038c8:	fff7871b          	addiw	a4,a5,-1
    800038cc:	06e52c23          	sw	a4,120(a0)
    800038d0:	00071c63          	bnez	a4,800038e8 <release+0x90>
    800038d4:	07c52783          	lw	a5,124(a0)
    800038d8:	00078863          	beqz	a5,800038e8 <release+0x90>
    800038dc:	100027f3          	csrr	a5,sstatus
    800038e0:	0027e793          	ori	a5,a5,2
    800038e4:	10079073          	csrw	sstatus,a5
    800038e8:	01813083          	ld	ra,24(sp)
    800038ec:	01013403          	ld	s0,16(sp)
    800038f0:	00813483          	ld	s1,8(sp)
    800038f4:	00013903          	ld	s2,0(sp)
    800038f8:	02010113          	addi	sp,sp,32
    800038fc:	00008067          	ret
    80003900:	00001517          	auipc	a0,0x1
    80003904:	91850513          	addi	a0,a0,-1768 # 80004218 <digits+0x48>
    80003908:	fffff097          	auipc	ra,0xfffff
    8000390c:	154080e7          	jalr	340(ra) # 80002a5c <panic>
    80003910:	00001517          	auipc	a0,0x1
    80003914:	8f050513          	addi	a0,a0,-1808 # 80004200 <digits+0x30>
    80003918:	fffff097          	auipc	ra,0xfffff
    8000391c:	144080e7          	jalr	324(ra) # 80002a5c <panic>

0000000080003920 <holding>:
    80003920:	00052783          	lw	a5,0(a0)
    80003924:	00079663          	bnez	a5,80003930 <holding+0x10>
    80003928:	00000513          	li	a0,0
    8000392c:	00008067          	ret
    80003930:	fe010113          	addi	sp,sp,-32
    80003934:	00813823          	sd	s0,16(sp)
    80003938:	00913423          	sd	s1,8(sp)
    8000393c:	00113c23          	sd	ra,24(sp)
    80003940:	02010413          	addi	s0,sp,32
    80003944:	01053483          	ld	s1,16(a0)
    80003948:	ffffe097          	auipc	ra,0xffffe
    8000394c:	75c080e7          	jalr	1884(ra) # 800020a4 <mycpu>
    80003950:	01813083          	ld	ra,24(sp)
    80003954:	01013403          	ld	s0,16(sp)
    80003958:	40a48533          	sub	a0,s1,a0
    8000395c:	00153513          	seqz	a0,a0
    80003960:	00813483          	ld	s1,8(sp)
    80003964:	02010113          	addi	sp,sp,32
    80003968:	00008067          	ret

000000008000396c <push_off>:
    8000396c:	fe010113          	addi	sp,sp,-32
    80003970:	00813823          	sd	s0,16(sp)
    80003974:	00113c23          	sd	ra,24(sp)
    80003978:	00913423          	sd	s1,8(sp)
    8000397c:	02010413          	addi	s0,sp,32
    80003980:	100024f3          	csrr	s1,sstatus
    80003984:	100027f3          	csrr	a5,sstatus
    80003988:	ffd7f793          	andi	a5,a5,-3
    8000398c:	10079073          	csrw	sstatus,a5
    80003990:	ffffe097          	auipc	ra,0xffffe
    80003994:	714080e7          	jalr	1812(ra) # 800020a4 <mycpu>
    80003998:	07852783          	lw	a5,120(a0)
    8000399c:	02078663          	beqz	a5,800039c8 <push_off+0x5c>
    800039a0:	ffffe097          	auipc	ra,0xffffe
    800039a4:	704080e7          	jalr	1796(ra) # 800020a4 <mycpu>
    800039a8:	07852783          	lw	a5,120(a0)
    800039ac:	01813083          	ld	ra,24(sp)
    800039b0:	01013403          	ld	s0,16(sp)
    800039b4:	0017879b          	addiw	a5,a5,1
    800039b8:	06f52c23          	sw	a5,120(a0)
    800039bc:	00813483          	ld	s1,8(sp)
    800039c0:	02010113          	addi	sp,sp,32
    800039c4:	00008067          	ret
    800039c8:	0014d493          	srli	s1,s1,0x1
    800039cc:	ffffe097          	auipc	ra,0xffffe
    800039d0:	6d8080e7          	jalr	1752(ra) # 800020a4 <mycpu>
    800039d4:	0014f493          	andi	s1,s1,1
    800039d8:	06952e23          	sw	s1,124(a0)
    800039dc:	fc5ff06f          	j	800039a0 <push_off+0x34>

00000000800039e0 <pop_off>:
    800039e0:	ff010113          	addi	sp,sp,-16
    800039e4:	00813023          	sd	s0,0(sp)
    800039e8:	00113423          	sd	ra,8(sp)
    800039ec:	01010413          	addi	s0,sp,16
    800039f0:	ffffe097          	auipc	ra,0xffffe
    800039f4:	6b4080e7          	jalr	1716(ra) # 800020a4 <mycpu>
    800039f8:	100027f3          	csrr	a5,sstatus
    800039fc:	0027f793          	andi	a5,a5,2
    80003a00:	04079663          	bnez	a5,80003a4c <pop_off+0x6c>
    80003a04:	07852783          	lw	a5,120(a0)
    80003a08:	02f05a63          	blez	a5,80003a3c <pop_off+0x5c>
    80003a0c:	fff7871b          	addiw	a4,a5,-1
    80003a10:	06e52c23          	sw	a4,120(a0)
    80003a14:	00071c63          	bnez	a4,80003a2c <pop_off+0x4c>
    80003a18:	07c52783          	lw	a5,124(a0)
    80003a1c:	00078863          	beqz	a5,80003a2c <pop_off+0x4c>
    80003a20:	100027f3          	csrr	a5,sstatus
    80003a24:	0027e793          	ori	a5,a5,2
    80003a28:	10079073          	csrw	sstatus,a5
    80003a2c:	00813083          	ld	ra,8(sp)
    80003a30:	00013403          	ld	s0,0(sp)
    80003a34:	01010113          	addi	sp,sp,16
    80003a38:	00008067          	ret
    80003a3c:	00000517          	auipc	a0,0x0
    80003a40:	7dc50513          	addi	a0,a0,2012 # 80004218 <digits+0x48>
    80003a44:	fffff097          	auipc	ra,0xfffff
    80003a48:	018080e7          	jalr	24(ra) # 80002a5c <panic>
    80003a4c:	00000517          	auipc	a0,0x0
    80003a50:	7b450513          	addi	a0,a0,1972 # 80004200 <digits+0x30>
    80003a54:	fffff097          	auipc	ra,0xfffff
    80003a58:	008080e7          	jalr	8(ra) # 80002a5c <panic>

0000000080003a5c <push_on>:
    80003a5c:	fe010113          	addi	sp,sp,-32
    80003a60:	00813823          	sd	s0,16(sp)
    80003a64:	00113c23          	sd	ra,24(sp)
    80003a68:	00913423          	sd	s1,8(sp)
    80003a6c:	02010413          	addi	s0,sp,32
    80003a70:	100024f3          	csrr	s1,sstatus
    80003a74:	100027f3          	csrr	a5,sstatus
    80003a78:	0027e793          	ori	a5,a5,2
    80003a7c:	10079073          	csrw	sstatus,a5
    80003a80:	ffffe097          	auipc	ra,0xffffe
    80003a84:	624080e7          	jalr	1572(ra) # 800020a4 <mycpu>
    80003a88:	07852783          	lw	a5,120(a0)
    80003a8c:	02078663          	beqz	a5,80003ab8 <push_on+0x5c>
    80003a90:	ffffe097          	auipc	ra,0xffffe
    80003a94:	614080e7          	jalr	1556(ra) # 800020a4 <mycpu>
    80003a98:	07852783          	lw	a5,120(a0)
    80003a9c:	01813083          	ld	ra,24(sp)
    80003aa0:	01013403          	ld	s0,16(sp)
    80003aa4:	0017879b          	addiw	a5,a5,1
    80003aa8:	06f52c23          	sw	a5,120(a0)
    80003aac:	00813483          	ld	s1,8(sp)
    80003ab0:	02010113          	addi	sp,sp,32
    80003ab4:	00008067          	ret
    80003ab8:	0014d493          	srli	s1,s1,0x1
    80003abc:	ffffe097          	auipc	ra,0xffffe
    80003ac0:	5e8080e7          	jalr	1512(ra) # 800020a4 <mycpu>
    80003ac4:	0014f493          	andi	s1,s1,1
    80003ac8:	06952e23          	sw	s1,124(a0)
    80003acc:	fc5ff06f          	j	80003a90 <push_on+0x34>

0000000080003ad0 <pop_on>:
    80003ad0:	ff010113          	addi	sp,sp,-16
    80003ad4:	00813023          	sd	s0,0(sp)
    80003ad8:	00113423          	sd	ra,8(sp)
    80003adc:	01010413          	addi	s0,sp,16
    80003ae0:	ffffe097          	auipc	ra,0xffffe
    80003ae4:	5c4080e7          	jalr	1476(ra) # 800020a4 <mycpu>
    80003ae8:	100027f3          	csrr	a5,sstatus
    80003aec:	0027f793          	andi	a5,a5,2
    80003af0:	04078463          	beqz	a5,80003b38 <pop_on+0x68>
    80003af4:	07852783          	lw	a5,120(a0)
    80003af8:	02f05863          	blez	a5,80003b28 <pop_on+0x58>
    80003afc:	fff7879b          	addiw	a5,a5,-1
    80003b00:	06f52c23          	sw	a5,120(a0)
    80003b04:	07853783          	ld	a5,120(a0)
    80003b08:	00079863          	bnez	a5,80003b18 <pop_on+0x48>
    80003b0c:	100027f3          	csrr	a5,sstatus
    80003b10:	ffd7f793          	andi	a5,a5,-3
    80003b14:	10079073          	csrw	sstatus,a5
    80003b18:	00813083          	ld	ra,8(sp)
    80003b1c:	00013403          	ld	s0,0(sp)
    80003b20:	01010113          	addi	sp,sp,16
    80003b24:	00008067          	ret
    80003b28:	00000517          	auipc	a0,0x0
    80003b2c:	71850513          	addi	a0,a0,1816 # 80004240 <digits+0x70>
    80003b30:	fffff097          	auipc	ra,0xfffff
    80003b34:	f2c080e7          	jalr	-212(ra) # 80002a5c <panic>
    80003b38:	00000517          	auipc	a0,0x0
    80003b3c:	6e850513          	addi	a0,a0,1768 # 80004220 <digits+0x50>
    80003b40:	fffff097          	auipc	ra,0xfffff
    80003b44:	f1c080e7          	jalr	-228(ra) # 80002a5c <panic>

0000000080003b48 <__memset>:
    80003b48:	ff010113          	addi	sp,sp,-16
    80003b4c:	00813423          	sd	s0,8(sp)
    80003b50:	01010413          	addi	s0,sp,16
    80003b54:	1a060e63          	beqz	a2,80003d10 <__memset+0x1c8>
    80003b58:	40a007b3          	neg	a5,a0
    80003b5c:	0077f793          	andi	a5,a5,7
    80003b60:	00778693          	addi	a3,a5,7
    80003b64:	00b00813          	li	a6,11
    80003b68:	0ff5f593          	andi	a1,a1,255
    80003b6c:	fff6071b          	addiw	a4,a2,-1
    80003b70:	1b06e663          	bltu	a3,a6,80003d1c <__memset+0x1d4>
    80003b74:	1cd76463          	bltu	a4,a3,80003d3c <__memset+0x1f4>
    80003b78:	1a078e63          	beqz	a5,80003d34 <__memset+0x1ec>
    80003b7c:	00b50023          	sb	a1,0(a0)
    80003b80:	00100713          	li	a4,1
    80003b84:	1ae78463          	beq	a5,a4,80003d2c <__memset+0x1e4>
    80003b88:	00b500a3          	sb	a1,1(a0)
    80003b8c:	00200713          	li	a4,2
    80003b90:	1ae78a63          	beq	a5,a4,80003d44 <__memset+0x1fc>
    80003b94:	00b50123          	sb	a1,2(a0)
    80003b98:	00300713          	li	a4,3
    80003b9c:	18e78463          	beq	a5,a4,80003d24 <__memset+0x1dc>
    80003ba0:	00b501a3          	sb	a1,3(a0)
    80003ba4:	00400713          	li	a4,4
    80003ba8:	1ae78263          	beq	a5,a4,80003d4c <__memset+0x204>
    80003bac:	00b50223          	sb	a1,4(a0)
    80003bb0:	00500713          	li	a4,5
    80003bb4:	1ae78063          	beq	a5,a4,80003d54 <__memset+0x20c>
    80003bb8:	00b502a3          	sb	a1,5(a0)
    80003bbc:	00700713          	li	a4,7
    80003bc0:	18e79e63          	bne	a5,a4,80003d5c <__memset+0x214>
    80003bc4:	00b50323          	sb	a1,6(a0)
    80003bc8:	00700e93          	li	t4,7
    80003bcc:	00859713          	slli	a4,a1,0x8
    80003bd0:	00e5e733          	or	a4,a1,a4
    80003bd4:	01059e13          	slli	t3,a1,0x10
    80003bd8:	01c76e33          	or	t3,a4,t3
    80003bdc:	01859313          	slli	t1,a1,0x18
    80003be0:	006e6333          	or	t1,t3,t1
    80003be4:	02059893          	slli	a7,a1,0x20
    80003be8:	40f60e3b          	subw	t3,a2,a5
    80003bec:	011368b3          	or	a7,t1,a7
    80003bf0:	02859813          	slli	a6,a1,0x28
    80003bf4:	0108e833          	or	a6,a7,a6
    80003bf8:	03059693          	slli	a3,a1,0x30
    80003bfc:	003e589b          	srliw	a7,t3,0x3
    80003c00:	00d866b3          	or	a3,a6,a3
    80003c04:	03859713          	slli	a4,a1,0x38
    80003c08:	00389813          	slli	a6,a7,0x3
    80003c0c:	00f507b3          	add	a5,a0,a5
    80003c10:	00e6e733          	or	a4,a3,a4
    80003c14:	000e089b          	sext.w	a7,t3
    80003c18:	00f806b3          	add	a3,a6,a5
    80003c1c:	00e7b023          	sd	a4,0(a5)
    80003c20:	00878793          	addi	a5,a5,8
    80003c24:	fed79ce3          	bne	a5,a3,80003c1c <__memset+0xd4>
    80003c28:	ff8e7793          	andi	a5,t3,-8
    80003c2c:	0007871b          	sext.w	a4,a5
    80003c30:	01d787bb          	addw	a5,a5,t4
    80003c34:	0ce88e63          	beq	a7,a4,80003d10 <__memset+0x1c8>
    80003c38:	00f50733          	add	a4,a0,a5
    80003c3c:	00b70023          	sb	a1,0(a4)
    80003c40:	0017871b          	addiw	a4,a5,1
    80003c44:	0cc77663          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003c48:	00e50733          	add	a4,a0,a4
    80003c4c:	00b70023          	sb	a1,0(a4)
    80003c50:	0027871b          	addiw	a4,a5,2
    80003c54:	0ac77e63          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003c58:	00e50733          	add	a4,a0,a4
    80003c5c:	00b70023          	sb	a1,0(a4)
    80003c60:	0037871b          	addiw	a4,a5,3
    80003c64:	0ac77663          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003c68:	00e50733          	add	a4,a0,a4
    80003c6c:	00b70023          	sb	a1,0(a4)
    80003c70:	0047871b          	addiw	a4,a5,4
    80003c74:	08c77e63          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003c78:	00e50733          	add	a4,a0,a4
    80003c7c:	00b70023          	sb	a1,0(a4)
    80003c80:	0057871b          	addiw	a4,a5,5
    80003c84:	08c77663          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003c88:	00e50733          	add	a4,a0,a4
    80003c8c:	00b70023          	sb	a1,0(a4)
    80003c90:	0067871b          	addiw	a4,a5,6
    80003c94:	06c77e63          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003c98:	00e50733          	add	a4,a0,a4
    80003c9c:	00b70023          	sb	a1,0(a4)
    80003ca0:	0077871b          	addiw	a4,a5,7
    80003ca4:	06c77663          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003ca8:	00e50733          	add	a4,a0,a4
    80003cac:	00b70023          	sb	a1,0(a4)
    80003cb0:	0087871b          	addiw	a4,a5,8
    80003cb4:	04c77e63          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003cb8:	00e50733          	add	a4,a0,a4
    80003cbc:	00b70023          	sb	a1,0(a4)
    80003cc0:	0097871b          	addiw	a4,a5,9
    80003cc4:	04c77663          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003cc8:	00e50733          	add	a4,a0,a4
    80003ccc:	00b70023          	sb	a1,0(a4)
    80003cd0:	00a7871b          	addiw	a4,a5,10
    80003cd4:	02c77e63          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003cd8:	00e50733          	add	a4,a0,a4
    80003cdc:	00b70023          	sb	a1,0(a4)
    80003ce0:	00b7871b          	addiw	a4,a5,11
    80003ce4:	02c77663          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003ce8:	00e50733          	add	a4,a0,a4
    80003cec:	00b70023          	sb	a1,0(a4)
    80003cf0:	00c7871b          	addiw	a4,a5,12
    80003cf4:	00c77e63          	bgeu	a4,a2,80003d10 <__memset+0x1c8>
    80003cf8:	00e50733          	add	a4,a0,a4
    80003cfc:	00b70023          	sb	a1,0(a4)
    80003d00:	00d7879b          	addiw	a5,a5,13
    80003d04:	00c7f663          	bgeu	a5,a2,80003d10 <__memset+0x1c8>
    80003d08:	00f507b3          	add	a5,a0,a5
    80003d0c:	00b78023          	sb	a1,0(a5)
    80003d10:	00813403          	ld	s0,8(sp)
    80003d14:	01010113          	addi	sp,sp,16
    80003d18:	00008067          	ret
    80003d1c:	00b00693          	li	a3,11
    80003d20:	e55ff06f          	j	80003b74 <__memset+0x2c>
    80003d24:	00300e93          	li	t4,3
    80003d28:	ea5ff06f          	j	80003bcc <__memset+0x84>
    80003d2c:	00100e93          	li	t4,1
    80003d30:	e9dff06f          	j	80003bcc <__memset+0x84>
    80003d34:	00000e93          	li	t4,0
    80003d38:	e95ff06f          	j	80003bcc <__memset+0x84>
    80003d3c:	00000793          	li	a5,0
    80003d40:	ef9ff06f          	j	80003c38 <__memset+0xf0>
    80003d44:	00200e93          	li	t4,2
    80003d48:	e85ff06f          	j	80003bcc <__memset+0x84>
    80003d4c:	00400e93          	li	t4,4
    80003d50:	e7dff06f          	j	80003bcc <__memset+0x84>
    80003d54:	00500e93          	li	t4,5
    80003d58:	e75ff06f          	j	80003bcc <__memset+0x84>
    80003d5c:	00600e93          	li	t4,6
    80003d60:	e6dff06f          	j	80003bcc <__memset+0x84>

0000000080003d64 <__memmove>:
    80003d64:	ff010113          	addi	sp,sp,-16
    80003d68:	00813423          	sd	s0,8(sp)
    80003d6c:	01010413          	addi	s0,sp,16
    80003d70:	0e060863          	beqz	a2,80003e60 <__memmove+0xfc>
    80003d74:	fff6069b          	addiw	a3,a2,-1
    80003d78:	0006881b          	sext.w	a6,a3
    80003d7c:	0ea5e863          	bltu	a1,a0,80003e6c <__memmove+0x108>
    80003d80:	00758713          	addi	a4,a1,7
    80003d84:	00a5e7b3          	or	a5,a1,a0
    80003d88:	40a70733          	sub	a4,a4,a0
    80003d8c:	0077f793          	andi	a5,a5,7
    80003d90:	00f73713          	sltiu	a4,a4,15
    80003d94:	00174713          	xori	a4,a4,1
    80003d98:	0017b793          	seqz	a5,a5
    80003d9c:	00e7f7b3          	and	a5,a5,a4
    80003da0:	10078863          	beqz	a5,80003eb0 <__memmove+0x14c>
    80003da4:	00900793          	li	a5,9
    80003da8:	1107f463          	bgeu	a5,a6,80003eb0 <__memmove+0x14c>
    80003dac:	0036581b          	srliw	a6,a2,0x3
    80003db0:	fff8081b          	addiw	a6,a6,-1
    80003db4:	02081813          	slli	a6,a6,0x20
    80003db8:	01d85893          	srli	a7,a6,0x1d
    80003dbc:	00858813          	addi	a6,a1,8
    80003dc0:	00058793          	mv	a5,a1
    80003dc4:	00050713          	mv	a4,a0
    80003dc8:	01088833          	add	a6,a7,a6
    80003dcc:	0007b883          	ld	a7,0(a5)
    80003dd0:	00878793          	addi	a5,a5,8
    80003dd4:	00870713          	addi	a4,a4,8
    80003dd8:	ff173c23          	sd	a7,-8(a4)
    80003ddc:	ff0798e3          	bne	a5,a6,80003dcc <__memmove+0x68>
    80003de0:	ff867713          	andi	a4,a2,-8
    80003de4:	02071793          	slli	a5,a4,0x20
    80003de8:	0207d793          	srli	a5,a5,0x20
    80003dec:	00f585b3          	add	a1,a1,a5
    80003df0:	40e686bb          	subw	a3,a3,a4
    80003df4:	00f507b3          	add	a5,a0,a5
    80003df8:	06e60463          	beq	a2,a4,80003e60 <__memmove+0xfc>
    80003dfc:	0005c703          	lbu	a4,0(a1)
    80003e00:	00e78023          	sb	a4,0(a5)
    80003e04:	04068e63          	beqz	a3,80003e60 <__memmove+0xfc>
    80003e08:	0015c603          	lbu	a2,1(a1)
    80003e0c:	00100713          	li	a4,1
    80003e10:	00c780a3          	sb	a2,1(a5)
    80003e14:	04e68663          	beq	a3,a4,80003e60 <__memmove+0xfc>
    80003e18:	0025c603          	lbu	a2,2(a1)
    80003e1c:	00200713          	li	a4,2
    80003e20:	00c78123          	sb	a2,2(a5)
    80003e24:	02e68e63          	beq	a3,a4,80003e60 <__memmove+0xfc>
    80003e28:	0035c603          	lbu	a2,3(a1)
    80003e2c:	00300713          	li	a4,3
    80003e30:	00c781a3          	sb	a2,3(a5)
    80003e34:	02e68663          	beq	a3,a4,80003e60 <__memmove+0xfc>
    80003e38:	0045c603          	lbu	a2,4(a1)
    80003e3c:	00400713          	li	a4,4
    80003e40:	00c78223          	sb	a2,4(a5)
    80003e44:	00e68e63          	beq	a3,a4,80003e60 <__memmove+0xfc>
    80003e48:	0055c603          	lbu	a2,5(a1)
    80003e4c:	00500713          	li	a4,5
    80003e50:	00c782a3          	sb	a2,5(a5)
    80003e54:	00e68663          	beq	a3,a4,80003e60 <__memmove+0xfc>
    80003e58:	0065c703          	lbu	a4,6(a1)
    80003e5c:	00e78323          	sb	a4,6(a5)
    80003e60:	00813403          	ld	s0,8(sp)
    80003e64:	01010113          	addi	sp,sp,16
    80003e68:	00008067          	ret
    80003e6c:	02061713          	slli	a4,a2,0x20
    80003e70:	02075713          	srli	a4,a4,0x20
    80003e74:	00e587b3          	add	a5,a1,a4
    80003e78:	f0f574e3          	bgeu	a0,a5,80003d80 <__memmove+0x1c>
    80003e7c:	02069613          	slli	a2,a3,0x20
    80003e80:	02065613          	srli	a2,a2,0x20
    80003e84:	fff64613          	not	a2,a2
    80003e88:	00e50733          	add	a4,a0,a4
    80003e8c:	00c78633          	add	a2,a5,a2
    80003e90:	fff7c683          	lbu	a3,-1(a5)
    80003e94:	fff78793          	addi	a5,a5,-1
    80003e98:	fff70713          	addi	a4,a4,-1
    80003e9c:	00d70023          	sb	a3,0(a4)
    80003ea0:	fec798e3          	bne	a5,a2,80003e90 <__memmove+0x12c>
    80003ea4:	00813403          	ld	s0,8(sp)
    80003ea8:	01010113          	addi	sp,sp,16
    80003eac:	00008067          	ret
    80003eb0:	02069713          	slli	a4,a3,0x20
    80003eb4:	02075713          	srli	a4,a4,0x20
    80003eb8:	00170713          	addi	a4,a4,1
    80003ebc:	00e50733          	add	a4,a0,a4
    80003ec0:	00050793          	mv	a5,a0
    80003ec4:	0005c683          	lbu	a3,0(a1)
    80003ec8:	00178793          	addi	a5,a5,1
    80003ecc:	00158593          	addi	a1,a1,1
    80003ed0:	fed78fa3          	sb	a3,-1(a5)
    80003ed4:	fee798e3          	bne	a5,a4,80003ec4 <__memmove+0x160>
    80003ed8:	f89ff06f          	j	80003e60 <__memmove+0xfc>

0000000080003edc <__putc>:
    80003edc:	fe010113          	addi	sp,sp,-32
    80003ee0:	00813823          	sd	s0,16(sp)
    80003ee4:	00113c23          	sd	ra,24(sp)
    80003ee8:	02010413          	addi	s0,sp,32
    80003eec:	00050793          	mv	a5,a0
    80003ef0:	fef40593          	addi	a1,s0,-17
    80003ef4:	00100613          	li	a2,1
    80003ef8:	00000513          	li	a0,0
    80003efc:	fef407a3          	sb	a5,-17(s0)
    80003f00:	fffff097          	auipc	ra,0xfffff
    80003f04:	b3c080e7          	jalr	-1220(ra) # 80002a3c <console_write>
    80003f08:	01813083          	ld	ra,24(sp)
    80003f0c:	01013403          	ld	s0,16(sp)
    80003f10:	02010113          	addi	sp,sp,32
    80003f14:	00008067          	ret

0000000080003f18 <__getc>:
    80003f18:	fe010113          	addi	sp,sp,-32
    80003f1c:	00813823          	sd	s0,16(sp)
    80003f20:	00113c23          	sd	ra,24(sp)
    80003f24:	02010413          	addi	s0,sp,32
    80003f28:	fe840593          	addi	a1,s0,-24
    80003f2c:	00100613          	li	a2,1
    80003f30:	00000513          	li	a0,0
    80003f34:	fffff097          	auipc	ra,0xfffff
    80003f38:	ae8080e7          	jalr	-1304(ra) # 80002a1c <console_read>
    80003f3c:	fe844503          	lbu	a0,-24(s0)
    80003f40:	01813083          	ld	ra,24(sp)
    80003f44:	01013403          	ld	s0,16(sp)
    80003f48:	02010113          	addi	sp,sp,32
    80003f4c:	00008067          	ret

0000000080003f50 <console_handler>:
    80003f50:	fe010113          	addi	sp,sp,-32
    80003f54:	00813823          	sd	s0,16(sp)
    80003f58:	00113c23          	sd	ra,24(sp)
    80003f5c:	00913423          	sd	s1,8(sp)
    80003f60:	02010413          	addi	s0,sp,32
    80003f64:	14202773          	csrr	a4,scause
    80003f68:	100027f3          	csrr	a5,sstatus
    80003f6c:	0027f793          	andi	a5,a5,2
    80003f70:	06079e63          	bnez	a5,80003fec <console_handler+0x9c>
    80003f74:	00074c63          	bltz	a4,80003f8c <console_handler+0x3c>
    80003f78:	01813083          	ld	ra,24(sp)
    80003f7c:	01013403          	ld	s0,16(sp)
    80003f80:	00813483          	ld	s1,8(sp)
    80003f84:	02010113          	addi	sp,sp,32
    80003f88:	00008067          	ret
    80003f8c:	0ff77713          	andi	a4,a4,255
    80003f90:	00900793          	li	a5,9
    80003f94:	fef712e3          	bne	a4,a5,80003f78 <console_handler+0x28>
    80003f98:	ffffe097          	auipc	ra,0xffffe
    80003f9c:	6dc080e7          	jalr	1756(ra) # 80002674 <plic_claim>
    80003fa0:	00a00793          	li	a5,10
    80003fa4:	00050493          	mv	s1,a0
    80003fa8:	02f50c63          	beq	a0,a5,80003fe0 <console_handler+0x90>
    80003fac:	fc0506e3          	beqz	a0,80003f78 <console_handler+0x28>
    80003fb0:	00050593          	mv	a1,a0
    80003fb4:	00000517          	auipc	a0,0x0
    80003fb8:	19450513          	addi	a0,a0,404 # 80004148 <CONSOLE_STATUS+0x138>
    80003fbc:	fffff097          	auipc	ra,0xfffff
    80003fc0:	afc080e7          	jalr	-1284(ra) # 80002ab8 <__printf>
    80003fc4:	01013403          	ld	s0,16(sp)
    80003fc8:	01813083          	ld	ra,24(sp)
    80003fcc:	00048513          	mv	a0,s1
    80003fd0:	00813483          	ld	s1,8(sp)
    80003fd4:	02010113          	addi	sp,sp,32
    80003fd8:	ffffe317          	auipc	t1,0xffffe
    80003fdc:	6d430067          	jr	1748(t1) # 800026ac <plic_complete>
    80003fe0:	fffff097          	auipc	ra,0xfffff
    80003fe4:	3e0080e7          	jalr	992(ra) # 800033c0 <uartintr>
    80003fe8:	fddff06f          	j	80003fc4 <console_handler+0x74>
    80003fec:	00000517          	auipc	a0,0x0
    80003ff0:	25c50513          	addi	a0,a0,604 # 80004248 <digits+0x78>
    80003ff4:	fffff097          	auipc	ra,0xfffff
    80003ff8:	a68080e7          	jalr	-1432(ra) # 80002a5c <panic>
    80003ffc:	0000                	unimp
	...
