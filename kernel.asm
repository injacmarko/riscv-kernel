
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	8c813103          	ld	sp,-1848(sp) # 800058c8 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	779010ef          	jal	ra,80001f94 <start>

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
    80001094:	521000ef          	jal	ra,80001db4 <set_sp>

    #dozvoli spoljasnje prekide
    li t0, 512
    80001098:	20000293          	li	t0,512
    csrc sie, t0
    8000109c:	1042b073          	csrc	sie,t0
    csrsi sstatus, 2
    800010a0:	10016073          	csrsi	sstatus,2

    call trap_dispatch
    800010a4:	54d000ef          	jal	ra,80001df0 <trap_dispatch>

    #zabrani spoljasnje prekide
    csrci sstatus, 2
    800010a8:	10017073          	csrci	sstatus,2
    li t0, 512
    800010ac:	20000293          	li	t0,512
    csrs sie, t0
    800010b0:	1042a073          	csrs	sie,t0

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    800010b4:	4c5000ef          	jal	ra,80001d78 <get_sp>
    mv sp, a0
    800010b8:	00050113          	mv	sp,a0

    #load context
    ld t1, 240(sp)
    800010bc:	0f013303          	ld	t1,240(sp)
    ld t2, 232(sp)
    800010c0:	0e813383          	ld	t2,232(sp)
    csrw sstatus, t2
    800010c4:	10039073          	csrw	sstatus,t2
    csrw sepc, t1
    800010c8:	14131073          	csrw	sepc,t1
    ld ra, 224(sp)
    800010cc:	0e013083          	ld	ra,224(sp)
    ld s11, 216(sp)
    800010d0:	0d813d83          	ld	s11,216(sp)
    ld s10, 208(sp)
    800010d4:	0d013d03          	ld	s10,208(sp)
    ld s9, 200(sp)
    800010d8:	0c813c83          	ld	s9,200(sp)
    ld s8, 192(sp)
    800010dc:	0c013c03          	ld	s8,192(sp)
    ld s7, 184(sp)
    800010e0:	0b813b83          	ld	s7,184(sp)
    ld s6, 176(sp)
    800010e4:	0b013b03          	ld	s6,176(sp)
    ld s5, 168(sp)
    800010e8:	0a813a83          	ld	s5,168(sp)
    ld s4, 160(sp)
    800010ec:	0a013a03          	ld	s4,160(sp)
    ld s3, 152(sp)
    800010f0:	09813983          	ld	s3,152(sp)
    ld s2, 144(sp)
    800010f4:	09013903          	ld	s2,144(sp)
    ld s1, 136(sp)
    800010f8:	08813483          	ld	s1,136(sp)
    ld s0, 128(sp)
    800010fc:	08013403          	ld	s0,128(sp)
    ld t6, 120(sp)
    80001100:	07813f83          	ld	t6,120(sp)
    ld t5, 112(sp)
    80001104:	07013f03          	ld	t5,112(sp)
    ld t4, 104(sp)
    80001108:	06813e83          	ld	t4,104(sp)
    ld t3, 96(sp)
    8000110c:	06013e03          	ld	t3,96(sp)
    ld t2, 88(sp)
    80001110:	05813383          	ld	t2,88(sp)
    ld t1, 80(sp)
    80001114:	05013303          	ld	t1,80(sp)
    ld t0, 72(sp)
    80001118:	04813283          	ld	t0,72(sp)
    ld a7, 64(sp)
    8000111c:	04013883          	ld	a7,64(sp)
    ld a6, 56(sp)
    80001120:	03813803          	ld	a6,56(sp)
    ld a5, 48(sp)
    80001124:	03013783          	ld	a5,48(sp)
    ld a4, 40(sp)
    80001128:	02813703          	ld	a4,40(sp)
    ld a3, 32(sp)
    8000112c:	02013683          	ld	a3,32(sp)
    ld a2, 24(sp)
    80001130:	01813603          	ld	a2,24(sp)
    ld a1, 16(sp)
    80001134:	01013583          	ld	a1,16(sp)
    ld a0, 8(sp)
    80001138:	00813503          	ld	a0,8(sp)
    addi sp, sp, 256
    8000113c:	10010113          	addi	sp,sp,256
    80001140:	10200073          	sret

0000000080001144 <syscall>:
#include "../h/syscall_c.h"
#include "../h/kernel/MemoryAllocator.h"

extern "C" uint64 syscall(uint64 a0, uint64 a1 = 0, uint64 a2 = 0, uint64 a3 = 0, uint64 a4 = 0, uint64 a5 = 0, uint64 a6 = 0, uint64 a7 = 0) {
    80001144:	ff010113          	addi	sp,sp,-16
    80001148:	00813423          	sd	s0,8(sp)
    8000114c:	01010413          	addi	s0,sp,16
    asm volatile("ecall");
    80001150:	00000073          	ecall
    return a0;
}
    80001154:	00813403          	ld	s0,8(sp)
    80001158:	01010113          	addi	sp,sp,16
    8000115c:	00008067          	ret

0000000080001160 <mem_alloc>:

void* mem_alloc(size_t size) {
    80001160:	ff010113          	addi	sp,sp,-16
    80001164:	00113423          	sd	ra,8(sp)
    80001168:	00813023          	sd	s0,0(sp)
    8000116c:	01010413          	addi	s0,sp,16
    return (void*)syscall(0x1, MemoryAllocator::blockify(size + 16)); // +16 se dodaje zbog header-a
    80001170:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001174:	00000097          	auipc	ra,0x0
    80001178:	4c8080e7          	jalr	1224(ra) # 8000163c <_ZN15MemoryAllocator8blockifyEm>
    8000117c:	00050593          	mv	a1,a0
    80001180:	00000893          	li	a7,0
    80001184:	00000813          	li	a6,0
    80001188:	00000793          	li	a5,0
    8000118c:	00000713          	li	a4,0
    80001190:	00000693          	li	a3,0
    80001194:	00000613          	li	a2,0
    80001198:	00100513          	li	a0,1
    8000119c:	00000097          	auipc	ra,0x0
    800011a0:	fa8080e7          	jalr	-88(ra) # 80001144 <syscall>
}
    800011a4:	00813083          	ld	ra,8(sp)
    800011a8:	00013403          	ld	s0,0(sp)
    800011ac:	01010113          	addi	sp,sp,16
    800011b0:	00008067          	ret

00000000800011b4 <mem_free>:

int mem_free(void* start) {
    800011b4:	ff010113          	addi	sp,sp,-16
    800011b8:	00113423          	sd	ra,8(sp)
    800011bc:	00813023          	sd	s0,0(sp)
    800011c0:	01010413          	addi	s0,sp,16
    800011c4:	00050593          	mv	a1,a0
    return (int)syscall(0x2, (uint64)start);
    800011c8:	00000893          	li	a7,0
    800011cc:	00000813          	li	a6,0
    800011d0:	00000793          	li	a5,0
    800011d4:	00000713          	li	a4,0
    800011d8:	00000693          	li	a3,0
    800011dc:	00000613          	li	a2,0
    800011e0:	00200513          	li	a0,2
    800011e4:	00000097          	auipc	ra,0x0
    800011e8:	f60080e7          	jalr	-160(ra) # 80001144 <syscall>
}
    800011ec:	0005051b          	sext.w	a0,a0
    800011f0:	00813083          	ld	ra,8(sp)
    800011f4:	00013403          	ld	s0,0(sp)
    800011f8:	01010113          	addi	sp,sp,16
    800011fc:	00008067          	ret

0000000080001200 <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    80001200:	fd010113          	addi	sp,sp,-48
    80001204:	02113423          	sd	ra,40(sp)
    80001208:	02813023          	sd	s0,32(sp)
    8000120c:	00913c23          	sd	s1,24(sp)
    80001210:	01213823          	sd	s2,16(sp)
    80001214:	01313423          	sd	s3,8(sp)
    80001218:	03010413          	addi	s0,sp,48
    8000121c:	00050493          	mv	s1,a0
    80001220:	00058913          	mv	s2,a1
    80001224:	00060993          	mv	s3,a2
    void* stack = MemoryAllocator::allocateStack();
    80001228:	00000097          	auipc	ra,0x0
    8000122c:	60c080e7          	jalr	1548(ra) # 80001834 <_ZN15MemoryAllocator13allocateStackEv>
    80001230:	00050713          	mv	a4,a0
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg, (uint64)stack);
    80001234:	00000893          	li	a7,0
    80001238:	00000813          	li	a6,0
    8000123c:	00000793          	li	a5,0
    80001240:	00098693          	mv	a3,s3
    80001244:	00090613          	mv	a2,s2
    80001248:	00048593          	mv	a1,s1
    8000124c:	01100513          	li	a0,17
    80001250:	00000097          	auipc	ra,0x0
    80001254:	ef4080e7          	jalr	-268(ra) # 80001144 <syscall>
}
    80001258:	0005051b          	sext.w	a0,a0
    8000125c:	02813083          	ld	ra,40(sp)
    80001260:	02013403          	ld	s0,32(sp)
    80001264:	01813483          	ld	s1,24(sp)
    80001268:	01013903          	ld	s2,16(sp)
    8000126c:	00813983          	ld	s3,8(sp)
    80001270:	03010113          	addi	sp,sp,48
    80001274:	00008067          	ret

0000000080001278 <thread_exit>:

int thread_exit() {
    80001278:	ff010113          	addi	sp,sp,-16
    8000127c:	00113423          	sd	ra,8(sp)
    80001280:	00813023          	sd	s0,0(sp)
    80001284:	01010413          	addi	s0,sp,16
    return (int)syscall(0x12);
    80001288:	00000893          	li	a7,0
    8000128c:	00000813          	li	a6,0
    80001290:	00000793          	li	a5,0
    80001294:	00000713          	li	a4,0
    80001298:	00000693          	li	a3,0
    8000129c:	00000613          	li	a2,0
    800012a0:	00000593          	li	a1,0
    800012a4:	01200513          	li	a0,18
    800012a8:	00000097          	auipc	ra,0x0
    800012ac:	e9c080e7          	jalr	-356(ra) # 80001144 <syscall>
}
    800012b0:	0005051b          	sext.w	a0,a0
    800012b4:	00813083          	ld	ra,8(sp)
    800012b8:	00013403          	ld	s0,0(sp)
    800012bc:	01010113          	addi	sp,sp,16
    800012c0:	00008067          	ret

00000000800012c4 <thread_dispatch>:

void thread_dispatch() {
    800012c4:	ff010113          	addi	sp,sp,-16
    800012c8:	00113423          	sd	ra,8(sp)
    800012cc:	00813023          	sd	s0,0(sp)
    800012d0:	01010413          	addi	s0,sp,16
    syscall(0x13);
    800012d4:	00000893          	li	a7,0
    800012d8:	00000813          	li	a6,0
    800012dc:	00000793          	li	a5,0
    800012e0:	00000713          	li	a4,0
    800012e4:	00000693          	li	a3,0
    800012e8:	00000613          	li	a2,0
    800012ec:	00000593          	li	a1,0
    800012f0:	01300513          	li	a0,19
    800012f4:	00000097          	auipc	ra,0x0
    800012f8:	e50080e7          	jalr	-432(ra) # 80001144 <syscall>
}
    800012fc:	00813083          	ld	ra,8(sp)
    80001300:	00013403          	ld	s0,0(sp)
    80001304:	01010113          	addi	sp,sp,16
    80001308:	00008067          	ret

000000008000130c <_ZN7KThread7wrapperEPS_>:
KThread* KThread::running = nullptr;
time_t KThread::timeLeft = 0;

int KThread::lockLevel = 0;

void KThread::wrapper(KThread* t) {
    8000130c:	ff010113          	addi	sp,sp,-16
    80001310:	00113423          	sd	ra,8(sp)
    80001314:	00813023          	sd	s0,0(sp)
    80001318:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    8000131c:	01053783          	ld	a5,16(a0)
    80001320:	01853503          	ld	a0,24(a0)
    80001324:	000780e7          	jalr	a5
    thread_exit();
    80001328:	00000097          	auipc	ra,0x0
    8000132c:	f50080e7          	jalr	-176(ra) # 80001278 <thread_exit>
}
    80001330:	00813083          	ld	ra,8(sp)
    80001334:	00013403          	ld	s0,0(sp)
    80001338:	01010113          	addi	sp,sp,16
    8000133c:	00008067          	ret

0000000080001340 <_ZN7KThread10threadExitEv>:

int KThread::threadExit() {
    80001340:	fe010113          	addi	sp,sp,-32
    80001344:	00113c23          	sd	ra,24(sp)
    80001348:	00813823          	sd	s0,16(sp)
    8000134c:	00913423          	sd	s1,8(sp)
    80001350:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001354:	00004797          	auipc	a5,0x4
    80001358:	5dc7b783          	ld	a5,1500(a5) # 80005930 <_ZN7KThread7runningE>
    8000135c:	0087b503          	ld	a0,8(a5)
    80001360:	00000097          	auipc	ra,0x0
    80001364:	518080e7          	jalr	1304(ra) # 80001878 <_ZN15MemoryAllocator7memFreeEPv>
    80001368:	04051263          	bnez	a0,800013ac <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    8000136c:	00004517          	auipc	a0,0x4
    80001370:	5c453503          	ld	a0,1476(a0) # 80005930 <_ZN7KThread7runningE>
    80001374:	00000097          	auipc	ra,0x0
    80001378:	504080e7          	jalr	1284(ra) # 80001878 <_ZN15MemoryAllocator7memFreeEPv>
    8000137c:	00050493          	mv	s1,a0
    80001380:	02051a63          	bnez	a0,800013b4 <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    80001384:	00004797          	auipc	a5,0x4
    80001388:	5a07b623          	sd	zero,1452(a5) # 80005930 <_ZN7KThread7runningE>

    Scheduler::yield();
    8000138c:	00000097          	auipc	ra,0x0
    80001390:	248080e7          	jalr	584(ra) # 800015d4 <_ZN9Scheduler5yieldEv>
    return 0;
}
    80001394:	00048513          	mv	a0,s1
    80001398:	01813083          	ld	ra,24(sp)
    8000139c:	01013403          	ld	s0,16(sp)
    800013a0:	00813483          	ld	s1,8(sp)
    800013a4:	02010113          	addi	sp,sp,32
    800013a8:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    800013ac:	fff00493          	li	s1,-1
    800013b0:	fe5ff06f          	j	80001394 <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    800013b4:	ffe00493          	li	s1,-2
    800013b8:	fddff06f          	j	80001394 <_ZN7KThread10threadExitEv+0x54>

00000000800013bc <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    800013bc:	fd010113          	addi	sp,sp,-48
    800013c0:	02113423          	sd	ra,40(sp)
    800013c4:	02813023          	sd	s0,32(sp)
    800013c8:	00913c23          	sd	s1,24(sp)
    800013cc:	01213823          	sd	s2,16(sp)
    800013d0:	01313423          	sd	s3,8(sp)
    800013d4:	01413023          	sd	s4,0(sp)
    800013d8:	03010413          	addi	s0,sp,48
    800013dc:	00050913          	mv	s2,a0
    800013e0:	00058a13          	mv	s4,a1
    800013e4:	00060993          	mv	s3,a2
    800013e8:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    800013ec:	03000513          	li	a0,48
    800013f0:	00000097          	auipc	ra,0x0
    800013f4:	24c080e7          	jalr	588(ra) # 8000163c <_ZN15MemoryAllocator8blockifyEm>
    800013f8:	00000097          	auipc	ra,0x0
    800013fc:	2e8080e7          	jalr	744(ra) # 800016e0 <_ZN15MemoryAllocator8memAllocEm>
    80001400:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    80001404:	08050463          	beqz	a0,8000148c <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xd0>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    80001408:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    8000140c:	fffff7b7          	lui	a5,0xfffff
    80001410:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff8410>
    80001414:	00f487b3          	add	a5,s1,a5
    80001418:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    8000141c:	01453823          	sd	s4,16(a0)
    t->arg = arg;
    80001420:	01353c23          	sd	s3,24(a0)
    t->nextReady = nullptr;
    80001424:	02053023          	sd	zero,32(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    80001428:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    8000142c:	00000797          	auipc	a5,0x0
    80001430:	ee078793          	addi	a5,a5,-288 # 8000130c <_ZN7KThread7wrapperEPS_>
    80001434:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    80001438:	02000793          	li	a5,32
    8000143c:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001440:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    80001444:	fe843c23          	sd	s0,-8(s0)
    80001448:	f0040413          	addi	s0,s0,-256
    8000144c:	0e943823          	sd	s1,240(s0)
    80001450:	0f243423          	sd	s2,232(s0)
    80001454:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    80001458:	00040793          	mv	a5,s0
    8000145c:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    80001460:	00000097          	auipc	ra,0x0
    80001464:	09c080e7          	jalr	156(ra) # 800014fc <_ZN9Scheduler3putEP7KThread>
    return 0;
    80001468:	00000513          	li	a0,0
}
    8000146c:	02813083          	ld	ra,40(sp)
    80001470:	02013403          	ld	s0,32(sp)
    80001474:	01813483          	ld	s1,24(sp)
    80001478:	01013903          	ld	s2,16(sp)
    8000147c:	00813983          	ld	s3,8(sp)
    80001480:	00013a03          	ld	s4,0(sp)
    80001484:	03010113          	addi	sp,sp,48
    80001488:	00008067          	ret
    if (*handle == nullptr) return -1;
    8000148c:	fff00513          	li	a0,-1
    80001490:	fddff06f          	j	8000146c <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xb0>

0000000080001494 <_ZN7KThread4lockEv>:

void KThread::lock() {
    80001494:	ff010113          	addi	sp,sp,-16
    80001498:	00813423          	sd	s0,8(sp)
    8000149c:	01010413          	addi	s0,sp,16
    // Maskiranje prekida omogucava atomicnost operacije
    lockLevel++;
    800014a0:	00004717          	auipc	a4,0x4
    800014a4:	49070713          	addi	a4,a4,1168 # 80005930 <_ZN7KThread7runningE>
    800014a8:	00872783          	lw	a5,8(a4)
    800014ac:	0017879b          	addiw	a5,a5,1
    800014b0:	00f72423          	sw	a5,8(a4)
    asm volatile("csrci sstatus, 2");
    800014b4:	10017073          	csrci	sstatus,2
}
    800014b8:	00813403          	ld	s0,8(sp)
    800014bc:	01010113          	addi	sp,sp,16
    800014c0:	00008067          	ret

00000000800014c4 <_ZN7KThread6unlockEv>:

void KThread::unlock() {
    800014c4:	ff010113          	addi	sp,sp,-16
    800014c8:	00813423          	sd	s0,8(sp)
    800014cc:	01010413          	addi	s0,sp,16
    if (--lockLevel) asm volatile("csrsi sstatus, 2");
    800014d0:	00004717          	auipc	a4,0x4
    800014d4:	46070713          	addi	a4,a4,1120 # 80005930 <_ZN7KThread7runningE>
    800014d8:	00872783          	lw	a5,8(a4)
    800014dc:	fff7879b          	addiw	a5,a5,-1
    800014e0:	0007869b          	sext.w	a3,a5
    800014e4:	00f72423          	sw	a5,8(a4)
    800014e8:	00068463          	beqz	a3,800014f0 <_ZN7KThread6unlockEv+0x2c>
    800014ec:	10016073          	csrsi	sstatus,2
    800014f0:	00813403          	ld	s0,8(sp)
    800014f4:	01010113          	addi	sp,sp,16
    800014f8:	00008067          	ret

00000000800014fc <_ZN9Scheduler3putEP7KThread>:
    KThread::running = get();
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    KThread::unlock();
}

void Scheduler::put(KThread* t) {
    800014fc:	fe010113          	addi	sp,sp,-32
    80001500:	00113c23          	sd	ra,24(sp)
    80001504:	00813823          	sd	s0,16(sp)
    80001508:	00913423          	sd	s1,8(sp)
    8000150c:	02010413          	addi	s0,sp,32
    80001510:	00050493          	mv	s1,a0
    KThread::lock();
    80001514:	00000097          	auipc	ra,0x0
    80001518:	f80080e7          	jalr	-128(ra) # 80001494 <_ZN7KThread4lockEv>
    if (t == nullptr) return;
    8000151c:	02048663          	beqz	s1,80001548 <_ZN9Scheduler3putEP7KThread+0x4c>
    if (readyHead == nullptr) {
    80001520:	00004797          	auipc	a5,0x4
    80001524:	4287b783          	ld	a5,1064(a5) # 80005948 <_ZN9Scheduler9readyHeadE>
    80001528:	02078a63          	beqz	a5,8000155c <_ZN9Scheduler3putEP7KThread+0x60>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    8000152c:	00004797          	auipc	a5,0x4
    80001530:	41c78793          	addi	a5,a5,1052 # 80005948 <_ZN9Scheduler9readyHeadE>
    80001534:	0087b703          	ld	a4,8(a5)
    80001538:	02973023          	sd	s1,32(a4)
        readyTail = t;
    8000153c:	0097b423          	sd	s1,8(a5)
    }
    KThread::unlock();
    80001540:	00000097          	auipc	ra,0x0
    80001544:	f84080e7          	jalr	-124(ra) # 800014c4 <_ZN7KThread6unlockEv>
}
    80001548:	01813083          	ld	ra,24(sp)
    8000154c:	01013403          	ld	s0,16(sp)
    80001550:	00813483          	ld	s1,8(sp)
    80001554:	02010113          	addi	sp,sp,32
    80001558:	00008067          	ret
        readyHead = readyTail = t;
    8000155c:	00004797          	auipc	a5,0x4
    80001560:	3ec78793          	addi	a5,a5,1004 # 80005948 <_ZN9Scheduler9readyHeadE>
    80001564:	0097b423          	sd	s1,8(a5)
    80001568:	0097b023          	sd	s1,0(a5)
    8000156c:	fd5ff06f          	j	80001540 <_ZN9Scheduler3putEP7KThread+0x44>

0000000080001570 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    80001570:	fe010113          	addi	sp,sp,-32
    80001574:	00113c23          	sd	ra,24(sp)
    80001578:	00813823          	sd	s0,16(sp)
    8000157c:	00913423          	sd	s1,8(sp)
    80001580:	02010413          	addi	s0,sp,32
    KThread::lock();
    80001584:	00000097          	auipc	ra,0x0
    80001588:	f10080e7          	jalr	-240(ra) # 80001494 <_ZN7KThread4lockEv>
    if (readyHead == nullptr) {
    8000158c:	00004497          	auipc	s1,0x4
    80001590:	3bc4b483          	ld	s1,956(s1) # 80005948 <_ZN9Scheduler9readyHeadE>
    80001594:	02048a63          	beqz	s1,800015c8 <_ZN9Scheduler3getEv+0x58>
        KThread::unlock();
        return nullptr;
    }

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    80001598:	0204b783          	ld	a5,32(s1)
    8000159c:	00004717          	auipc	a4,0x4
    800015a0:	3af73623          	sd	a5,940(a4) # 80005948 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    800015a4:	0204b023          	sd	zero,32(s1)
    KThread::unlock();
    800015a8:	00000097          	auipc	ra,0x0
    800015ac:	f1c080e7          	jalr	-228(ra) # 800014c4 <_ZN7KThread6unlockEv>
    return ret;
}
    800015b0:	00048513          	mv	a0,s1
    800015b4:	01813083          	ld	ra,24(sp)
    800015b8:	01013403          	ld	s0,16(sp)
    800015bc:	00813483          	ld	s1,8(sp)
    800015c0:	02010113          	addi	sp,sp,32
    800015c4:	00008067          	ret
        KThread::unlock();
    800015c8:	00000097          	auipc	ra,0x0
    800015cc:	efc080e7          	jalr	-260(ra) # 800014c4 <_ZN7KThread6unlockEv>
        return nullptr;
    800015d0:	fe1ff06f          	j	800015b0 <_ZN9Scheduler3getEv+0x40>

00000000800015d4 <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    800015d4:	fe010113          	addi	sp,sp,-32
    800015d8:	00113c23          	sd	ra,24(sp)
    800015dc:	00813823          	sd	s0,16(sp)
    800015e0:	00913423          	sd	s1,8(sp)
    800015e4:	02010413          	addi	s0,sp,32
    KThread::lock();
    800015e8:	00000097          	auipc	ra,0x0
    800015ec:	eac080e7          	jalr	-340(ra) # 80001494 <_ZN7KThread4lockEv>
    put(KThread::running);
    800015f0:	00004497          	auipc	s1,0x4
    800015f4:	2f84b483          	ld	s1,760(s1) # 800058e8 <_GLOBAL_OFFSET_TABLE_+0x38>
    800015f8:	0004b503          	ld	a0,0(s1)
    800015fc:	00000097          	auipc	ra,0x0
    80001600:	f00080e7          	jalr	-256(ra) # 800014fc <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001604:	00000097          	auipc	ra,0x0
    80001608:	f6c080e7          	jalr	-148(ra) # 80001570 <_ZN9Scheduler3getEv>
    8000160c:	00a4b023          	sd	a0,0(s1)
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001610:	00004797          	auipc	a5,0x4
    80001614:	2d07b783          	ld	a5,720(a5) # 800058e0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001618:	00200713          	li	a4,2
    8000161c:	00e7b023          	sd	a4,0(a5)
    KThread::unlock();
    80001620:	00000097          	auipc	ra,0x0
    80001624:	ea4080e7          	jalr	-348(ra) # 800014c4 <_ZN7KThread6unlockEv>
}
    80001628:	01813083          	ld	ra,24(sp)
    8000162c:	01013403          	ld	s0,16(sp)
    80001630:	00813483          	ld	s1,8(sp)
    80001634:	02010113          	addi	sp,sp,32
    80001638:	00008067          	ret

000000008000163c <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    8000163c:	ff010113          	addi	sp,sp,-16
    80001640:	00813423          	sd	s0,8(sp)
    80001644:	01010413          	addi	s0,sp,16
    return (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80001648:	03f50513          	addi	a0,a0,63
}
    8000164c:	00655513          	srli	a0,a0,0x6
    80001650:	00813403          	ld	s0,8(sp)
    80001654:	01010113          	addi	sp,sp,16
    80001658:	00008067          	ret

000000008000165c <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    8000165c:	ff010113          	addi	sp,sp,-16
    80001660:	00813423          	sd	s0,8(sp)
    80001664:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001668:	00004797          	auipc	a5,0x4
    8000166c:	2507b783          	ld	a5,592(a5) # 800058b8 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001670:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001674:	00004717          	auipc	a4,0x4
    80001678:	26473703          	ld	a4,612(a4) # 800058d8 <_GLOBAL_OFFSET_TABLE_+0x28>
    8000167c:	00073703          	ld	a4,0(a4)
    80001680:	40f70733          	sub	a4,a4,a5
    80001684:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    80001688:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    8000168c:	00004717          	auipc	a4,0x4
    80001690:	2cf73a23          	sd	a5,724(a4) # 80005960 <_ZN15MemoryAllocator6fmHeadE>
}
    80001694:	00813403          	ld	s0,8(sp)
    80001698:	01010113          	addi	sp,sp,16
    8000169c:	00008067          	ret

00000000800016a0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    800016a0:	ff010113          	addi	sp,sp,-16
    800016a4:	00813423          	sd	s0,8(sp)
    800016a8:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    800016ac:	02050463          	beqz	a0,800016d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    800016b0:	02058263          	beqz	a1,800016d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    800016b4:	00053783          	ld	a5,0(a0)
    800016b8:	00f50733          	add	a4,a0,a5
    800016bc:	00b71c63          	bne	a4,a1,800016d4 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    800016c0:	0085b703          	ld	a4,8(a1)
    800016c4:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    800016c8:	0005b703          	ld	a4,0(a1)
    800016cc:	00e787b3          	add	a5,a5,a4
    800016d0:	00f53023          	sd	a5,0(a0)
}
    800016d4:	00813403          	ld	s0,8(sp)
    800016d8:	01010113          	addi	sp,sp,16
    800016dc:	00008067          	ret

00000000800016e0 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    800016e0:	fd010113          	addi	sp,sp,-48
    800016e4:	02113423          	sd	ra,40(sp)
    800016e8:	02813023          	sd	s0,32(sp)
    800016ec:	00913c23          	sd	s1,24(sp)
    800016f0:	01213823          	sd	s2,16(sp)
    800016f4:	01313423          	sd	s3,8(sp)
    800016f8:	01413023          	sd	s4,0(sp)
    800016fc:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001700:	12050663          	beqz	a0,8000182c <_ZN15MemoryAllocator8memAllocEm+0x14c>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001704:	00651913          	slli	s2,a0,0x6
    FreeMem* fm = fmHead;
    80001708:	00004497          	auipc	s1,0x4
    8000170c:	2584b483          	ld	s1,600(s1) # 80005960 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001710:	00004797          	auipc	a5,0x4
    80001714:	1c87b783          	ld	a5,456(a5) # 800058d8 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001718:	0007b983          	ld	s3,0(a5)
    8000171c:	00004797          	auipc	a5,0x4
    80001720:	19c7b783          	ld	a5,412(a5) # 800058b8 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001724:	0007b783          	ld	a5,0(a5)
    80001728:	40f989b3          	sub	s3,s3,a5
    8000172c:	00198993          	addi	s3,s3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;

    KThread::lock();
    80001730:	00000097          	auipc	ra,0x0
    80001734:	d64080e7          	jalr	-668(ra) # 80001494 <_ZN7KThread4lockEv>
    FreeMem* bf_prev = nullptr;
    80001738:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    8000173c:	00000a13          	li	s4,0
    FreeMem* fm_prev = nullptr;
    80001740:	00000713          	li	a4,0
    80001744:	00c0006f          	j	80001750 <_ZN15MemoryAllocator8memAllocEm+0x70>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001748:	00048713          	mv	a4,s1
        fm = fm->next;
    8000174c:	0084b483          	ld	s1,8(s1)
    while (fm) {
    80001750:	02048263          	beqz	s1,80001774 <_ZN15MemoryAllocator8memAllocEm+0x94>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001754:	0004b783          	ld	a5,0(s1)
    80001758:	ff27e8e3          	bltu	a5,s2,80001748 <_ZN15MemoryAllocator8memAllocEm+0x68>
    8000175c:	412787b3          	sub	a5,a5,s2
    80001760:	ff37f4e3          	bgeu	a5,s3,80001748 <_ZN15MemoryAllocator8memAllocEm+0x68>
            bf_prev = fm_prev;
    80001764:	00070513          	mv	a0,a4
            best_fit = fm;
    80001768:	00048a13          	mv	s4,s1
            diff = fm->size - bsize;
    8000176c:	00078993          	mv	s3,a5
    80001770:	fd9ff06f          	j	80001748 <_ZN15MemoryAllocator8memAllocEm+0x68>
    }

    if (!best_fit) {
    80001774:	000a0e63          	beqz	s4,80001790 <_ZN15MemoryAllocator8memAllocEm+0xb0>
        KThread::unlock();
        return nullptr;
    }

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001778:	00f00793          	li	a5,15
    8000177c:	0337e863          	bltu	a5,s3,800017ac <_ZN15MemoryAllocator8memAllocEm+0xcc>
        if (bf_prev) bf_prev->next = best_fit->next;
    80001780:	00050e63          	beqz	a0,8000179c <_ZN15MemoryAllocator8memAllocEm+0xbc>
    80001784:	008a3783          	ld	a5,8(s4)
    80001788:	00f53423          	sd	a5,8(a0)
    8000178c:	0540006f          	j	800017e0 <_ZN15MemoryAllocator8memAllocEm+0x100>
        KThread::unlock();
    80001790:	00000097          	auipc	ra,0x0
    80001794:	d34080e7          	jalr	-716(ra) # 800014c4 <_ZN7KThread6unlockEv>
        return nullptr;
    80001798:	0640006f          	j	800017fc <_ZN15MemoryAllocator8memAllocEm+0x11c>
        else fmHead = best_fit->next;
    8000179c:	008a3783          	ld	a5,8(s4)
    800017a0:	00004717          	auipc	a4,0x4
    800017a4:	1cf73023          	sd	a5,448(a4) # 80005960 <_ZN15MemoryAllocator6fmHeadE>
    800017a8:	0380006f          	j	800017e0 <_ZN15MemoryAllocator8memAllocEm+0x100>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800017ac:	012a04b3          	add	s1,s4,s2
        remainder->size = diff;
    800017b0:	0134b023          	sd	s3,0(s1)
        if (bf_prev) bf_prev->next = remainder;
    800017b4:	06050663          	beqz	a0,80001820 <_ZN15MemoryAllocator8memAllocEm+0x140>
    800017b8:	00953423          	sd	s1,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    800017bc:	008a3783          	ld	a5,8(s4)
    800017c0:	00f4b423          	sd	a5,8(s1)

        tryMerge(bf_prev, remainder);
    800017c4:	00048593          	mv	a1,s1
    800017c8:	00000097          	auipc	ra,0x0
    800017cc:	ed8080e7          	jalr	-296(ra) # 800016a0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    800017d0:	0084b583          	ld	a1,8(s1)
    800017d4:	00048513          	mv	a0,s1
    800017d8:	00000097          	auipc	ra,0x0
    800017dc:	ec8080e7          	jalr	-312(ra) # 800016a0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    800017e0:	012a3023          	sd	s2,0(s4)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    800017e4:	00004797          	auipc	a5,0x4
    800017e8:	83c7b783          	ld	a5,-1988(a5) # 80005020 <CONSOLE_STATUS+0x10>
    800017ec:	00fa3423          	sd	a5,8(s4)
    alloc = (uint64*)alloc + 1;
    800017f0:	010a0a13          	addi	s4,s4,16
    KThread::unlock();
    800017f4:	00000097          	auipc	ra,0x0
    800017f8:	cd0080e7          	jalr	-816(ra) # 800014c4 <_ZN7KThread6unlockEv>
    return alloc;
}
    800017fc:	000a0513          	mv	a0,s4
    80001800:	02813083          	ld	ra,40(sp)
    80001804:	02013403          	ld	s0,32(sp)
    80001808:	01813483          	ld	s1,24(sp)
    8000180c:	01013903          	ld	s2,16(sp)
    80001810:	00813983          	ld	s3,8(sp)
    80001814:	00013a03          	ld	s4,0(sp)
    80001818:	03010113          	addi	sp,sp,48
    8000181c:	00008067          	ret
        else fmHead = remainder;
    80001820:	00004797          	auipc	a5,0x4
    80001824:	1497b023          	sd	s1,320(a5) # 80005960 <_ZN15MemoryAllocator6fmHeadE>
    80001828:	f95ff06f          	j	800017bc <_ZN15MemoryAllocator8memAllocEm+0xdc>
    if (size == 0) return nullptr;
    8000182c:	00000a13          	li	s4,0
    80001830:	fcdff06f          	j	800017fc <_ZN15MemoryAllocator8memAllocEm+0x11c>

0000000080001834 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001834:	ff010113          	addi	sp,sp,-16
    80001838:	00113423          	sd	ra,8(sp)
    8000183c:	00813023          	sd	s0,0(sp)
    80001840:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    80001844:	00001537          	lui	a0,0x1
    80001848:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    8000184c:	00000097          	auipc	ra,0x0
    80001850:	df0080e7          	jalr	-528(ra) # 8000163c <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001854:	00000097          	auipc	ra,0x0
    80001858:	e8c080e7          	jalr	-372(ra) # 800016e0 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    8000185c:	ff053783          	ld	a5,-16(a0)
    80001860:	00f50533          	add	a0,a0,a5
}
    80001864:	ff050513          	addi	a0,a0,-16
    80001868:	00813083          	ld	ra,8(sp)
    8000186c:	00013403          	ld	s0,0(sp)
    80001870:	01010113          	addi	sp,sp,16
    80001874:	00008067          	ret

0000000080001878 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001878:	10050063          	beqz	a0,80001978 <_ZN15MemoryAllocator7memFreeEPv+0x100>
int MemoryAllocator::memFree(void* start) {
    8000187c:	fc010113          	addi	sp,sp,-64
    80001880:	02113c23          	sd	ra,56(sp)
    80001884:	02813823          	sd	s0,48(sp)
    80001888:	02913423          	sd	s1,40(sp)
    8000188c:	03213023          	sd	s2,32(sp)
    80001890:	01313c23          	sd	s3,24(sp)
    80001894:	01413823          	sd	s4,16(sp)
    80001898:	01513423          	sd	s5,8(sp)
    8000189c:	04010413          	addi	s0,sp,64
    800018a0:	00050a13          	mv	s4,a0
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    800018a4:	ff853703          	ld	a4,-8(a0)
    800018a8:	00003797          	auipc	a5,0x3
    800018ac:	7787b783          	ld	a5,1912(a5) # 80005020 <CONSOLE_STATUS+0x10>
    800018b0:	0cf71863          	bne	a4,a5,80001980 <_ZN15MemoryAllocator7memFreeEPv+0x108>
    start = (size_t*)start - 1;
    800018b4:	ff050913          	addi	s2,a0,-16
    size_t size = *(size_t*)start;
    800018b8:	ff053a83          	ld	s5,-16(a0)

    FreeMem* fm = fmHead;
    800018bc:	00004497          	auipc	s1,0x4
    800018c0:	0a44b483          	ld	s1,164(s1) # 80005960 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;

    KThread::lock();
    800018c4:	00000097          	auipc	ra,0x0
    800018c8:	bd0080e7          	jalr	-1072(ra) # 80001494 <_ZN7KThread4lockEv>
    FreeMem* fm_prev = 0;
    800018cc:	00000993          	li	s3,0
    while (fm && (size_t)fm < (size_t)start) {
    800018d0:	00048a63          	beqz	s1,800018e4 <_ZN15MemoryAllocator7memFreeEPv+0x6c>
    800018d4:	0124f863          	bgeu	s1,s2,800018e4 <_ZN15MemoryAllocator7memFreeEPv+0x6c>
        fm_prev = fm;
    800018d8:	00048993          	mv	s3,s1
        fm = fm->next;
    800018dc:	0084b483          	ld	s1,8(s1)
    while (fm && (size_t)fm < (size_t)start) {
    800018e0:	ff1ff06f          	j	800018d0 <_ZN15MemoryAllocator7memFreeEPv+0x58>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) {
    800018e4:	015907b3          	add	a5,s2,s5
    800018e8:	00004717          	auipc	a4,0x4
    800018ec:	ff073703          	ld	a4,-16(a4) # 800058d8 <_GLOBAL_OFFSET_TABLE_+0x28>
    800018f0:	00073703          	ld	a4,0(a4)
    800018f4:	06f76463          	bltu	a4,a5,8000195c <_ZN15MemoryAllocator7memFreeEPv+0xe4>
    800018f8:	06f4e263          	bltu	s1,a5,8000195c <_ZN15MemoryAllocator7memFreeEPv+0xe4>
        KThread::unlock();
        return -3;
    }

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;
    800018fc:	ff5a3823          	sd	s5,-16(s4)

    if (fm_prev) fm_prev->next = new_fm;
    80001900:	06098663          	beqz	s3,8000196c <_ZN15MemoryAllocator7memFreeEPv+0xf4>
    80001904:	0129b423          	sd	s2,8(s3)
    else fmHead = new_fm;
    new_fm->next = fm;
    80001908:	fe9a3c23          	sd	s1,-8(s4)

    tryMerge(new_fm, fm);
    8000190c:	00048593          	mv	a1,s1
    80001910:	00090513          	mv	a0,s2
    80001914:	00000097          	auipc	ra,0x0
    80001918:	d8c080e7          	jalr	-628(ra) # 800016a0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    8000191c:	00090593          	mv	a1,s2
    80001920:	00098513          	mv	a0,s3
    80001924:	00000097          	auipc	ra,0x0
    80001928:	d7c080e7          	jalr	-644(ra) # 800016a0 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    KThread::unlock();
    8000192c:	00000097          	auipc	ra,0x0
    80001930:	b98080e7          	jalr	-1128(ra) # 800014c4 <_ZN7KThread6unlockEv>
    return 0;
    80001934:	00000513          	li	a0,0
    80001938:	03813083          	ld	ra,56(sp)
    8000193c:	03013403          	ld	s0,48(sp)
    80001940:	02813483          	ld	s1,40(sp)
    80001944:	02013903          	ld	s2,32(sp)
    80001948:	01813983          	ld	s3,24(sp)
    8000194c:	01013a03          	ld	s4,16(sp)
    80001950:	00813a83          	ld	s5,8(sp)
    80001954:	04010113          	addi	sp,sp,64
    80001958:	00008067          	ret
        KThread::unlock();
    8000195c:	00000097          	auipc	ra,0x0
    80001960:	b68080e7          	jalr	-1176(ra) # 800014c4 <_ZN7KThread6unlockEv>
        return -3;
    80001964:	ffd00513          	li	a0,-3
    80001968:	fd1ff06f          	j	80001938 <_ZN15MemoryAllocator7memFreeEPv+0xc0>
    else fmHead = new_fm;
    8000196c:	00004797          	auipc	a5,0x4
    80001970:	ff27ba23          	sd	s2,-12(a5) # 80005960 <_ZN15MemoryAllocator6fmHeadE>
    80001974:	f95ff06f          	j	80001908 <_ZN15MemoryAllocator7memFreeEPv+0x90>
    if (!start) return -1;
    80001978:	fff00513          	li	a0,-1
    8000197c:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001980:	ffe00513          	li	a0,-2
    80001984:	fb5ff06f          	j	80001938 <_ZN15MemoryAllocator7memFreeEPv+0xc0>

0000000080001988 <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001988:	fe010113          	addi	sp,sp,-32
    8000198c:	00113c23          	sd	ra,24(sp)
    80001990:	00813823          	sd	s0,16(sp)
    80001994:	00913423          	sd	s1,8(sp)
    80001998:	01213023          	sd	s2,0(sp)
    8000199c:	02010413          	addi	s0,sp,32
    800019a0:	00050493          	mv	s1,a0
    800019a4:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    800019a8:	01800513          	li	a0,24
    800019ac:	00000097          	auipc	ra,0x0
    800019b0:	c90080e7          	jalr	-880(ra) # 8000163c <_ZN15MemoryAllocator8blockifyEm>
    800019b4:	00000097          	auipc	ra,0x0
    800019b8:	d2c080e7          	jalr	-724(ra) # 800016e0 <_ZN15MemoryAllocator8memAllocEm>
    800019bc:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    800019c0:	02050263          	beqz	a0,800019e4 <_ZN10KSemaphore7semOpenEPP4_semj+0x5c>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    800019c4:	01252023          	sw	s2,0(a0)
    return 0;
    800019c8:	00000513          	li	a0,0
}
    800019cc:	01813083          	ld	ra,24(sp)
    800019d0:	01013403          	ld	s0,16(sp)
    800019d4:	00813483          	ld	s1,8(sp)
    800019d8:	00013903          	ld	s2,0(sp)
    800019dc:	02010113          	addi	sp,sp,32
    800019e0:	00008067          	ret
    if (*handle == nullptr) return -1;
    800019e4:	fff00513          	li	a0,-1
    800019e8:	fe5ff06f          	j	800019cc <_ZN10KSemaphore7semOpenEPP4_semj+0x44>

00000000800019ec <_ZN10KSemaphore8semCloseEPP4_sem>:

int KSemaphore::semClose(sem_t *handle) {
    800019ec:	fe010113          	addi	sp,sp,-32
    800019f0:	00113c23          	sd	ra,24(sp)
    800019f4:	00813823          	sd	s0,16(sp)
    800019f8:	00913423          	sd	s1,8(sp)
    800019fc:	02010413          	addi	s0,sp,32
    80001a00:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(*handle) != 0) return -1;
    80001a04:	00053503          	ld	a0,0(a0)
    80001a08:	00000097          	auipc	ra,0x0
    80001a0c:	e70080e7          	jalr	-400(ra) # 80001878 <_ZN15MemoryAllocator7memFreeEPv>
    80001a10:	00051e63          	bnez	a0,80001a2c <_ZN10KSemaphore8semCloseEPP4_sem+0x40>
    *handle = nullptr;
    80001a14:	0004b023          	sd	zero,0(s1)
    return 0;
}
    80001a18:	01813083          	ld	ra,24(sp)
    80001a1c:	01013403          	ld	s0,16(sp)
    80001a20:	00813483          	ld	s1,8(sp)
    80001a24:	02010113          	addi	sp,sp,32
    80001a28:	00008067          	ret
    if (MemoryAllocator::memFree(*handle) != 0) return -1;
    80001a2c:	fff00513          	li	a0,-1
    80001a30:	fe9ff06f          	j	80001a18 <_ZN10KSemaphore8semCloseEPP4_sem+0x2c>

0000000080001a34 <_ZN10KSemaphore5blockEv>:
    if (++val <= 0) unblock();
    KThread::unlock();
    return 0;
}

void KSemaphore::block() {
    80001a34:	ff010113          	addi	sp,sp,-16
    80001a38:	00113423          	sd	ra,8(sp)
    80001a3c:	00813023          	sd	s0,0(sp)
    80001a40:	01010413          	addi	s0,sp,16
    if (!blockedHead) {
    80001a44:	00853783          	ld	a5,8(a0)
    80001a48:	02078e63          	beqz	a5,80001a84 <_ZN10KSemaphore5blockEv+0x50>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001a4c:	01053783          	ld	a5,16(a0)
    80001a50:	00004717          	auipc	a4,0x4
    80001a54:	e9873703          	ld	a4,-360(a4) # 800058e8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001a58:	00073703          	ld	a4,0(a4)
    80001a5c:	02e7b423          	sd	a4,40(a5)
        blockedTail = blockedTail->nextBlocked;
    80001a60:	01053783          	ld	a5,16(a0)
    80001a64:	0287b783          	ld	a5,40(a5)
    80001a68:	00f53823          	sd	a5,16(a0)
    }
    Scheduler::yield();
    80001a6c:	00000097          	auipc	ra,0x0
    80001a70:	b68080e7          	jalr	-1176(ra) # 800015d4 <_ZN9Scheduler5yieldEv>
}
    80001a74:	00813083          	ld	ra,8(sp)
    80001a78:	00013403          	ld	s0,0(sp)
    80001a7c:	01010113          	addi	sp,sp,16
    80001a80:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001a84:	00004797          	auipc	a5,0x4
    80001a88:	e647b783          	ld	a5,-412(a5) # 800058e8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001a8c:	0007b783          	ld	a5,0(a5)
    80001a90:	00f53423          	sd	a5,8(a0)
    80001a94:	00f53823          	sd	a5,16(a0)
    80001a98:	fd5ff06f          	j	80001a6c <_ZN10KSemaphore5blockEv+0x38>

0000000080001a9c <_ZN10KSemaphore4waitEv>:
int KSemaphore::wait() {
    80001a9c:	fe010113          	addi	sp,sp,-32
    80001aa0:	00113c23          	sd	ra,24(sp)
    80001aa4:	00813823          	sd	s0,16(sp)
    80001aa8:	00913423          	sd	s1,8(sp)
    80001aac:	02010413          	addi	s0,sp,32
    80001ab0:	00050493          	mv	s1,a0
    KThread::lock();
    80001ab4:	00000097          	auipc	ra,0x0
    80001ab8:	9e0080e7          	jalr	-1568(ra) # 80001494 <_ZN7KThread4lockEv>
    if (--val < 0) block();
    80001abc:	0004a783          	lw	a5,0(s1)
    80001ac0:	fff7879b          	addiw	a5,a5,-1
    80001ac4:	00f4a023          	sw	a5,0(s1)
    80001ac8:	02079713          	slli	a4,a5,0x20
    80001acc:	02074263          	bltz	a4,80001af0 <_ZN10KSemaphore4waitEv+0x54>
    KThread::unlock();
    80001ad0:	00000097          	auipc	ra,0x0
    80001ad4:	9f4080e7          	jalr	-1548(ra) # 800014c4 <_ZN7KThread6unlockEv>
}
    80001ad8:	00000513          	li	a0,0
    80001adc:	01813083          	ld	ra,24(sp)
    80001ae0:	01013403          	ld	s0,16(sp)
    80001ae4:	00813483          	ld	s1,8(sp)
    80001ae8:	02010113          	addi	sp,sp,32
    80001aec:	00008067          	ret
    if (--val < 0) block();
    80001af0:	00048513          	mv	a0,s1
    80001af4:	00000097          	auipc	ra,0x0
    80001af8:	f40080e7          	jalr	-192(ra) # 80001a34 <_ZN10KSemaphore5blockEv>
    80001afc:	fd5ff06f          	j	80001ad0 <_ZN10KSemaphore4waitEv+0x34>

0000000080001b00 <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    80001b00:	fe010113          	addi	sp,sp,-32
    80001b04:	00113c23          	sd	ra,24(sp)
    80001b08:	00813823          	sd	s0,16(sp)
    80001b0c:	00913423          	sd	s1,8(sp)
    80001b10:	02010413          	addi	s0,sp,32
    80001b14:	00050493          	mv	s1,a0
    if (!blockedHead) return;
    80001b18:	00853503          	ld	a0,8(a0)
    80001b1c:	00050e63          	beqz	a0,80001b38 <_ZN10KSemaphore7unblockEv+0x38>

    Scheduler::put(blockedHead);
    80001b20:	00000097          	auipc	ra,0x0
    80001b24:	9dc080e7          	jalr	-1572(ra) # 800014fc <_ZN9Scheduler3putEP7KThread>
    KThread* t = blockedHead;
    80001b28:	0084b783          	ld	a5,8(s1)
    blockedHead = blockedHead->nextBlocked;
    80001b2c:	0287b703          	ld	a4,40(a5)
    80001b30:	00e4b423          	sd	a4,8(s1)
    t->nextBlocked = nullptr;
    80001b34:	0207b423          	sd	zero,40(a5)
}
    80001b38:	01813083          	ld	ra,24(sp)
    80001b3c:	01013403          	ld	s0,16(sp)
    80001b40:	00813483          	ld	s1,8(sp)
    80001b44:	02010113          	addi	sp,sp,32
    80001b48:	00008067          	ret

0000000080001b4c <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80001b4c:	fe010113          	addi	sp,sp,-32
    80001b50:	00113c23          	sd	ra,24(sp)
    80001b54:	00813823          	sd	s0,16(sp)
    80001b58:	00913423          	sd	s1,8(sp)
    80001b5c:	02010413          	addi	s0,sp,32
    80001b60:	00050493          	mv	s1,a0
    KThread::lock();
    80001b64:	00000097          	auipc	ra,0x0
    80001b68:	930080e7          	jalr	-1744(ra) # 80001494 <_ZN7KThread4lockEv>
    if (++val <= 0) unblock();
    80001b6c:	0004a783          	lw	a5,0(s1)
    80001b70:	0017879b          	addiw	a5,a5,1
    80001b74:	0007871b          	sext.w	a4,a5
    80001b78:	00f4a023          	sw	a5,0(s1)
    80001b7c:	02e05263          	blez	a4,80001ba0 <_ZN10KSemaphore6signalEv+0x54>
    KThread::unlock();
    80001b80:	00000097          	auipc	ra,0x0
    80001b84:	944080e7          	jalr	-1724(ra) # 800014c4 <_ZN7KThread6unlockEv>
}
    80001b88:	00000513          	li	a0,0
    80001b8c:	01813083          	ld	ra,24(sp)
    80001b90:	01013403          	ld	s0,16(sp)
    80001b94:	00813483          	ld	s1,8(sp)
    80001b98:	02010113          	addi	sp,sp,32
    80001b9c:	00008067          	ret
    if (++val <= 0) unblock();
    80001ba0:	00048513          	mv	a0,s1
    80001ba4:	00000097          	auipc	ra,0x0
    80001ba8:	f5c080e7          	jalr	-164(ra) # 80001b00 <_ZN10KSemaphore7unblockEv>
    80001bac:	fd5ff06f          	j	80001b80 <_ZN10KSemaphore6signalEv+0x34>

0000000080001bb0 <_Z1aPv>:
#include "../h/syscall_c.h"
#include "../lib/console.h"

void a(void*) {
    80001bb0:	fe010113          	addi	sp,sp,-32
    80001bb4:	00113c23          	sd	ra,24(sp)
    80001bb8:	00813823          	sd	s0,16(sp)
    80001bbc:	00913423          	sd	s1,8(sp)
    80001bc0:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 100000; i++) {
    80001bc4:	00000493          	li	s1,0
    80001bc8:	000187b7          	lui	a5,0x18
    80001bcc:	69f78793          	addi	a5,a5,1695 # 1869f <_entry-0x7ffe7961>
    80001bd0:	0297c263          	blt	a5,s1,80001bf4 <_Z1aPv+0x44>
        __putc('a');
    80001bd4:	06100513          	li	a0,97
    80001bd8:	00002097          	auipc	ra,0x2
    80001bdc:	484080e7          	jalr	1156(ra) # 8000405c <__putc>
        __putc(' ');
    80001be0:	02000513          	li	a0,32
    80001be4:	00002097          	auipc	ra,0x2
    80001be8:	478080e7          	jalr	1144(ra) # 8000405c <__putc>
    for (int i = 0; i < 100000; i++) {
    80001bec:	0014849b          	addiw	s1,s1,1
    80001bf0:	fd9ff06f          	j	80001bc8 <_Z1aPv+0x18>
    }
}
    80001bf4:	01813083          	ld	ra,24(sp)
    80001bf8:	01013403          	ld	s0,16(sp)
    80001bfc:	00813483          	ld	s1,8(sp)
    80001c00:	02010113          	addi	sp,sp,32
    80001c04:	00008067          	ret

0000000080001c08 <_Z1bPv>:

void b(void*) {
    80001c08:	fe010113          	addi	sp,sp,-32
    80001c0c:	00113c23          	sd	ra,24(sp)
    80001c10:	00813823          	sd	s0,16(sp)
    80001c14:	00913423          	sd	s1,8(sp)
    80001c18:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 100000; i++) {
    80001c1c:	00000493          	li	s1,0
    80001c20:	000187b7          	lui	a5,0x18
    80001c24:	69f78793          	addi	a5,a5,1695 # 1869f <_entry-0x7ffe7961>
    80001c28:	0297c263          	blt	a5,s1,80001c4c <_Z1bPv+0x44>
        __putc('b');
    80001c2c:	06200513          	li	a0,98
    80001c30:	00002097          	auipc	ra,0x2
    80001c34:	42c080e7          	jalr	1068(ra) # 8000405c <__putc>
        __putc(' ');
    80001c38:	02000513          	li	a0,32
    80001c3c:	00002097          	auipc	ra,0x2
    80001c40:	420080e7          	jalr	1056(ra) # 8000405c <__putc>
    for (int i = 0; i < 100000; i++) {
    80001c44:	0014849b          	addiw	s1,s1,1
    80001c48:	fd9ff06f          	j	80001c20 <_Z1bPv+0x18>
    }
}
    80001c4c:	01813083          	ld	ra,24(sp)
    80001c50:	01013403          	ld	s0,16(sp)
    80001c54:	00813483          	ld	s1,8(sp)
    80001c58:	02010113          	addi	sp,sp,32
    80001c5c:	00008067          	ret

0000000080001c60 <userMain>:

extern "C" void userMain() {
    80001c60:	fe010113          	addi	sp,sp,-32
    80001c64:	00113c23          	sd	ra,24(sp)
    80001c68:	00813823          	sd	s0,16(sp)
    80001c6c:	02010413          	addi	s0,sp,32
    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    80001c70:	00000613          	li	a2,0
    80001c74:	00000597          	auipc	a1,0x0
    80001c78:	f3c58593          	addi	a1,a1,-196 # 80001bb0 <_Z1aPv>
    80001c7c:	fe840513          	addi	a0,s0,-24
    80001c80:	fffff097          	auipc	ra,0xfffff
    80001c84:	580080e7          	jalr	1408(ra) # 80001200 <thread_create>
    thread_create(&t2, &b, 0);
    80001c88:	00000613          	li	a2,0
    80001c8c:	00000597          	auipc	a1,0x0
    80001c90:	f7c58593          	addi	a1,a1,-132 # 80001c08 <_Z1bPv>
    80001c94:	fe040513          	addi	a0,s0,-32
    80001c98:	fffff097          	auipc	ra,0xfffff
    80001c9c:	568080e7          	jalr	1384(ra) # 80001200 <thread_create>

    __putc('m');
    80001ca0:	06d00513          	li	a0,109
    80001ca4:	00002097          	auipc	ra,0x2
    80001ca8:	3b8080e7          	jalr	952(ra) # 8000405c <__putc>
}
    80001cac:	01813083          	ld	ra,24(sp)
    80001cb0:	01013403          	ld	s0,16(sp)
    80001cb4:	02010113          	addi	sp,sp,32
    80001cb8:	00008067          	ret

0000000080001cbc <user_entry>:
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    80001cbc:	ff010113          	addi	sp,sp,-16
    80001cc0:	00113423          	sd	ra,8(sp)
    80001cc4:	00813023          	sd	s0,0(sp)
    80001cc8:	01010413          	addi	s0,sp,16
    __putc('h');
    80001ccc:	06800513          	li	a0,104
    80001cd0:	00002097          	auipc	ra,0x2
    80001cd4:	38c080e7          	jalr	908(ra) # 8000405c <__putc>
    __putc('i');
    80001cd8:	06900513          	li	a0,105
    80001cdc:	00002097          	auipc	ra,0x2
    80001ce0:	380080e7          	jalr	896(ra) # 8000405c <__putc>
    __putc('\n');
    80001ce4:	00a00513          	li	a0,10
    80001ce8:	00002097          	auipc	ra,0x2
    80001cec:	374080e7          	jalr	884(ra) # 8000405c <__putc>

    userMain();
    80001cf0:	00000097          	auipc	ra,0x0
    80001cf4:	f70080e7          	jalr	-144(ra) # 80001c60 <userMain>
}
    80001cf8:	00813083          	ld	ra,8(sp)
    80001cfc:	00013403          	ld	s0,0(sp)
    80001d00:	01010113          	addi	sp,sp,16
    80001d04:	00008067          	ret

0000000080001d08 <main>:

extern "C" void main() {
    80001d08:	fd010113          	addi	sp,sp,-48
    80001d0c:	02113423          	sd	ra,40(sp)
    80001d10:	02813023          	sd	s0,32(sp)
    80001d14:	00913c23          	sd	s1,24(sp)
    80001d18:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    80001d1c:	00000097          	auipc	ra,0x0
    80001d20:	940080e7          	jalr	-1728(ra) # 8000165c <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    80001d24:	00004297          	auipc	t0,0x4
    80001d28:	bac2b283          	ld	t0,-1108(t0) # 800058d0 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    80001d2c:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    80001d30:	00000097          	auipc	ra,0x0
    80001d34:	b04080e7          	jalr	-1276(ra) # 80001834 <_ZN15MemoryAllocator13allocateStackEv>
    80001d38:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    80001d3c:	00048693          	mv	a3,s1
    80001d40:	00000613          	li	a2,0
    80001d44:	00000597          	auipc	a1,0x0
    80001d48:	f7858593          	addi	a1,a1,-136 # 80001cbc <user_entry>
    80001d4c:	fd840513          	addi	a0,s0,-40
    80001d50:	fffff097          	auipc	ra,0xfffff
    80001d54:	66c080e7          	jalr	1644(ra) # 800013bc <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80001d58:	fe0512e3          	bnez	a0,80001d3c <main+0x34>

    // poziv za promenu konteksta
    thread_dispatch();
    80001d5c:	fffff097          	auipc	ra,0xfffff
    80001d60:	568080e7          	jalr	1384(ra) # 800012c4 <thread_dispatch>
    80001d64:	02813083          	ld	ra,40(sp)
    80001d68:	02013403          	ld	s0,32(sp)
    80001d6c:	01813483          	ld	s1,24(sp)
    80001d70:	03010113          	addi	sp,sp,48
    80001d74:	00008067          	ret

0000000080001d78 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    80001d78:	ff010113          	addi	sp,sp,-16
    80001d7c:	00813423          	sd	s0,8(sp)
    80001d80:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    80001d84:	00004797          	auipc	a5,0x4
    80001d88:	b647b783          	ld	a5,-1180(a5) # 800058e8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001d8c:	0007b783          	ld	a5,0(a5)
    80001d90:	00078a63          	beqz	a5,80001da4 <get_sp+0x2c>

class KThread {
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static void lock();
    80001d94:	0007b503          	ld	a0,0(a5)
    else return Scheduler::bootSp;
}
    80001d98:	00813403          	ld	s0,8(sp)
    80001d9c:	01010113          	addi	sp,sp,16
    80001da0:	00008067          	ret
    else return Scheduler::bootSp;
    80001da4:	00004797          	auipc	a5,0x4
    80001da8:	b1c7b783          	ld	a5,-1252(a5) # 800058c0 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001dac:	0007b503          	ld	a0,0(a5)
    80001db0:	fe9ff06f          	j	80001d98 <get_sp+0x20>

0000000080001db4 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    80001db4:	ff010113          	addi	sp,sp,-16
    80001db8:	00813423          	sd	s0,8(sp)
    80001dbc:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    80001dc0:	00004797          	auipc	a5,0x4
    80001dc4:	b287b783          	ld	a5,-1240(a5) # 800058e8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001dc8:	0007b783          	ld	a5,0(a5)
    80001dcc:	00078a63          	beqz	a5,80001de0 <set_sp+0x2c>
    static void unlock();
    80001dd0:	00a7b023          	sd	a0,0(a5)
    else Scheduler::bootSp = new_sp;
}
    80001dd4:	00813403          	ld	s0,8(sp)
    80001dd8:	01010113          	addi	sp,sp,16
    80001ddc:	00008067          	ret
    else Scheduler::bootSp = new_sp;
    80001de0:	00004797          	auipc	a5,0x4
    80001de4:	ae07b783          	ld	a5,-1312(a5) # 800058c0 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001de8:	00a7b023          	sd	a0,0(a5)
}
    80001dec:	fe9ff06f          	j	80001dd4 <set_sp+0x20>

0000000080001df0 <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    80001df0:	fe010113          	addi	sp,sp,-32
    80001df4:	00113c23          	sd	ra,24(sp)
    80001df8:	00813823          	sd	s0,16(sp)
    80001dfc:	00913423          	sd	s1,8(sp)
    80001e00:	01213023          	sd	s2,0(sp)
    80001e04:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80001e08:	00053783          	ld	a5,0(a0)
    80001e0c:	fff00493          	li	s1,-1
    80001e10:	0014d493          	srli	s1,s1,0x1
    80001e14:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    80001e18:	1007c663          	bltz	a5,80001f24 <trap_dispatch+0x134>
    80001e1c:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    80001e20:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    80001e24:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    80001e28:	00000097          	auipc	ra,0x0
    80001e2c:	f50080e7          	jalr	-176(ra) # 80001d78 <get_sp>
    80001e30:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    80001e34:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    80001e38:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    80001e3c:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    80001e40:	00700793          	li	a5,7
    80001e44:	00f48c63          	beq	s1,a5,80001e5c <trap_dispatch+0x6c>
    80001e48:	0297e263          	bltu	a5,s1,80001e6c <trap_dispatch+0x7c>
    80001e4c:	00200793          	li	a5,2
    80001e50:	0af48a63          	beq	s1,a5,80001f04 <trap_dispatch+0x114>
    80001e54:	00500793          	li	a5,5
    80001e58:	0af49e63          	bne	s1,a5,80001f14 <trap_dispatch+0x124>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80001e5c:	06e00513          	li	a0,110
    80001e60:	00002097          	auipc	ra,0x2
    80001e64:	1fc080e7          	jalr	508(ra) # 8000405c <__putc>
                break;
    80001e68:	0cc0006f          	j	80001f34 <trap_dispatch+0x144>
        switch (cause) {
    80001e6c:	ff848493          	addi	s1,s1,-8
    80001e70:	00100793          	li	a5,1
    80001e74:	0a97e063          	bltu	a5,s1,80001f14 <trap_dispatch+0x124>
                switch (tf->a0) {
    80001e78:	00893783          	ld	a5,8(s2)
    80001e7c:	01300713          	li	a4,19
    80001e80:	0af76a63          	bltu	a4,a5,80001f34 <trap_dispatch+0x144>
    80001e84:	00279793          	slli	a5,a5,0x2
    80001e88:	00003717          	auipc	a4,0x3
    80001e8c:	1a070713          	addi	a4,a4,416 # 80005028 <CONSOLE_STATUS+0x18>
    80001e90:	00e787b3          	add	a5,a5,a4
    80001e94:	0007a783          	lw	a5,0(a5)
    80001e98:	00e787b3          	add	a5,a5,a4
    80001e9c:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    80001ea0:	01093503          	ld	a0,16(s2)
    80001ea4:	00000097          	auipc	ra,0x0
    80001ea8:	83c080e7          	jalr	-1988(ra) # 800016e0 <_ZN15MemoryAllocator8memAllocEm>
    80001eac:	00a93423          	sd	a0,8(s2)
                        break;
    80001eb0:	0840006f          	j	80001f34 <trap_dispatch+0x144>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    80001eb4:	01093503          	ld	a0,16(s2)
    80001eb8:	00000097          	auipc	ra,0x0
    80001ebc:	9c0080e7          	jalr	-1600(ra) # 80001878 <_ZN15MemoryAllocator7memFreeEPv>
    80001ec0:	00a93423          	sd	a0,8(s2)
                        break;
    80001ec4:	0700006f          	j	80001f34 <trap_dispatch+0x144>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, (void*)tf->a4);
    80001ec8:	02893683          	ld	a3,40(s2)
    80001ecc:	02093603          	ld	a2,32(s2)
    80001ed0:	01893583          	ld	a1,24(s2)
    80001ed4:	01093503          	ld	a0,16(s2)
    80001ed8:	fffff097          	auipc	ra,0xfffff
    80001edc:	4e4080e7          	jalr	1252(ra) # 800013bc <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80001ee0:	00a93423          	sd	a0,8(s2)
                        break;
    80001ee4:	0500006f          	j	80001f34 <trap_dispatch+0x144>
                        tf->a0 = KThread::threadExit();
    80001ee8:	fffff097          	auipc	ra,0xfffff
    80001eec:	458080e7          	jalr	1112(ra) # 80001340 <_ZN7KThread10threadExitEv>
    80001ef0:	00a93423          	sd	a0,8(s2)
                        break;
    80001ef4:	0400006f          	j	80001f34 <trap_dispatch+0x144>
                        Scheduler::yield();
    80001ef8:	fffff097          	auipc	ra,0xfffff
    80001efc:	6dc080e7          	jalr	1756(ra) # 800015d4 <_ZN9Scheduler5yieldEv>
                        break;
    80001f00:	0340006f          	j	80001f34 <trap_dispatch+0x144>
                __putc('f');
    80001f04:	06600513          	li	a0,102
    80001f08:	00002097          	auipc	ra,0x2
    80001f0c:	154080e7          	jalr	340(ra) # 8000405c <__putc>
                break;
    80001f10:	0240006f          	j	80001f34 <trap_dispatch+0x144>
            default:
                __putc('d');
    80001f14:	06400513          	li	a0,100
    80001f18:	00002097          	auipc	ra,0x2
    80001f1c:	144080e7          	jalr	324(ra) # 8000405c <__putc>
    80001f20:	0140006f          	j	80001f34 <trap_dispatch+0x144>
        }
    } else {
        if (cause == 1) {
    80001f24:	00100793          	li	a5,1
    80001f28:	02f48263          	beq	s1,a5,80001f4c <trap_dispatch+0x15c>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
        }
        if (cause == 9) {
    80001f2c:	00900793          	li	a5,9
    80001f30:	04f48463          	beq	s1,a5,80001f78 <trap_dispatch+0x188>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    80001f34:	01813083          	ld	ra,24(sp)
    80001f38:	01013403          	ld	s0,16(sp)
    80001f3c:	00813483          	ld	s1,8(sp)
    80001f40:	00013903          	ld	s2,0(sp)
    80001f44:	02010113          	addi	sp,sp,32
    80001f48:	00008067          	ret
            asm volatile("li t0, 0x2");
    80001f4c:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    80001f50:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    80001f54:	00004717          	auipc	a4,0x4
    80001f58:	98c73703          	ld	a4,-1652(a4) # 800058e0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001f5c:	00073783          	ld	a5,0(a4)
    80001f60:	fff78793          	addi	a5,a5,-1
    80001f64:	00f73023          	sd	a5,0(a4)
    80001f68:	fc0792e3          	bnez	a5,80001f2c <trap_dispatch+0x13c>
    80001f6c:	fffff097          	auipc	ra,0xfffff
    80001f70:	668080e7          	jalr	1640(ra) # 800015d4 <_ZN9Scheduler5yieldEv>
    80001f74:	fb9ff06f          	j	80001f2c <trap_dispatch+0x13c>
            asm volatile("li t0, 0x200");
    80001f78:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    80001f7c:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    80001f80:	00001097          	auipc	ra,0x1
    80001f84:	874080e7          	jalr	-1932(ra) # 800027f4 <plic_claim>
            plic_complete(id);
    80001f88:	00001097          	auipc	ra,0x1
    80001f8c:	8a4080e7          	jalr	-1884(ra) # 8000282c <plic_complete>
    80001f90:	fa5ff06f          	j	80001f34 <trap_dispatch+0x144>

0000000080001f94 <start>:
    80001f94:	ff010113          	addi	sp,sp,-16
    80001f98:	00813423          	sd	s0,8(sp)
    80001f9c:	01010413          	addi	s0,sp,16
    80001fa0:	300027f3          	csrr	a5,mstatus
    80001fa4:	ffffe737          	lui	a4,0xffffe
    80001fa8:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff7c3f>
    80001fac:	00e7f7b3          	and	a5,a5,a4
    80001fb0:	00001737          	lui	a4,0x1
    80001fb4:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001fb8:	00e7e7b3          	or	a5,a5,a4
    80001fbc:	30079073          	csrw	mstatus,a5
    80001fc0:	00000797          	auipc	a5,0x0
    80001fc4:	16078793          	addi	a5,a5,352 # 80002120 <system_main>
    80001fc8:	34179073          	csrw	mepc,a5
    80001fcc:	00000793          	li	a5,0
    80001fd0:	18079073          	csrw	satp,a5
    80001fd4:	000107b7          	lui	a5,0x10
    80001fd8:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001fdc:	30279073          	csrw	medeleg,a5
    80001fe0:	30379073          	csrw	mideleg,a5
    80001fe4:	104027f3          	csrr	a5,sie
    80001fe8:	2227e793          	ori	a5,a5,546
    80001fec:	10479073          	csrw	sie,a5
    80001ff0:	fff00793          	li	a5,-1
    80001ff4:	00a7d793          	srli	a5,a5,0xa
    80001ff8:	3b079073          	csrw	pmpaddr0,a5
    80001ffc:	00f00793          	li	a5,15
    80002000:	3a079073          	csrw	pmpcfg0,a5
    80002004:	f14027f3          	csrr	a5,mhartid
    80002008:	0200c737          	lui	a4,0x200c
    8000200c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002010:	0007869b          	sext.w	a3,a5
    80002014:	00269713          	slli	a4,a3,0x2
    80002018:	000f4637          	lui	a2,0xf4
    8000201c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002020:	00d70733          	add	a4,a4,a3
    80002024:	0037979b          	slliw	a5,a5,0x3
    80002028:	020046b7          	lui	a3,0x2004
    8000202c:	00d787b3          	add	a5,a5,a3
    80002030:	00c585b3          	add	a1,a1,a2
    80002034:	00371693          	slli	a3,a4,0x3
    80002038:	00004717          	auipc	a4,0x4
    8000203c:	93870713          	addi	a4,a4,-1736 # 80005970 <timer_scratch>
    80002040:	00b7b023          	sd	a1,0(a5)
    80002044:	00d70733          	add	a4,a4,a3
    80002048:	00f73c23          	sd	a5,24(a4)
    8000204c:	02c73023          	sd	a2,32(a4)
    80002050:	34071073          	csrw	mscratch,a4
    80002054:	00000797          	auipc	a5,0x0
    80002058:	6ec78793          	addi	a5,a5,1772 # 80002740 <timervec>
    8000205c:	30579073          	csrw	mtvec,a5
    80002060:	300027f3          	csrr	a5,mstatus
    80002064:	0087e793          	ori	a5,a5,8
    80002068:	30079073          	csrw	mstatus,a5
    8000206c:	304027f3          	csrr	a5,mie
    80002070:	0807e793          	ori	a5,a5,128
    80002074:	30479073          	csrw	mie,a5
    80002078:	f14027f3          	csrr	a5,mhartid
    8000207c:	0007879b          	sext.w	a5,a5
    80002080:	00078213          	mv	tp,a5
    80002084:	30200073          	mret
    80002088:	00813403          	ld	s0,8(sp)
    8000208c:	01010113          	addi	sp,sp,16
    80002090:	00008067          	ret

0000000080002094 <timerinit>:
    80002094:	ff010113          	addi	sp,sp,-16
    80002098:	00813423          	sd	s0,8(sp)
    8000209c:	01010413          	addi	s0,sp,16
    800020a0:	f14027f3          	csrr	a5,mhartid
    800020a4:	0200c737          	lui	a4,0x200c
    800020a8:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800020ac:	0007869b          	sext.w	a3,a5
    800020b0:	00269713          	slli	a4,a3,0x2
    800020b4:	000f4637          	lui	a2,0xf4
    800020b8:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800020bc:	00d70733          	add	a4,a4,a3
    800020c0:	0037979b          	slliw	a5,a5,0x3
    800020c4:	020046b7          	lui	a3,0x2004
    800020c8:	00d787b3          	add	a5,a5,a3
    800020cc:	00c585b3          	add	a1,a1,a2
    800020d0:	00371693          	slli	a3,a4,0x3
    800020d4:	00004717          	auipc	a4,0x4
    800020d8:	89c70713          	addi	a4,a4,-1892 # 80005970 <timer_scratch>
    800020dc:	00b7b023          	sd	a1,0(a5)
    800020e0:	00d70733          	add	a4,a4,a3
    800020e4:	00f73c23          	sd	a5,24(a4)
    800020e8:	02c73023          	sd	a2,32(a4)
    800020ec:	34071073          	csrw	mscratch,a4
    800020f0:	00000797          	auipc	a5,0x0
    800020f4:	65078793          	addi	a5,a5,1616 # 80002740 <timervec>
    800020f8:	30579073          	csrw	mtvec,a5
    800020fc:	300027f3          	csrr	a5,mstatus
    80002100:	0087e793          	ori	a5,a5,8
    80002104:	30079073          	csrw	mstatus,a5
    80002108:	304027f3          	csrr	a5,mie
    8000210c:	0807e793          	ori	a5,a5,128
    80002110:	30479073          	csrw	mie,a5
    80002114:	00813403          	ld	s0,8(sp)
    80002118:	01010113          	addi	sp,sp,16
    8000211c:	00008067          	ret

0000000080002120 <system_main>:
    80002120:	fe010113          	addi	sp,sp,-32
    80002124:	00813823          	sd	s0,16(sp)
    80002128:	00913423          	sd	s1,8(sp)
    8000212c:	00113c23          	sd	ra,24(sp)
    80002130:	02010413          	addi	s0,sp,32
    80002134:	00000097          	auipc	ra,0x0
    80002138:	0c4080e7          	jalr	196(ra) # 800021f8 <cpuid>
    8000213c:	00003497          	auipc	s1,0x3
    80002140:	7c448493          	addi	s1,s1,1988 # 80005900 <started>
    80002144:	02050263          	beqz	a0,80002168 <system_main+0x48>
    80002148:	0004a783          	lw	a5,0(s1)
    8000214c:	0007879b          	sext.w	a5,a5
    80002150:	fe078ce3          	beqz	a5,80002148 <system_main+0x28>
    80002154:	0ff0000f          	fence
    80002158:	00003517          	auipc	a0,0x3
    8000215c:	f5050513          	addi	a0,a0,-176 # 800050a8 <CONSOLE_STATUS+0x98>
    80002160:	00001097          	auipc	ra,0x1
    80002164:	a7c080e7          	jalr	-1412(ra) # 80002bdc <panic>
    80002168:	00001097          	auipc	ra,0x1
    8000216c:	9d0080e7          	jalr	-1584(ra) # 80002b38 <consoleinit>
    80002170:	00001097          	auipc	ra,0x1
    80002174:	15c080e7          	jalr	348(ra) # 800032cc <printfinit>
    80002178:	00003517          	auipc	a0,0x3
    8000217c:	01050513          	addi	a0,a0,16 # 80005188 <CONSOLE_STATUS+0x178>
    80002180:	00001097          	auipc	ra,0x1
    80002184:	ab8080e7          	jalr	-1352(ra) # 80002c38 <__printf>
    80002188:	00003517          	auipc	a0,0x3
    8000218c:	ef050513          	addi	a0,a0,-272 # 80005078 <CONSOLE_STATUS+0x68>
    80002190:	00001097          	auipc	ra,0x1
    80002194:	aa8080e7          	jalr	-1368(ra) # 80002c38 <__printf>
    80002198:	00003517          	auipc	a0,0x3
    8000219c:	ff050513          	addi	a0,a0,-16 # 80005188 <CONSOLE_STATUS+0x178>
    800021a0:	00001097          	auipc	ra,0x1
    800021a4:	a98080e7          	jalr	-1384(ra) # 80002c38 <__printf>
    800021a8:	00001097          	auipc	ra,0x1
    800021ac:	4b0080e7          	jalr	1200(ra) # 80003658 <kinit>
    800021b0:	00000097          	auipc	ra,0x0
    800021b4:	148080e7          	jalr	328(ra) # 800022f8 <trapinit>
    800021b8:	00000097          	auipc	ra,0x0
    800021bc:	16c080e7          	jalr	364(ra) # 80002324 <trapinithart>
    800021c0:	00000097          	auipc	ra,0x0
    800021c4:	5c0080e7          	jalr	1472(ra) # 80002780 <plicinit>
    800021c8:	00000097          	auipc	ra,0x0
    800021cc:	5e0080e7          	jalr	1504(ra) # 800027a8 <plicinithart>
    800021d0:	00000097          	auipc	ra,0x0
    800021d4:	078080e7          	jalr	120(ra) # 80002248 <userinit>
    800021d8:	0ff0000f          	fence
    800021dc:	00100793          	li	a5,1
    800021e0:	00003517          	auipc	a0,0x3
    800021e4:	eb050513          	addi	a0,a0,-336 # 80005090 <CONSOLE_STATUS+0x80>
    800021e8:	00f4a023          	sw	a5,0(s1)
    800021ec:	00001097          	auipc	ra,0x1
    800021f0:	a4c080e7          	jalr	-1460(ra) # 80002c38 <__printf>
    800021f4:	0000006f          	j	800021f4 <system_main+0xd4>

00000000800021f8 <cpuid>:
    800021f8:	ff010113          	addi	sp,sp,-16
    800021fc:	00813423          	sd	s0,8(sp)
    80002200:	01010413          	addi	s0,sp,16
    80002204:	00020513          	mv	a0,tp
    80002208:	00813403          	ld	s0,8(sp)
    8000220c:	0005051b          	sext.w	a0,a0
    80002210:	01010113          	addi	sp,sp,16
    80002214:	00008067          	ret

0000000080002218 <mycpu>:
    80002218:	ff010113          	addi	sp,sp,-16
    8000221c:	00813423          	sd	s0,8(sp)
    80002220:	01010413          	addi	s0,sp,16
    80002224:	00020793          	mv	a5,tp
    80002228:	00813403          	ld	s0,8(sp)
    8000222c:	0007879b          	sext.w	a5,a5
    80002230:	00779793          	slli	a5,a5,0x7
    80002234:	00004517          	auipc	a0,0x4
    80002238:	76c50513          	addi	a0,a0,1900 # 800069a0 <cpus>
    8000223c:	00f50533          	add	a0,a0,a5
    80002240:	01010113          	addi	sp,sp,16
    80002244:	00008067          	ret

0000000080002248 <userinit>:
    80002248:	ff010113          	addi	sp,sp,-16
    8000224c:	00813423          	sd	s0,8(sp)
    80002250:	01010413          	addi	s0,sp,16
    80002254:	00813403          	ld	s0,8(sp)
    80002258:	01010113          	addi	sp,sp,16
    8000225c:	00000317          	auipc	t1,0x0
    80002260:	aac30067          	jr	-1364(t1) # 80001d08 <main>

0000000080002264 <either_copyout>:
    80002264:	ff010113          	addi	sp,sp,-16
    80002268:	00813023          	sd	s0,0(sp)
    8000226c:	00113423          	sd	ra,8(sp)
    80002270:	01010413          	addi	s0,sp,16
    80002274:	02051663          	bnez	a0,800022a0 <either_copyout+0x3c>
    80002278:	00058513          	mv	a0,a1
    8000227c:	00060593          	mv	a1,a2
    80002280:	0006861b          	sext.w	a2,a3
    80002284:	00002097          	auipc	ra,0x2
    80002288:	c60080e7          	jalr	-928(ra) # 80003ee4 <__memmove>
    8000228c:	00813083          	ld	ra,8(sp)
    80002290:	00013403          	ld	s0,0(sp)
    80002294:	00000513          	li	a0,0
    80002298:	01010113          	addi	sp,sp,16
    8000229c:	00008067          	ret
    800022a0:	00003517          	auipc	a0,0x3
    800022a4:	e3050513          	addi	a0,a0,-464 # 800050d0 <CONSOLE_STATUS+0xc0>
    800022a8:	00001097          	auipc	ra,0x1
    800022ac:	934080e7          	jalr	-1740(ra) # 80002bdc <panic>

00000000800022b0 <either_copyin>:
    800022b0:	ff010113          	addi	sp,sp,-16
    800022b4:	00813023          	sd	s0,0(sp)
    800022b8:	00113423          	sd	ra,8(sp)
    800022bc:	01010413          	addi	s0,sp,16
    800022c0:	02059463          	bnez	a1,800022e8 <either_copyin+0x38>
    800022c4:	00060593          	mv	a1,a2
    800022c8:	0006861b          	sext.w	a2,a3
    800022cc:	00002097          	auipc	ra,0x2
    800022d0:	c18080e7          	jalr	-1000(ra) # 80003ee4 <__memmove>
    800022d4:	00813083          	ld	ra,8(sp)
    800022d8:	00013403          	ld	s0,0(sp)
    800022dc:	00000513          	li	a0,0
    800022e0:	01010113          	addi	sp,sp,16
    800022e4:	00008067          	ret
    800022e8:	00003517          	auipc	a0,0x3
    800022ec:	e1050513          	addi	a0,a0,-496 # 800050f8 <CONSOLE_STATUS+0xe8>
    800022f0:	00001097          	auipc	ra,0x1
    800022f4:	8ec080e7          	jalr	-1812(ra) # 80002bdc <panic>

00000000800022f8 <trapinit>:
    800022f8:	ff010113          	addi	sp,sp,-16
    800022fc:	00813423          	sd	s0,8(sp)
    80002300:	01010413          	addi	s0,sp,16
    80002304:	00813403          	ld	s0,8(sp)
    80002308:	00003597          	auipc	a1,0x3
    8000230c:	e1858593          	addi	a1,a1,-488 # 80005120 <CONSOLE_STATUS+0x110>
    80002310:	00004517          	auipc	a0,0x4
    80002314:	71050513          	addi	a0,a0,1808 # 80006a20 <tickslock>
    80002318:	01010113          	addi	sp,sp,16
    8000231c:	00001317          	auipc	t1,0x1
    80002320:	5cc30067          	jr	1484(t1) # 800038e8 <initlock>

0000000080002324 <trapinithart>:
    80002324:	ff010113          	addi	sp,sp,-16
    80002328:	00813423          	sd	s0,8(sp)
    8000232c:	01010413          	addi	s0,sp,16
    80002330:	00000797          	auipc	a5,0x0
    80002334:	30078793          	addi	a5,a5,768 # 80002630 <kernelvec>
    80002338:	10579073          	csrw	stvec,a5
    8000233c:	00813403          	ld	s0,8(sp)
    80002340:	01010113          	addi	sp,sp,16
    80002344:	00008067          	ret

0000000080002348 <usertrap>:
    80002348:	ff010113          	addi	sp,sp,-16
    8000234c:	00813423          	sd	s0,8(sp)
    80002350:	01010413          	addi	s0,sp,16
    80002354:	00813403          	ld	s0,8(sp)
    80002358:	01010113          	addi	sp,sp,16
    8000235c:	00008067          	ret

0000000080002360 <usertrapret>:
    80002360:	ff010113          	addi	sp,sp,-16
    80002364:	00813423          	sd	s0,8(sp)
    80002368:	01010413          	addi	s0,sp,16
    8000236c:	00813403          	ld	s0,8(sp)
    80002370:	01010113          	addi	sp,sp,16
    80002374:	00008067          	ret

0000000080002378 <kerneltrap>:
    80002378:	fe010113          	addi	sp,sp,-32
    8000237c:	00813823          	sd	s0,16(sp)
    80002380:	00113c23          	sd	ra,24(sp)
    80002384:	00913423          	sd	s1,8(sp)
    80002388:	02010413          	addi	s0,sp,32
    8000238c:	142025f3          	csrr	a1,scause
    80002390:	100027f3          	csrr	a5,sstatus
    80002394:	0027f793          	andi	a5,a5,2
    80002398:	10079c63          	bnez	a5,800024b0 <kerneltrap+0x138>
    8000239c:	142027f3          	csrr	a5,scause
    800023a0:	0207ce63          	bltz	a5,800023dc <kerneltrap+0x64>
    800023a4:	00003517          	auipc	a0,0x3
    800023a8:	dc450513          	addi	a0,a0,-572 # 80005168 <CONSOLE_STATUS+0x158>
    800023ac:	00001097          	auipc	ra,0x1
    800023b0:	88c080e7          	jalr	-1908(ra) # 80002c38 <__printf>
    800023b4:	141025f3          	csrr	a1,sepc
    800023b8:	14302673          	csrr	a2,stval
    800023bc:	00003517          	auipc	a0,0x3
    800023c0:	dbc50513          	addi	a0,a0,-580 # 80005178 <CONSOLE_STATUS+0x168>
    800023c4:	00001097          	auipc	ra,0x1
    800023c8:	874080e7          	jalr	-1932(ra) # 80002c38 <__printf>
    800023cc:	00003517          	auipc	a0,0x3
    800023d0:	dc450513          	addi	a0,a0,-572 # 80005190 <CONSOLE_STATUS+0x180>
    800023d4:	00001097          	auipc	ra,0x1
    800023d8:	808080e7          	jalr	-2040(ra) # 80002bdc <panic>
    800023dc:	0ff7f713          	andi	a4,a5,255
    800023e0:	00900693          	li	a3,9
    800023e4:	04d70063          	beq	a4,a3,80002424 <kerneltrap+0xac>
    800023e8:	fff00713          	li	a4,-1
    800023ec:	03f71713          	slli	a4,a4,0x3f
    800023f0:	00170713          	addi	a4,a4,1
    800023f4:	fae798e3          	bne	a5,a4,800023a4 <kerneltrap+0x2c>
    800023f8:	00000097          	auipc	ra,0x0
    800023fc:	e00080e7          	jalr	-512(ra) # 800021f8 <cpuid>
    80002400:	06050663          	beqz	a0,8000246c <kerneltrap+0xf4>
    80002404:	144027f3          	csrr	a5,sip
    80002408:	ffd7f793          	andi	a5,a5,-3
    8000240c:	14479073          	csrw	sip,a5
    80002410:	01813083          	ld	ra,24(sp)
    80002414:	01013403          	ld	s0,16(sp)
    80002418:	00813483          	ld	s1,8(sp)
    8000241c:	02010113          	addi	sp,sp,32
    80002420:	00008067          	ret
    80002424:	00000097          	auipc	ra,0x0
    80002428:	3d0080e7          	jalr	976(ra) # 800027f4 <plic_claim>
    8000242c:	00a00793          	li	a5,10
    80002430:	00050493          	mv	s1,a0
    80002434:	06f50863          	beq	a0,a5,800024a4 <kerneltrap+0x12c>
    80002438:	fc050ce3          	beqz	a0,80002410 <kerneltrap+0x98>
    8000243c:	00050593          	mv	a1,a0
    80002440:	00003517          	auipc	a0,0x3
    80002444:	d0850513          	addi	a0,a0,-760 # 80005148 <CONSOLE_STATUS+0x138>
    80002448:	00000097          	auipc	ra,0x0
    8000244c:	7f0080e7          	jalr	2032(ra) # 80002c38 <__printf>
    80002450:	01013403          	ld	s0,16(sp)
    80002454:	01813083          	ld	ra,24(sp)
    80002458:	00048513          	mv	a0,s1
    8000245c:	00813483          	ld	s1,8(sp)
    80002460:	02010113          	addi	sp,sp,32
    80002464:	00000317          	auipc	t1,0x0
    80002468:	3c830067          	jr	968(t1) # 8000282c <plic_complete>
    8000246c:	00004517          	auipc	a0,0x4
    80002470:	5b450513          	addi	a0,a0,1460 # 80006a20 <tickslock>
    80002474:	00001097          	auipc	ra,0x1
    80002478:	498080e7          	jalr	1176(ra) # 8000390c <acquire>
    8000247c:	00003717          	auipc	a4,0x3
    80002480:	48870713          	addi	a4,a4,1160 # 80005904 <ticks>
    80002484:	00072783          	lw	a5,0(a4)
    80002488:	00004517          	auipc	a0,0x4
    8000248c:	59850513          	addi	a0,a0,1432 # 80006a20 <tickslock>
    80002490:	0017879b          	addiw	a5,a5,1
    80002494:	00f72023          	sw	a5,0(a4)
    80002498:	00001097          	auipc	ra,0x1
    8000249c:	540080e7          	jalr	1344(ra) # 800039d8 <release>
    800024a0:	f65ff06f          	j	80002404 <kerneltrap+0x8c>
    800024a4:	00001097          	auipc	ra,0x1
    800024a8:	09c080e7          	jalr	156(ra) # 80003540 <uartintr>
    800024ac:	fa5ff06f          	j	80002450 <kerneltrap+0xd8>
    800024b0:	00003517          	auipc	a0,0x3
    800024b4:	c7850513          	addi	a0,a0,-904 # 80005128 <CONSOLE_STATUS+0x118>
    800024b8:	00000097          	auipc	ra,0x0
    800024bc:	724080e7          	jalr	1828(ra) # 80002bdc <panic>

00000000800024c0 <clockintr>:
    800024c0:	fe010113          	addi	sp,sp,-32
    800024c4:	00813823          	sd	s0,16(sp)
    800024c8:	00913423          	sd	s1,8(sp)
    800024cc:	00113c23          	sd	ra,24(sp)
    800024d0:	02010413          	addi	s0,sp,32
    800024d4:	00004497          	auipc	s1,0x4
    800024d8:	54c48493          	addi	s1,s1,1356 # 80006a20 <tickslock>
    800024dc:	00048513          	mv	a0,s1
    800024e0:	00001097          	auipc	ra,0x1
    800024e4:	42c080e7          	jalr	1068(ra) # 8000390c <acquire>
    800024e8:	00003717          	auipc	a4,0x3
    800024ec:	41c70713          	addi	a4,a4,1052 # 80005904 <ticks>
    800024f0:	00072783          	lw	a5,0(a4)
    800024f4:	01013403          	ld	s0,16(sp)
    800024f8:	01813083          	ld	ra,24(sp)
    800024fc:	00048513          	mv	a0,s1
    80002500:	0017879b          	addiw	a5,a5,1
    80002504:	00813483          	ld	s1,8(sp)
    80002508:	00f72023          	sw	a5,0(a4)
    8000250c:	02010113          	addi	sp,sp,32
    80002510:	00001317          	auipc	t1,0x1
    80002514:	4c830067          	jr	1224(t1) # 800039d8 <release>

0000000080002518 <devintr>:
    80002518:	142027f3          	csrr	a5,scause
    8000251c:	00000513          	li	a0,0
    80002520:	0007c463          	bltz	a5,80002528 <devintr+0x10>
    80002524:	00008067          	ret
    80002528:	fe010113          	addi	sp,sp,-32
    8000252c:	00813823          	sd	s0,16(sp)
    80002530:	00113c23          	sd	ra,24(sp)
    80002534:	00913423          	sd	s1,8(sp)
    80002538:	02010413          	addi	s0,sp,32
    8000253c:	0ff7f713          	andi	a4,a5,255
    80002540:	00900693          	li	a3,9
    80002544:	04d70c63          	beq	a4,a3,8000259c <devintr+0x84>
    80002548:	fff00713          	li	a4,-1
    8000254c:	03f71713          	slli	a4,a4,0x3f
    80002550:	00170713          	addi	a4,a4,1
    80002554:	00e78c63          	beq	a5,a4,8000256c <devintr+0x54>
    80002558:	01813083          	ld	ra,24(sp)
    8000255c:	01013403          	ld	s0,16(sp)
    80002560:	00813483          	ld	s1,8(sp)
    80002564:	02010113          	addi	sp,sp,32
    80002568:	00008067          	ret
    8000256c:	00000097          	auipc	ra,0x0
    80002570:	c8c080e7          	jalr	-884(ra) # 800021f8 <cpuid>
    80002574:	06050663          	beqz	a0,800025e0 <devintr+0xc8>
    80002578:	144027f3          	csrr	a5,sip
    8000257c:	ffd7f793          	andi	a5,a5,-3
    80002580:	14479073          	csrw	sip,a5
    80002584:	01813083          	ld	ra,24(sp)
    80002588:	01013403          	ld	s0,16(sp)
    8000258c:	00813483          	ld	s1,8(sp)
    80002590:	00200513          	li	a0,2
    80002594:	02010113          	addi	sp,sp,32
    80002598:	00008067          	ret
    8000259c:	00000097          	auipc	ra,0x0
    800025a0:	258080e7          	jalr	600(ra) # 800027f4 <plic_claim>
    800025a4:	00a00793          	li	a5,10
    800025a8:	00050493          	mv	s1,a0
    800025ac:	06f50663          	beq	a0,a5,80002618 <devintr+0x100>
    800025b0:	00100513          	li	a0,1
    800025b4:	fa0482e3          	beqz	s1,80002558 <devintr+0x40>
    800025b8:	00048593          	mv	a1,s1
    800025bc:	00003517          	auipc	a0,0x3
    800025c0:	b8c50513          	addi	a0,a0,-1140 # 80005148 <CONSOLE_STATUS+0x138>
    800025c4:	00000097          	auipc	ra,0x0
    800025c8:	674080e7          	jalr	1652(ra) # 80002c38 <__printf>
    800025cc:	00048513          	mv	a0,s1
    800025d0:	00000097          	auipc	ra,0x0
    800025d4:	25c080e7          	jalr	604(ra) # 8000282c <plic_complete>
    800025d8:	00100513          	li	a0,1
    800025dc:	f7dff06f          	j	80002558 <devintr+0x40>
    800025e0:	00004517          	auipc	a0,0x4
    800025e4:	44050513          	addi	a0,a0,1088 # 80006a20 <tickslock>
    800025e8:	00001097          	auipc	ra,0x1
    800025ec:	324080e7          	jalr	804(ra) # 8000390c <acquire>
    800025f0:	00003717          	auipc	a4,0x3
    800025f4:	31470713          	addi	a4,a4,788 # 80005904 <ticks>
    800025f8:	00072783          	lw	a5,0(a4)
    800025fc:	00004517          	auipc	a0,0x4
    80002600:	42450513          	addi	a0,a0,1060 # 80006a20 <tickslock>
    80002604:	0017879b          	addiw	a5,a5,1
    80002608:	00f72023          	sw	a5,0(a4)
    8000260c:	00001097          	auipc	ra,0x1
    80002610:	3cc080e7          	jalr	972(ra) # 800039d8 <release>
    80002614:	f65ff06f          	j	80002578 <devintr+0x60>
    80002618:	00001097          	auipc	ra,0x1
    8000261c:	f28080e7          	jalr	-216(ra) # 80003540 <uartintr>
    80002620:	fadff06f          	j	800025cc <devintr+0xb4>
	...

0000000080002630 <kernelvec>:
    80002630:	f0010113          	addi	sp,sp,-256
    80002634:	00113023          	sd	ra,0(sp)
    80002638:	00213423          	sd	sp,8(sp)
    8000263c:	00313823          	sd	gp,16(sp)
    80002640:	00413c23          	sd	tp,24(sp)
    80002644:	02513023          	sd	t0,32(sp)
    80002648:	02613423          	sd	t1,40(sp)
    8000264c:	02713823          	sd	t2,48(sp)
    80002650:	02813c23          	sd	s0,56(sp)
    80002654:	04913023          	sd	s1,64(sp)
    80002658:	04a13423          	sd	a0,72(sp)
    8000265c:	04b13823          	sd	a1,80(sp)
    80002660:	04c13c23          	sd	a2,88(sp)
    80002664:	06d13023          	sd	a3,96(sp)
    80002668:	06e13423          	sd	a4,104(sp)
    8000266c:	06f13823          	sd	a5,112(sp)
    80002670:	07013c23          	sd	a6,120(sp)
    80002674:	09113023          	sd	a7,128(sp)
    80002678:	09213423          	sd	s2,136(sp)
    8000267c:	09313823          	sd	s3,144(sp)
    80002680:	09413c23          	sd	s4,152(sp)
    80002684:	0b513023          	sd	s5,160(sp)
    80002688:	0b613423          	sd	s6,168(sp)
    8000268c:	0b713823          	sd	s7,176(sp)
    80002690:	0b813c23          	sd	s8,184(sp)
    80002694:	0d913023          	sd	s9,192(sp)
    80002698:	0da13423          	sd	s10,200(sp)
    8000269c:	0db13823          	sd	s11,208(sp)
    800026a0:	0dc13c23          	sd	t3,216(sp)
    800026a4:	0fd13023          	sd	t4,224(sp)
    800026a8:	0fe13423          	sd	t5,232(sp)
    800026ac:	0ff13823          	sd	t6,240(sp)
    800026b0:	cc9ff0ef          	jal	ra,80002378 <kerneltrap>
    800026b4:	00013083          	ld	ra,0(sp)
    800026b8:	00813103          	ld	sp,8(sp)
    800026bc:	01013183          	ld	gp,16(sp)
    800026c0:	02013283          	ld	t0,32(sp)
    800026c4:	02813303          	ld	t1,40(sp)
    800026c8:	03013383          	ld	t2,48(sp)
    800026cc:	03813403          	ld	s0,56(sp)
    800026d0:	04013483          	ld	s1,64(sp)
    800026d4:	04813503          	ld	a0,72(sp)
    800026d8:	05013583          	ld	a1,80(sp)
    800026dc:	05813603          	ld	a2,88(sp)
    800026e0:	06013683          	ld	a3,96(sp)
    800026e4:	06813703          	ld	a4,104(sp)
    800026e8:	07013783          	ld	a5,112(sp)
    800026ec:	07813803          	ld	a6,120(sp)
    800026f0:	08013883          	ld	a7,128(sp)
    800026f4:	08813903          	ld	s2,136(sp)
    800026f8:	09013983          	ld	s3,144(sp)
    800026fc:	09813a03          	ld	s4,152(sp)
    80002700:	0a013a83          	ld	s5,160(sp)
    80002704:	0a813b03          	ld	s6,168(sp)
    80002708:	0b013b83          	ld	s7,176(sp)
    8000270c:	0b813c03          	ld	s8,184(sp)
    80002710:	0c013c83          	ld	s9,192(sp)
    80002714:	0c813d03          	ld	s10,200(sp)
    80002718:	0d013d83          	ld	s11,208(sp)
    8000271c:	0d813e03          	ld	t3,216(sp)
    80002720:	0e013e83          	ld	t4,224(sp)
    80002724:	0e813f03          	ld	t5,232(sp)
    80002728:	0f013f83          	ld	t6,240(sp)
    8000272c:	10010113          	addi	sp,sp,256
    80002730:	10200073          	sret
    80002734:	00000013          	nop
    80002738:	00000013          	nop
    8000273c:	00000013          	nop

0000000080002740 <timervec>:
    80002740:	34051573          	csrrw	a0,mscratch,a0
    80002744:	00b53023          	sd	a1,0(a0)
    80002748:	00c53423          	sd	a2,8(a0)
    8000274c:	00d53823          	sd	a3,16(a0)
    80002750:	01853583          	ld	a1,24(a0)
    80002754:	02053603          	ld	a2,32(a0)
    80002758:	0005b683          	ld	a3,0(a1)
    8000275c:	00c686b3          	add	a3,a3,a2
    80002760:	00d5b023          	sd	a3,0(a1)
    80002764:	00200593          	li	a1,2
    80002768:	14459073          	csrw	sip,a1
    8000276c:	01053683          	ld	a3,16(a0)
    80002770:	00853603          	ld	a2,8(a0)
    80002774:	00053583          	ld	a1,0(a0)
    80002778:	34051573          	csrrw	a0,mscratch,a0
    8000277c:	30200073          	mret

0000000080002780 <plicinit>:
    80002780:	ff010113          	addi	sp,sp,-16
    80002784:	00813423          	sd	s0,8(sp)
    80002788:	01010413          	addi	s0,sp,16
    8000278c:	00813403          	ld	s0,8(sp)
    80002790:	0c0007b7          	lui	a5,0xc000
    80002794:	00100713          	li	a4,1
    80002798:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000279c:	00e7a223          	sw	a4,4(a5)
    800027a0:	01010113          	addi	sp,sp,16
    800027a4:	00008067          	ret

00000000800027a8 <plicinithart>:
    800027a8:	ff010113          	addi	sp,sp,-16
    800027ac:	00813023          	sd	s0,0(sp)
    800027b0:	00113423          	sd	ra,8(sp)
    800027b4:	01010413          	addi	s0,sp,16
    800027b8:	00000097          	auipc	ra,0x0
    800027bc:	a40080e7          	jalr	-1472(ra) # 800021f8 <cpuid>
    800027c0:	0085171b          	slliw	a4,a0,0x8
    800027c4:	0c0027b7          	lui	a5,0xc002
    800027c8:	00e787b3          	add	a5,a5,a4
    800027cc:	40200713          	li	a4,1026
    800027d0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    800027d4:	00813083          	ld	ra,8(sp)
    800027d8:	00013403          	ld	s0,0(sp)
    800027dc:	00d5151b          	slliw	a0,a0,0xd
    800027e0:	0c2017b7          	lui	a5,0xc201
    800027e4:	00a78533          	add	a0,a5,a0
    800027e8:	00052023          	sw	zero,0(a0)
    800027ec:	01010113          	addi	sp,sp,16
    800027f0:	00008067          	ret

00000000800027f4 <plic_claim>:
    800027f4:	ff010113          	addi	sp,sp,-16
    800027f8:	00813023          	sd	s0,0(sp)
    800027fc:	00113423          	sd	ra,8(sp)
    80002800:	01010413          	addi	s0,sp,16
    80002804:	00000097          	auipc	ra,0x0
    80002808:	9f4080e7          	jalr	-1548(ra) # 800021f8 <cpuid>
    8000280c:	00813083          	ld	ra,8(sp)
    80002810:	00013403          	ld	s0,0(sp)
    80002814:	00d5151b          	slliw	a0,a0,0xd
    80002818:	0c2017b7          	lui	a5,0xc201
    8000281c:	00a78533          	add	a0,a5,a0
    80002820:	00452503          	lw	a0,4(a0)
    80002824:	01010113          	addi	sp,sp,16
    80002828:	00008067          	ret

000000008000282c <plic_complete>:
    8000282c:	fe010113          	addi	sp,sp,-32
    80002830:	00813823          	sd	s0,16(sp)
    80002834:	00913423          	sd	s1,8(sp)
    80002838:	00113c23          	sd	ra,24(sp)
    8000283c:	02010413          	addi	s0,sp,32
    80002840:	00050493          	mv	s1,a0
    80002844:	00000097          	auipc	ra,0x0
    80002848:	9b4080e7          	jalr	-1612(ra) # 800021f8 <cpuid>
    8000284c:	01813083          	ld	ra,24(sp)
    80002850:	01013403          	ld	s0,16(sp)
    80002854:	00d5179b          	slliw	a5,a0,0xd
    80002858:	0c201737          	lui	a4,0xc201
    8000285c:	00f707b3          	add	a5,a4,a5
    80002860:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002864:	00813483          	ld	s1,8(sp)
    80002868:	02010113          	addi	sp,sp,32
    8000286c:	00008067          	ret

0000000080002870 <consolewrite>:
    80002870:	fb010113          	addi	sp,sp,-80
    80002874:	04813023          	sd	s0,64(sp)
    80002878:	04113423          	sd	ra,72(sp)
    8000287c:	02913c23          	sd	s1,56(sp)
    80002880:	03213823          	sd	s2,48(sp)
    80002884:	03313423          	sd	s3,40(sp)
    80002888:	03413023          	sd	s4,32(sp)
    8000288c:	01513c23          	sd	s5,24(sp)
    80002890:	05010413          	addi	s0,sp,80
    80002894:	06c05c63          	blez	a2,8000290c <consolewrite+0x9c>
    80002898:	00060993          	mv	s3,a2
    8000289c:	00050a13          	mv	s4,a0
    800028a0:	00058493          	mv	s1,a1
    800028a4:	00000913          	li	s2,0
    800028a8:	fff00a93          	li	s5,-1
    800028ac:	01c0006f          	j	800028c8 <consolewrite+0x58>
    800028b0:	fbf44503          	lbu	a0,-65(s0)
    800028b4:	0019091b          	addiw	s2,s2,1
    800028b8:	00148493          	addi	s1,s1,1
    800028bc:	00001097          	auipc	ra,0x1
    800028c0:	a9c080e7          	jalr	-1380(ra) # 80003358 <uartputc>
    800028c4:	03298063          	beq	s3,s2,800028e4 <consolewrite+0x74>
    800028c8:	00048613          	mv	a2,s1
    800028cc:	00100693          	li	a3,1
    800028d0:	000a0593          	mv	a1,s4
    800028d4:	fbf40513          	addi	a0,s0,-65
    800028d8:	00000097          	auipc	ra,0x0
    800028dc:	9d8080e7          	jalr	-1576(ra) # 800022b0 <either_copyin>
    800028e0:	fd5518e3          	bne	a0,s5,800028b0 <consolewrite+0x40>
    800028e4:	04813083          	ld	ra,72(sp)
    800028e8:	04013403          	ld	s0,64(sp)
    800028ec:	03813483          	ld	s1,56(sp)
    800028f0:	02813983          	ld	s3,40(sp)
    800028f4:	02013a03          	ld	s4,32(sp)
    800028f8:	01813a83          	ld	s5,24(sp)
    800028fc:	00090513          	mv	a0,s2
    80002900:	03013903          	ld	s2,48(sp)
    80002904:	05010113          	addi	sp,sp,80
    80002908:	00008067          	ret
    8000290c:	00000913          	li	s2,0
    80002910:	fd5ff06f          	j	800028e4 <consolewrite+0x74>

0000000080002914 <consoleread>:
    80002914:	f9010113          	addi	sp,sp,-112
    80002918:	06813023          	sd	s0,96(sp)
    8000291c:	04913c23          	sd	s1,88(sp)
    80002920:	05213823          	sd	s2,80(sp)
    80002924:	05313423          	sd	s3,72(sp)
    80002928:	05413023          	sd	s4,64(sp)
    8000292c:	03513c23          	sd	s5,56(sp)
    80002930:	03613823          	sd	s6,48(sp)
    80002934:	03713423          	sd	s7,40(sp)
    80002938:	03813023          	sd	s8,32(sp)
    8000293c:	06113423          	sd	ra,104(sp)
    80002940:	01913c23          	sd	s9,24(sp)
    80002944:	07010413          	addi	s0,sp,112
    80002948:	00060b93          	mv	s7,a2
    8000294c:	00050913          	mv	s2,a0
    80002950:	00058c13          	mv	s8,a1
    80002954:	00060b1b          	sext.w	s6,a2
    80002958:	00004497          	auipc	s1,0x4
    8000295c:	0e048493          	addi	s1,s1,224 # 80006a38 <cons>
    80002960:	00400993          	li	s3,4
    80002964:	fff00a13          	li	s4,-1
    80002968:	00a00a93          	li	s5,10
    8000296c:	05705e63          	blez	s7,800029c8 <consoleread+0xb4>
    80002970:	09c4a703          	lw	a4,156(s1)
    80002974:	0984a783          	lw	a5,152(s1)
    80002978:	0007071b          	sext.w	a4,a4
    8000297c:	08e78463          	beq	a5,a4,80002a04 <consoleread+0xf0>
    80002980:	07f7f713          	andi	a4,a5,127
    80002984:	00e48733          	add	a4,s1,a4
    80002988:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000298c:	0017869b          	addiw	a3,a5,1
    80002990:	08d4ac23          	sw	a3,152(s1)
    80002994:	00070c9b          	sext.w	s9,a4
    80002998:	0b370663          	beq	a4,s3,80002a44 <consoleread+0x130>
    8000299c:	00100693          	li	a3,1
    800029a0:	f9f40613          	addi	a2,s0,-97
    800029a4:	000c0593          	mv	a1,s8
    800029a8:	00090513          	mv	a0,s2
    800029ac:	f8e40fa3          	sb	a4,-97(s0)
    800029b0:	00000097          	auipc	ra,0x0
    800029b4:	8b4080e7          	jalr	-1868(ra) # 80002264 <either_copyout>
    800029b8:	01450863          	beq	a0,s4,800029c8 <consoleread+0xb4>
    800029bc:	001c0c13          	addi	s8,s8,1
    800029c0:	fffb8b9b          	addiw	s7,s7,-1
    800029c4:	fb5c94e3          	bne	s9,s5,8000296c <consoleread+0x58>
    800029c8:	000b851b          	sext.w	a0,s7
    800029cc:	06813083          	ld	ra,104(sp)
    800029d0:	06013403          	ld	s0,96(sp)
    800029d4:	05813483          	ld	s1,88(sp)
    800029d8:	05013903          	ld	s2,80(sp)
    800029dc:	04813983          	ld	s3,72(sp)
    800029e0:	04013a03          	ld	s4,64(sp)
    800029e4:	03813a83          	ld	s5,56(sp)
    800029e8:	02813b83          	ld	s7,40(sp)
    800029ec:	02013c03          	ld	s8,32(sp)
    800029f0:	01813c83          	ld	s9,24(sp)
    800029f4:	40ab053b          	subw	a0,s6,a0
    800029f8:	03013b03          	ld	s6,48(sp)
    800029fc:	07010113          	addi	sp,sp,112
    80002a00:	00008067          	ret
    80002a04:	00001097          	auipc	ra,0x1
    80002a08:	1d8080e7          	jalr	472(ra) # 80003bdc <push_on>
    80002a0c:	0984a703          	lw	a4,152(s1)
    80002a10:	09c4a783          	lw	a5,156(s1)
    80002a14:	0007879b          	sext.w	a5,a5
    80002a18:	fef70ce3          	beq	a4,a5,80002a10 <consoleread+0xfc>
    80002a1c:	00001097          	auipc	ra,0x1
    80002a20:	234080e7          	jalr	564(ra) # 80003c50 <pop_on>
    80002a24:	0984a783          	lw	a5,152(s1)
    80002a28:	07f7f713          	andi	a4,a5,127
    80002a2c:	00e48733          	add	a4,s1,a4
    80002a30:	01874703          	lbu	a4,24(a4)
    80002a34:	0017869b          	addiw	a3,a5,1
    80002a38:	08d4ac23          	sw	a3,152(s1)
    80002a3c:	00070c9b          	sext.w	s9,a4
    80002a40:	f5371ee3          	bne	a4,s3,8000299c <consoleread+0x88>
    80002a44:	000b851b          	sext.w	a0,s7
    80002a48:	f96bf2e3          	bgeu	s7,s6,800029cc <consoleread+0xb8>
    80002a4c:	08f4ac23          	sw	a5,152(s1)
    80002a50:	f7dff06f          	j	800029cc <consoleread+0xb8>

0000000080002a54 <consputc>:
    80002a54:	10000793          	li	a5,256
    80002a58:	00f50663          	beq	a0,a5,80002a64 <consputc+0x10>
    80002a5c:	00001317          	auipc	t1,0x1
    80002a60:	9f430067          	jr	-1548(t1) # 80003450 <uartputc_sync>
    80002a64:	ff010113          	addi	sp,sp,-16
    80002a68:	00113423          	sd	ra,8(sp)
    80002a6c:	00813023          	sd	s0,0(sp)
    80002a70:	01010413          	addi	s0,sp,16
    80002a74:	00800513          	li	a0,8
    80002a78:	00001097          	auipc	ra,0x1
    80002a7c:	9d8080e7          	jalr	-1576(ra) # 80003450 <uartputc_sync>
    80002a80:	02000513          	li	a0,32
    80002a84:	00001097          	auipc	ra,0x1
    80002a88:	9cc080e7          	jalr	-1588(ra) # 80003450 <uartputc_sync>
    80002a8c:	00013403          	ld	s0,0(sp)
    80002a90:	00813083          	ld	ra,8(sp)
    80002a94:	00800513          	li	a0,8
    80002a98:	01010113          	addi	sp,sp,16
    80002a9c:	00001317          	auipc	t1,0x1
    80002aa0:	9b430067          	jr	-1612(t1) # 80003450 <uartputc_sync>

0000000080002aa4 <consoleintr>:
    80002aa4:	fe010113          	addi	sp,sp,-32
    80002aa8:	00813823          	sd	s0,16(sp)
    80002aac:	00913423          	sd	s1,8(sp)
    80002ab0:	01213023          	sd	s2,0(sp)
    80002ab4:	00113c23          	sd	ra,24(sp)
    80002ab8:	02010413          	addi	s0,sp,32
    80002abc:	00004917          	auipc	s2,0x4
    80002ac0:	f7c90913          	addi	s2,s2,-132 # 80006a38 <cons>
    80002ac4:	00050493          	mv	s1,a0
    80002ac8:	00090513          	mv	a0,s2
    80002acc:	00001097          	auipc	ra,0x1
    80002ad0:	e40080e7          	jalr	-448(ra) # 8000390c <acquire>
    80002ad4:	02048c63          	beqz	s1,80002b0c <consoleintr+0x68>
    80002ad8:	0a092783          	lw	a5,160(s2)
    80002adc:	09892703          	lw	a4,152(s2)
    80002ae0:	07f00693          	li	a3,127
    80002ae4:	40e7873b          	subw	a4,a5,a4
    80002ae8:	02e6e263          	bltu	a3,a4,80002b0c <consoleintr+0x68>
    80002aec:	00d00713          	li	a4,13
    80002af0:	04e48063          	beq	s1,a4,80002b30 <consoleintr+0x8c>
    80002af4:	07f7f713          	andi	a4,a5,127
    80002af8:	00e90733          	add	a4,s2,a4
    80002afc:	0017879b          	addiw	a5,a5,1
    80002b00:	0af92023          	sw	a5,160(s2)
    80002b04:	00970c23          	sb	s1,24(a4)
    80002b08:	08f92e23          	sw	a5,156(s2)
    80002b0c:	01013403          	ld	s0,16(sp)
    80002b10:	01813083          	ld	ra,24(sp)
    80002b14:	00813483          	ld	s1,8(sp)
    80002b18:	00013903          	ld	s2,0(sp)
    80002b1c:	00004517          	auipc	a0,0x4
    80002b20:	f1c50513          	addi	a0,a0,-228 # 80006a38 <cons>
    80002b24:	02010113          	addi	sp,sp,32
    80002b28:	00001317          	auipc	t1,0x1
    80002b2c:	eb030067          	jr	-336(t1) # 800039d8 <release>
    80002b30:	00a00493          	li	s1,10
    80002b34:	fc1ff06f          	j	80002af4 <consoleintr+0x50>

0000000080002b38 <consoleinit>:
    80002b38:	fe010113          	addi	sp,sp,-32
    80002b3c:	00113c23          	sd	ra,24(sp)
    80002b40:	00813823          	sd	s0,16(sp)
    80002b44:	00913423          	sd	s1,8(sp)
    80002b48:	02010413          	addi	s0,sp,32
    80002b4c:	00004497          	auipc	s1,0x4
    80002b50:	eec48493          	addi	s1,s1,-276 # 80006a38 <cons>
    80002b54:	00048513          	mv	a0,s1
    80002b58:	00002597          	auipc	a1,0x2
    80002b5c:	64858593          	addi	a1,a1,1608 # 800051a0 <CONSOLE_STATUS+0x190>
    80002b60:	00001097          	auipc	ra,0x1
    80002b64:	d88080e7          	jalr	-632(ra) # 800038e8 <initlock>
    80002b68:	00000097          	auipc	ra,0x0
    80002b6c:	7ac080e7          	jalr	1964(ra) # 80003314 <uartinit>
    80002b70:	01813083          	ld	ra,24(sp)
    80002b74:	01013403          	ld	s0,16(sp)
    80002b78:	00000797          	auipc	a5,0x0
    80002b7c:	d9c78793          	addi	a5,a5,-612 # 80002914 <consoleread>
    80002b80:	0af4bc23          	sd	a5,184(s1)
    80002b84:	00000797          	auipc	a5,0x0
    80002b88:	cec78793          	addi	a5,a5,-788 # 80002870 <consolewrite>
    80002b8c:	0cf4b023          	sd	a5,192(s1)
    80002b90:	00813483          	ld	s1,8(sp)
    80002b94:	02010113          	addi	sp,sp,32
    80002b98:	00008067          	ret

0000000080002b9c <console_read>:
    80002b9c:	ff010113          	addi	sp,sp,-16
    80002ba0:	00813423          	sd	s0,8(sp)
    80002ba4:	01010413          	addi	s0,sp,16
    80002ba8:	00813403          	ld	s0,8(sp)
    80002bac:	00004317          	auipc	t1,0x4
    80002bb0:	f4433303          	ld	t1,-188(t1) # 80006af0 <devsw+0x10>
    80002bb4:	01010113          	addi	sp,sp,16
    80002bb8:	00030067          	jr	t1

0000000080002bbc <console_write>:
    80002bbc:	ff010113          	addi	sp,sp,-16
    80002bc0:	00813423          	sd	s0,8(sp)
    80002bc4:	01010413          	addi	s0,sp,16
    80002bc8:	00813403          	ld	s0,8(sp)
    80002bcc:	00004317          	auipc	t1,0x4
    80002bd0:	f2c33303          	ld	t1,-212(t1) # 80006af8 <devsw+0x18>
    80002bd4:	01010113          	addi	sp,sp,16
    80002bd8:	00030067          	jr	t1

0000000080002bdc <panic>:
    80002bdc:	fe010113          	addi	sp,sp,-32
    80002be0:	00113c23          	sd	ra,24(sp)
    80002be4:	00813823          	sd	s0,16(sp)
    80002be8:	00913423          	sd	s1,8(sp)
    80002bec:	02010413          	addi	s0,sp,32
    80002bf0:	00050493          	mv	s1,a0
    80002bf4:	00002517          	auipc	a0,0x2
    80002bf8:	5b450513          	addi	a0,a0,1460 # 800051a8 <CONSOLE_STATUS+0x198>
    80002bfc:	00004797          	auipc	a5,0x4
    80002c00:	f807ae23          	sw	zero,-100(a5) # 80006b98 <pr+0x18>
    80002c04:	00000097          	auipc	ra,0x0
    80002c08:	034080e7          	jalr	52(ra) # 80002c38 <__printf>
    80002c0c:	00048513          	mv	a0,s1
    80002c10:	00000097          	auipc	ra,0x0
    80002c14:	028080e7          	jalr	40(ra) # 80002c38 <__printf>
    80002c18:	00002517          	auipc	a0,0x2
    80002c1c:	57050513          	addi	a0,a0,1392 # 80005188 <CONSOLE_STATUS+0x178>
    80002c20:	00000097          	auipc	ra,0x0
    80002c24:	018080e7          	jalr	24(ra) # 80002c38 <__printf>
    80002c28:	00100793          	li	a5,1
    80002c2c:	00003717          	auipc	a4,0x3
    80002c30:	ccf72e23          	sw	a5,-804(a4) # 80005908 <panicked>
    80002c34:	0000006f          	j	80002c34 <panic+0x58>

0000000080002c38 <__printf>:
    80002c38:	f3010113          	addi	sp,sp,-208
    80002c3c:	08813023          	sd	s0,128(sp)
    80002c40:	07313423          	sd	s3,104(sp)
    80002c44:	09010413          	addi	s0,sp,144
    80002c48:	05813023          	sd	s8,64(sp)
    80002c4c:	08113423          	sd	ra,136(sp)
    80002c50:	06913c23          	sd	s1,120(sp)
    80002c54:	07213823          	sd	s2,112(sp)
    80002c58:	07413023          	sd	s4,96(sp)
    80002c5c:	05513c23          	sd	s5,88(sp)
    80002c60:	05613823          	sd	s6,80(sp)
    80002c64:	05713423          	sd	s7,72(sp)
    80002c68:	03913c23          	sd	s9,56(sp)
    80002c6c:	03a13823          	sd	s10,48(sp)
    80002c70:	03b13423          	sd	s11,40(sp)
    80002c74:	00004317          	auipc	t1,0x4
    80002c78:	f0c30313          	addi	t1,t1,-244 # 80006b80 <pr>
    80002c7c:	01832c03          	lw	s8,24(t1)
    80002c80:	00b43423          	sd	a1,8(s0)
    80002c84:	00c43823          	sd	a2,16(s0)
    80002c88:	00d43c23          	sd	a3,24(s0)
    80002c8c:	02e43023          	sd	a4,32(s0)
    80002c90:	02f43423          	sd	a5,40(s0)
    80002c94:	03043823          	sd	a6,48(s0)
    80002c98:	03143c23          	sd	a7,56(s0)
    80002c9c:	00050993          	mv	s3,a0
    80002ca0:	4a0c1663          	bnez	s8,8000314c <__printf+0x514>
    80002ca4:	60098c63          	beqz	s3,800032bc <__printf+0x684>
    80002ca8:	0009c503          	lbu	a0,0(s3)
    80002cac:	00840793          	addi	a5,s0,8
    80002cb0:	f6f43c23          	sd	a5,-136(s0)
    80002cb4:	00000493          	li	s1,0
    80002cb8:	22050063          	beqz	a0,80002ed8 <__printf+0x2a0>
    80002cbc:	00002a37          	lui	s4,0x2
    80002cc0:	00018ab7          	lui	s5,0x18
    80002cc4:	000f4b37          	lui	s6,0xf4
    80002cc8:	00989bb7          	lui	s7,0x989
    80002ccc:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80002cd0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80002cd4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80002cd8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80002cdc:	00148c9b          	addiw	s9,s1,1
    80002ce0:	02500793          	li	a5,37
    80002ce4:	01998933          	add	s2,s3,s9
    80002ce8:	38f51263          	bne	a0,a5,8000306c <__printf+0x434>
    80002cec:	00094783          	lbu	a5,0(s2)
    80002cf0:	00078c9b          	sext.w	s9,a5
    80002cf4:	1e078263          	beqz	a5,80002ed8 <__printf+0x2a0>
    80002cf8:	0024849b          	addiw	s1,s1,2
    80002cfc:	07000713          	li	a4,112
    80002d00:	00998933          	add	s2,s3,s1
    80002d04:	38e78a63          	beq	a5,a4,80003098 <__printf+0x460>
    80002d08:	20f76863          	bltu	a4,a5,80002f18 <__printf+0x2e0>
    80002d0c:	42a78863          	beq	a5,a0,8000313c <__printf+0x504>
    80002d10:	06400713          	li	a4,100
    80002d14:	40e79663          	bne	a5,a4,80003120 <__printf+0x4e8>
    80002d18:	f7843783          	ld	a5,-136(s0)
    80002d1c:	0007a603          	lw	a2,0(a5)
    80002d20:	00878793          	addi	a5,a5,8
    80002d24:	f6f43c23          	sd	a5,-136(s0)
    80002d28:	42064a63          	bltz	a2,8000315c <__printf+0x524>
    80002d2c:	00a00713          	li	a4,10
    80002d30:	02e677bb          	remuw	a5,a2,a4
    80002d34:	00002d97          	auipc	s11,0x2
    80002d38:	49cd8d93          	addi	s11,s11,1180 # 800051d0 <digits>
    80002d3c:	00900593          	li	a1,9
    80002d40:	0006051b          	sext.w	a0,a2
    80002d44:	00000c93          	li	s9,0
    80002d48:	02079793          	slli	a5,a5,0x20
    80002d4c:	0207d793          	srli	a5,a5,0x20
    80002d50:	00fd87b3          	add	a5,s11,a5
    80002d54:	0007c783          	lbu	a5,0(a5)
    80002d58:	02e656bb          	divuw	a3,a2,a4
    80002d5c:	f8f40023          	sb	a5,-128(s0)
    80002d60:	14c5d863          	bge	a1,a2,80002eb0 <__printf+0x278>
    80002d64:	06300593          	li	a1,99
    80002d68:	00100c93          	li	s9,1
    80002d6c:	02e6f7bb          	remuw	a5,a3,a4
    80002d70:	02079793          	slli	a5,a5,0x20
    80002d74:	0207d793          	srli	a5,a5,0x20
    80002d78:	00fd87b3          	add	a5,s11,a5
    80002d7c:	0007c783          	lbu	a5,0(a5)
    80002d80:	02e6d73b          	divuw	a4,a3,a4
    80002d84:	f8f400a3          	sb	a5,-127(s0)
    80002d88:	12a5f463          	bgeu	a1,a0,80002eb0 <__printf+0x278>
    80002d8c:	00a00693          	li	a3,10
    80002d90:	00900593          	li	a1,9
    80002d94:	02d777bb          	remuw	a5,a4,a3
    80002d98:	02079793          	slli	a5,a5,0x20
    80002d9c:	0207d793          	srli	a5,a5,0x20
    80002da0:	00fd87b3          	add	a5,s11,a5
    80002da4:	0007c503          	lbu	a0,0(a5)
    80002da8:	02d757bb          	divuw	a5,a4,a3
    80002dac:	f8a40123          	sb	a0,-126(s0)
    80002db0:	48e5f263          	bgeu	a1,a4,80003234 <__printf+0x5fc>
    80002db4:	06300513          	li	a0,99
    80002db8:	02d7f5bb          	remuw	a1,a5,a3
    80002dbc:	02059593          	slli	a1,a1,0x20
    80002dc0:	0205d593          	srli	a1,a1,0x20
    80002dc4:	00bd85b3          	add	a1,s11,a1
    80002dc8:	0005c583          	lbu	a1,0(a1)
    80002dcc:	02d7d7bb          	divuw	a5,a5,a3
    80002dd0:	f8b401a3          	sb	a1,-125(s0)
    80002dd4:	48e57263          	bgeu	a0,a4,80003258 <__printf+0x620>
    80002dd8:	3e700513          	li	a0,999
    80002ddc:	02d7f5bb          	remuw	a1,a5,a3
    80002de0:	02059593          	slli	a1,a1,0x20
    80002de4:	0205d593          	srli	a1,a1,0x20
    80002de8:	00bd85b3          	add	a1,s11,a1
    80002dec:	0005c583          	lbu	a1,0(a1)
    80002df0:	02d7d7bb          	divuw	a5,a5,a3
    80002df4:	f8b40223          	sb	a1,-124(s0)
    80002df8:	46e57663          	bgeu	a0,a4,80003264 <__printf+0x62c>
    80002dfc:	02d7f5bb          	remuw	a1,a5,a3
    80002e00:	02059593          	slli	a1,a1,0x20
    80002e04:	0205d593          	srli	a1,a1,0x20
    80002e08:	00bd85b3          	add	a1,s11,a1
    80002e0c:	0005c583          	lbu	a1,0(a1)
    80002e10:	02d7d7bb          	divuw	a5,a5,a3
    80002e14:	f8b402a3          	sb	a1,-123(s0)
    80002e18:	46ea7863          	bgeu	s4,a4,80003288 <__printf+0x650>
    80002e1c:	02d7f5bb          	remuw	a1,a5,a3
    80002e20:	02059593          	slli	a1,a1,0x20
    80002e24:	0205d593          	srli	a1,a1,0x20
    80002e28:	00bd85b3          	add	a1,s11,a1
    80002e2c:	0005c583          	lbu	a1,0(a1)
    80002e30:	02d7d7bb          	divuw	a5,a5,a3
    80002e34:	f8b40323          	sb	a1,-122(s0)
    80002e38:	3eeaf863          	bgeu	s5,a4,80003228 <__printf+0x5f0>
    80002e3c:	02d7f5bb          	remuw	a1,a5,a3
    80002e40:	02059593          	slli	a1,a1,0x20
    80002e44:	0205d593          	srli	a1,a1,0x20
    80002e48:	00bd85b3          	add	a1,s11,a1
    80002e4c:	0005c583          	lbu	a1,0(a1)
    80002e50:	02d7d7bb          	divuw	a5,a5,a3
    80002e54:	f8b403a3          	sb	a1,-121(s0)
    80002e58:	42eb7e63          	bgeu	s6,a4,80003294 <__printf+0x65c>
    80002e5c:	02d7f5bb          	remuw	a1,a5,a3
    80002e60:	02059593          	slli	a1,a1,0x20
    80002e64:	0205d593          	srli	a1,a1,0x20
    80002e68:	00bd85b3          	add	a1,s11,a1
    80002e6c:	0005c583          	lbu	a1,0(a1)
    80002e70:	02d7d7bb          	divuw	a5,a5,a3
    80002e74:	f8b40423          	sb	a1,-120(s0)
    80002e78:	42ebfc63          	bgeu	s7,a4,800032b0 <__printf+0x678>
    80002e7c:	02079793          	slli	a5,a5,0x20
    80002e80:	0207d793          	srli	a5,a5,0x20
    80002e84:	00fd8db3          	add	s11,s11,a5
    80002e88:	000dc703          	lbu	a4,0(s11)
    80002e8c:	00a00793          	li	a5,10
    80002e90:	00900c93          	li	s9,9
    80002e94:	f8e404a3          	sb	a4,-119(s0)
    80002e98:	00065c63          	bgez	a2,80002eb0 <__printf+0x278>
    80002e9c:	f9040713          	addi	a4,s0,-112
    80002ea0:	00f70733          	add	a4,a4,a5
    80002ea4:	02d00693          	li	a3,45
    80002ea8:	fed70823          	sb	a3,-16(a4)
    80002eac:	00078c93          	mv	s9,a5
    80002eb0:	f8040793          	addi	a5,s0,-128
    80002eb4:	01978cb3          	add	s9,a5,s9
    80002eb8:	f7f40d13          	addi	s10,s0,-129
    80002ebc:	000cc503          	lbu	a0,0(s9)
    80002ec0:	fffc8c93          	addi	s9,s9,-1
    80002ec4:	00000097          	auipc	ra,0x0
    80002ec8:	b90080e7          	jalr	-1136(ra) # 80002a54 <consputc>
    80002ecc:	ffac98e3          	bne	s9,s10,80002ebc <__printf+0x284>
    80002ed0:	00094503          	lbu	a0,0(s2)
    80002ed4:	e00514e3          	bnez	a0,80002cdc <__printf+0xa4>
    80002ed8:	1a0c1663          	bnez	s8,80003084 <__printf+0x44c>
    80002edc:	08813083          	ld	ra,136(sp)
    80002ee0:	08013403          	ld	s0,128(sp)
    80002ee4:	07813483          	ld	s1,120(sp)
    80002ee8:	07013903          	ld	s2,112(sp)
    80002eec:	06813983          	ld	s3,104(sp)
    80002ef0:	06013a03          	ld	s4,96(sp)
    80002ef4:	05813a83          	ld	s5,88(sp)
    80002ef8:	05013b03          	ld	s6,80(sp)
    80002efc:	04813b83          	ld	s7,72(sp)
    80002f00:	04013c03          	ld	s8,64(sp)
    80002f04:	03813c83          	ld	s9,56(sp)
    80002f08:	03013d03          	ld	s10,48(sp)
    80002f0c:	02813d83          	ld	s11,40(sp)
    80002f10:	0d010113          	addi	sp,sp,208
    80002f14:	00008067          	ret
    80002f18:	07300713          	li	a4,115
    80002f1c:	1ce78a63          	beq	a5,a4,800030f0 <__printf+0x4b8>
    80002f20:	07800713          	li	a4,120
    80002f24:	1ee79e63          	bne	a5,a4,80003120 <__printf+0x4e8>
    80002f28:	f7843783          	ld	a5,-136(s0)
    80002f2c:	0007a703          	lw	a4,0(a5)
    80002f30:	00878793          	addi	a5,a5,8
    80002f34:	f6f43c23          	sd	a5,-136(s0)
    80002f38:	28074263          	bltz	a4,800031bc <__printf+0x584>
    80002f3c:	00002d97          	auipc	s11,0x2
    80002f40:	294d8d93          	addi	s11,s11,660 # 800051d0 <digits>
    80002f44:	00f77793          	andi	a5,a4,15
    80002f48:	00fd87b3          	add	a5,s11,a5
    80002f4c:	0007c683          	lbu	a3,0(a5)
    80002f50:	00f00613          	li	a2,15
    80002f54:	0007079b          	sext.w	a5,a4
    80002f58:	f8d40023          	sb	a3,-128(s0)
    80002f5c:	0047559b          	srliw	a1,a4,0x4
    80002f60:	0047569b          	srliw	a3,a4,0x4
    80002f64:	00000c93          	li	s9,0
    80002f68:	0ee65063          	bge	a2,a4,80003048 <__printf+0x410>
    80002f6c:	00f6f693          	andi	a3,a3,15
    80002f70:	00dd86b3          	add	a3,s11,a3
    80002f74:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80002f78:	0087d79b          	srliw	a5,a5,0x8
    80002f7c:	00100c93          	li	s9,1
    80002f80:	f8d400a3          	sb	a3,-127(s0)
    80002f84:	0cb67263          	bgeu	a2,a1,80003048 <__printf+0x410>
    80002f88:	00f7f693          	andi	a3,a5,15
    80002f8c:	00dd86b3          	add	a3,s11,a3
    80002f90:	0006c583          	lbu	a1,0(a3)
    80002f94:	00f00613          	li	a2,15
    80002f98:	0047d69b          	srliw	a3,a5,0x4
    80002f9c:	f8b40123          	sb	a1,-126(s0)
    80002fa0:	0047d593          	srli	a1,a5,0x4
    80002fa4:	28f67e63          	bgeu	a2,a5,80003240 <__printf+0x608>
    80002fa8:	00f6f693          	andi	a3,a3,15
    80002fac:	00dd86b3          	add	a3,s11,a3
    80002fb0:	0006c503          	lbu	a0,0(a3)
    80002fb4:	0087d813          	srli	a6,a5,0x8
    80002fb8:	0087d69b          	srliw	a3,a5,0x8
    80002fbc:	f8a401a3          	sb	a0,-125(s0)
    80002fc0:	28b67663          	bgeu	a2,a1,8000324c <__printf+0x614>
    80002fc4:	00f6f693          	andi	a3,a3,15
    80002fc8:	00dd86b3          	add	a3,s11,a3
    80002fcc:	0006c583          	lbu	a1,0(a3)
    80002fd0:	00c7d513          	srli	a0,a5,0xc
    80002fd4:	00c7d69b          	srliw	a3,a5,0xc
    80002fd8:	f8b40223          	sb	a1,-124(s0)
    80002fdc:	29067a63          	bgeu	a2,a6,80003270 <__printf+0x638>
    80002fe0:	00f6f693          	andi	a3,a3,15
    80002fe4:	00dd86b3          	add	a3,s11,a3
    80002fe8:	0006c583          	lbu	a1,0(a3)
    80002fec:	0107d813          	srli	a6,a5,0x10
    80002ff0:	0107d69b          	srliw	a3,a5,0x10
    80002ff4:	f8b402a3          	sb	a1,-123(s0)
    80002ff8:	28a67263          	bgeu	a2,a0,8000327c <__printf+0x644>
    80002ffc:	00f6f693          	andi	a3,a3,15
    80003000:	00dd86b3          	add	a3,s11,a3
    80003004:	0006c683          	lbu	a3,0(a3)
    80003008:	0147d79b          	srliw	a5,a5,0x14
    8000300c:	f8d40323          	sb	a3,-122(s0)
    80003010:	21067663          	bgeu	a2,a6,8000321c <__printf+0x5e4>
    80003014:	02079793          	slli	a5,a5,0x20
    80003018:	0207d793          	srli	a5,a5,0x20
    8000301c:	00fd8db3          	add	s11,s11,a5
    80003020:	000dc683          	lbu	a3,0(s11)
    80003024:	00800793          	li	a5,8
    80003028:	00700c93          	li	s9,7
    8000302c:	f8d403a3          	sb	a3,-121(s0)
    80003030:	00075c63          	bgez	a4,80003048 <__printf+0x410>
    80003034:	f9040713          	addi	a4,s0,-112
    80003038:	00f70733          	add	a4,a4,a5
    8000303c:	02d00693          	li	a3,45
    80003040:	fed70823          	sb	a3,-16(a4)
    80003044:	00078c93          	mv	s9,a5
    80003048:	f8040793          	addi	a5,s0,-128
    8000304c:	01978cb3          	add	s9,a5,s9
    80003050:	f7f40d13          	addi	s10,s0,-129
    80003054:	000cc503          	lbu	a0,0(s9)
    80003058:	fffc8c93          	addi	s9,s9,-1
    8000305c:	00000097          	auipc	ra,0x0
    80003060:	9f8080e7          	jalr	-1544(ra) # 80002a54 <consputc>
    80003064:	ff9d18e3          	bne	s10,s9,80003054 <__printf+0x41c>
    80003068:	0100006f          	j	80003078 <__printf+0x440>
    8000306c:	00000097          	auipc	ra,0x0
    80003070:	9e8080e7          	jalr	-1560(ra) # 80002a54 <consputc>
    80003074:	000c8493          	mv	s1,s9
    80003078:	00094503          	lbu	a0,0(s2)
    8000307c:	c60510e3          	bnez	a0,80002cdc <__printf+0xa4>
    80003080:	e40c0ee3          	beqz	s8,80002edc <__printf+0x2a4>
    80003084:	00004517          	auipc	a0,0x4
    80003088:	afc50513          	addi	a0,a0,-1284 # 80006b80 <pr>
    8000308c:	00001097          	auipc	ra,0x1
    80003090:	94c080e7          	jalr	-1716(ra) # 800039d8 <release>
    80003094:	e49ff06f          	j	80002edc <__printf+0x2a4>
    80003098:	f7843783          	ld	a5,-136(s0)
    8000309c:	03000513          	li	a0,48
    800030a0:	01000d13          	li	s10,16
    800030a4:	00878713          	addi	a4,a5,8
    800030a8:	0007bc83          	ld	s9,0(a5)
    800030ac:	f6e43c23          	sd	a4,-136(s0)
    800030b0:	00000097          	auipc	ra,0x0
    800030b4:	9a4080e7          	jalr	-1628(ra) # 80002a54 <consputc>
    800030b8:	07800513          	li	a0,120
    800030bc:	00000097          	auipc	ra,0x0
    800030c0:	998080e7          	jalr	-1640(ra) # 80002a54 <consputc>
    800030c4:	00002d97          	auipc	s11,0x2
    800030c8:	10cd8d93          	addi	s11,s11,268 # 800051d0 <digits>
    800030cc:	03ccd793          	srli	a5,s9,0x3c
    800030d0:	00fd87b3          	add	a5,s11,a5
    800030d4:	0007c503          	lbu	a0,0(a5)
    800030d8:	fffd0d1b          	addiw	s10,s10,-1
    800030dc:	004c9c93          	slli	s9,s9,0x4
    800030e0:	00000097          	auipc	ra,0x0
    800030e4:	974080e7          	jalr	-1676(ra) # 80002a54 <consputc>
    800030e8:	fe0d12e3          	bnez	s10,800030cc <__printf+0x494>
    800030ec:	f8dff06f          	j	80003078 <__printf+0x440>
    800030f0:	f7843783          	ld	a5,-136(s0)
    800030f4:	0007bc83          	ld	s9,0(a5)
    800030f8:	00878793          	addi	a5,a5,8
    800030fc:	f6f43c23          	sd	a5,-136(s0)
    80003100:	000c9a63          	bnez	s9,80003114 <__printf+0x4dc>
    80003104:	1080006f          	j	8000320c <__printf+0x5d4>
    80003108:	001c8c93          	addi	s9,s9,1
    8000310c:	00000097          	auipc	ra,0x0
    80003110:	948080e7          	jalr	-1720(ra) # 80002a54 <consputc>
    80003114:	000cc503          	lbu	a0,0(s9)
    80003118:	fe0518e3          	bnez	a0,80003108 <__printf+0x4d0>
    8000311c:	f5dff06f          	j	80003078 <__printf+0x440>
    80003120:	02500513          	li	a0,37
    80003124:	00000097          	auipc	ra,0x0
    80003128:	930080e7          	jalr	-1744(ra) # 80002a54 <consputc>
    8000312c:	000c8513          	mv	a0,s9
    80003130:	00000097          	auipc	ra,0x0
    80003134:	924080e7          	jalr	-1756(ra) # 80002a54 <consputc>
    80003138:	f41ff06f          	j	80003078 <__printf+0x440>
    8000313c:	02500513          	li	a0,37
    80003140:	00000097          	auipc	ra,0x0
    80003144:	914080e7          	jalr	-1772(ra) # 80002a54 <consputc>
    80003148:	f31ff06f          	j	80003078 <__printf+0x440>
    8000314c:	00030513          	mv	a0,t1
    80003150:	00000097          	auipc	ra,0x0
    80003154:	7bc080e7          	jalr	1980(ra) # 8000390c <acquire>
    80003158:	b4dff06f          	j	80002ca4 <__printf+0x6c>
    8000315c:	40c0053b          	negw	a0,a2
    80003160:	00a00713          	li	a4,10
    80003164:	02e576bb          	remuw	a3,a0,a4
    80003168:	00002d97          	auipc	s11,0x2
    8000316c:	068d8d93          	addi	s11,s11,104 # 800051d0 <digits>
    80003170:	ff700593          	li	a1,-9
    80003174:	02069693          	slli	a3,a3,0x20
    80003178:	0206d693          	srli	a3,a3,0x20
    8000317c:	00dd86b3          	add	a3,s11,a3
    80003180:	0006c683          	lbu	a3,0(a3)
    80003184:	02e557bb          	divuw	a5,a0,a4
    80003188:	f8d40023          	sb	a3,-128(s0)
    8000318c:	10b65e63          	bge	a2,a1,800032a8 <__printf+0x670>
    80003190:	06300593          	li	a1,99
    80003194:	02e7f6bb          	remuw	a3,a5,a4
    80003198:	02069693          	slli	a3,a3,0x20
    8000319c:	0206d693          	srli	a3,a3,0x20
    800031a0:	00dd86b3          	add	a3,s11,a3
    800031a4:	0006c683          	lbu	a3,0(a3)
    800031a8:	02e7d73b          	divuw	a4,a5,a4
    800031ac:	00200793          	li	a5,2
    800031b0:	f8d400a3          	sb	a3,-127(s0)
    800031b4:	bca5ece3          	bltu	a1,a0,80002d8c <__printf+0x154>
    800031b8:	ce5ff06f          	j	80002e9c <__printf+0x264>
    800031bc:	40e007bb          	negw	a5,a4
    800031c0:	00002d97          	auipc	s11,0x2
    800031c4:	010d8d93          	addi	s11,s11,16 # 800051d0 <digits>
    800031c8:	00f7f693          	andi	a3,a5,15
    800031cc:	00dd86b3          	add	a3,s11,a3
    800031d0:	0006c583          	lbu	a1,0(a3)
    800031d4:	ff100613          	li	a2,-15
    800031d8:	0047d69b          	srliw	a3,a5,0x4
    800031dc:	f8b40023          	sb	a1,-128(s0)
    800031e0:	0047d59b          	srliw	a1,a5,0x4
    800031e4:	0ac75e63          	bge	a4,a2,800032a0 <__printf+0x668>
    800031e8:	00f6f693          	andi	a3,a3,15
    800031ec:	00dd86b3          	add	a3,s11,a3
    800031f0:	0006c603          	lbu	a2,0(a3)
    800031f4:	00f00693          	li	a3,15
    800031f8:	0087d79b          	srliw	a5,a5,0x8
    800031fc:	f8c400a3          	sb	a2,-127(s0)
    80003200:	d8b6e4e3          	bltu	a3,a1,80002f88 <__printf+0x350>
    80003204:	00200793          	li	a5,2
    80003208:	e2dff06f          	j	80003034 <__printf+0x3fc>
    8000320c:	00002c97          	auipc	s9,0x2
    80003210:	fa4c8c93          	addi	s9,s9,-92 # 800051b0 <CONSOLE_STATUS+0x1a0>
    80003214:	02800513          	li	a0,40
    80003218:	ef1ff06f          	j	80003108 <__printf+0x4d0>
    8000321c:	00700793          	li	a5,7
    80003220:	00600c93          	li	s9,6
    80003224:	e0dff06f          	j	80003030 <__printf+0x3f8>
    80003228:	00700793          	li	a5,7
    8000322c:	00600c93          	li	s9,6
    80003230:	c69ff06f          	j	80002e98 <__printf+0x260>
    80003234:	00300793          	li	a5,3
    80003238:	00200c93          	li	s9,2
    8000323c:	c5dff06f          	j	80002e98 <__printf+0x260>
    80003240:	00300793          	li	a5,3
    80003244:	00200c93          	li	s9,2
    80003248:	de9ff06f          	j	80003030 <__printf+0x3f8>
    8000324c:	00400793          	li	a5,4
    80003250:	00300c93          	li	s9,3
    80003254:	dddff06f          	j	80003030 <__printf+0x3f8>
    80003258:	00400793          	li	a5,4
    8000325c:	00300c93          	li	s9,3
    80003260:	c39ff06f          	j	80002e98 <__printf+0x260>
    80003264:	00500793          	li	a5,5
    80003268:	00400c93          	li	s9,4
    8000326c:	c2dff06f          	j	80002e98 <__printf+0x260>
    80003270:	00500793          	li	a5,5
    80003274:	00400c93          	li	s9,4
    80003278:	db9ff06f          	j	80003030 <__printf+0x3f8>
    8000327c:	00600793          	li	a5,6
    80003280:	00500c93          	li	s9,5
    80003284:	dadff06f          	j	80003030 <__printf+0x3f8>
    80003288:	00600793          	li	a5,6
    8000328c:	00500c93          	li	s9,5
    80003290:	c09ff06f          	j	80002e98 <__printf+0x260>
    80003294:	00800793          	li	a5,8
    80003298:	00700c93          	li	s9,7
    8000329c:	bfdff06f          	j	80002e98 <__printf+0x260>
    800032a0:	00100793          	li	a5,1
    800032a4:	d91ff06f          	j	80003034 <__printf+0x3fc>
    800032a8:	00100793          	li	a5,1
    800032ac:	bf1ff06f          	j	80002e9c <__printf+0x264>
    800032b0:	00900793          	li	a5,9
    800032b4:	00800c93          	li	s9,8
    800032b8:	be1ff06f          	j	80002e98 <__printf+0x260>
    800032bc:	00002517          	auipc	a0,0x2
    800032c0:	efc50513          	addi	a0,a0,-260 # 800051b8 <CONSOLE_STATUS+0x1a8>
    800032c4:	00000097          	auipc	ra,0x0
    800032c8:	918080e7          	jalr	-1768(ra) # 80002bdc <panic>

00000000800032cc <printfinit>:
    800032cc:	fe010113          	addi	sp,sp,-32
    800032d0:	00813823          	sd	s0,16(sp)
    800032d4:	00913423          	sd	s1,8(sp)
    800032d8:	00113c23          	sd	ra,24(sp)
    800032dc:	02010413          	addi	s0,sp,32
    800032e0:	00004497          	auipc	s1,0x4
    800032e4:	8a048493          	addi	s1,s1,-1888 # 80006b80 <pr>
    800032e8:	00048513          	mv	a0,s1
    800032ec:	00002597          	auipc	a1,0x2
    800032f0:	edc58593          	addi	a1,a1,-292 # 800051c8 <CONSOLE_STATUS+0x1b8>
    800032f4:	00000097          	auipc	ra,0x0
    800032f8:	5f4080e7          	jalr	1524(ra) # 800038e8 <initlock>
    800032fc:	01813083          	ld	ra,24(sp)
    80003300:	01013403          	ld	s0,16(sp)
    80003304:	0004ac23          	sw	zero,24(s1)
    80003308:	00813483          	ld	s1,8(sp)
    8000330c:	02010113          	addi	sp,sp,32
    80003310:	00008067          	ret

0000000080003314 <uartinit>:
    80003314:	ff010113          	addi	sp,sp,-16
    80003318:	00813423          	sd	s0,8(sp)
    8000331c:	01010413          	addi	s0,sp,16
    80003320:	100007b7          	lui	a5,0x10000
    80003324:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003328:	f8000713          	li	a4,-128
    8000332c:	00e781a3          	sb	a4,3(a5)
    80003330:	00300713          	li	a4,3
    80003334:	00e78023          	sb	a4,0(a5)
    80003338:	000780a3          	sb	zero,1(a5)
    8000333c:	00e781a3          	sb	a4,3(a5)
    80003340:	00700693          	li	a3,7
    80003344:	00d78123          	sb	a3,2(a5)
    80003348:	00e780a3          	sb	a4,1(a5)
    8000334c:	00813403          	ld	s0,8(sp)
    80003350:	01010113          	addi	sp,sp,16
    80003354:	00008067          	ret

0000000080003358 <uartputc>:
    80003358:	00002797          	auipc	a5,0x2
    8000335c:	5b07a783          	lw	a5,1456(a5) # 80005908 <panicked>
    80003360:	00078463          	beqz	a5,80003368 <uartputc+0x10>
    80003364:	0000006f          	j	80003364 <uartputc+0xc>
    80003368:	fd010113          	addi	sp,sp,-48
    8000336c:	02813023          	sd	s0,32(sp)
    80003370:	00913c23          	sd	s1,24(sp)
    80003374:	01213823          	sd	s2,16(sp)
    80003378:	01313423          	sd	s3,8(sp)
    8000337c:	02113423          	sd	ra,40(sp)
    80003380:	03010413          	addi	s0,sp,48
    80003384:	00002917          	auipc	s2,0x2
    80003388:	58c90913          	addi	s2,s2,1420 # 80005910 <uart_tx_r>
    8000338c:	00093783          	ld	a5,0(s2)
    80003390:	00002497          	auipc	s1,0x2
    80003394:	58848493          	addi	s1,s1,1416 # 80005918 <uart_tx_w>
    80003398:	0004b703          	ld	a4,0(s1)
    8000339c:	02078693          	addi	a3,a5,32
    800033a0:	00050993          	mv	s3,a0
    800033a4:	02e69c63          	bne	a3,a4,800033dc <uartputc+0x84>
    800033a8:	00001097          	auipc	ra,0x1
    800033ac:	834080e7          	jalr	-1996(ra) # 80003bdc <push_on>
    800033b0:	00093783          	ld	a5,0(s2)
    800033b4:	0004b703          	ld	a4,0(s1)
    800033b8:	02078793          	addi	a5,a5,32
    800033bc:	00e79463          	bne	a5,a4,800033c4 <uartputc+0x6c>
    800033c0:	0000006f          	j	800033c0 <uartputc+0x68>
    800033c4:	00001097          	auipc	ra,0x1
    800033c8:	88c080e7          	jalr	-1908(ra) # 80003c50 <pop_on>
    800033cc:	00093783          	ld	a5,0(s2)
    800033d0:	0004b703          	ld	a4,0(s1)
    800033d4:	02078693          	addi	a3,a5,32
    800033d8:	fce688e3          	beq	a3,a4,800033a8 <uartputc+0x50>
    800033dc:	01f77693          	andi	a3,a4,31
    800033e0:	00003597          	auipc	a1,0x3
    800033e4:	7c058593          	addi	a1,a1,1984 # 80006ba0 <uart_tx_buf>
    800033e8:	00d586b3          	add	a3,a1,a3
    800033ec:	00170713          	addi	a4,a4,1
    800033f0:	01368023          	sb	s3,0(a3)
    800033f4:	00e4b023          	sd	a4,0(s1)
    800033f8:	10000637          	lui	a2,0x10000
    800033fc:	02f71063          	bne	a4,a5,8000341c <uartputc+0xc4>
    80003400:	0340006f          	j	80003434 <uartputc+0xdc>
    80003404:	00074703          	lbu	a4,0(a4)
    80003408:	00f93023          	sd	a5,0(s2)
    8000340c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003410:	00093783          	ld	a5,0(s2)
    80003414:	0004b703          	ld	a4,0(s1)
    80003418:	00f70e63          	beq	a4,a5,80003434 <uartputc+0xdc>
    8000341c:	00564683          	lbu	a3,5(a2)
    80003420:	01f7f713          	andi	a4,a5,31
    80003424:	00e58733          	add	a4,a1,a4
    80003428:	0206f693          	andi	a3,a3,32
    8000342c:	00178793          	addi	a5,a5,1
    80003430:	fc069ae3          	bnez	a3,80003404 <uartputc+0xac>
    80003434:	02813083          	ld	ra,40(sp)
    80003438:	02013403          	ld	s0,32(sp)
    8000343c:	01813483          	ld	s1,24(sp)
    80003440:	01013903          	ld	s2,16(sp)
    80003444:	00813983          	ld	s3,8(sp)
    80003448:	03010113          	addi	sp,sp,48
    8000344c:	00008067          	ret

0000000080003450 <uartputc_sync>:
    80003450:	ff010113          	addi	sp,sp,-16
    80003454:	00813423          	sd	s0,8(sp)
    80003458:	01010413          	addi	s0,sp,16
    8000345c:	00002717          	auipc	a4,0x2
    80003460:	4ac72703          	lw	a4,1196(a4) # 80005908 <panicked>
    80003464:	02071663          	bnez	a4,80003490 <uartputc_sync+0x40>
    80003468:	00050793          	mv	a5,a0
    8000346c:	100006b7          	lui	a3,0x10000
    80003470:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003474:	02077713          	andi	a4,a4,32
    80003478:	fe070ce3          	beqz	a4,80003470 <uartputc_sync+0x20>
    8000347c:	0ff7f793          	andi	a5,a5,255
    80003480:	00f68023          	sb	a5,0(a3)
    80003484:	00813403          	ld	s0,8(sp)
    80003488:	01010113          	addi	sp,sp,16
    8000348c:	00008067          	ret
    80003490:	0000006f          	j	80003490 <uartputc_sync+0x40>

0000000080003494 <uartstart>:
    80003494:	ff010113          	addi	sp,sp,-16
    80003498:	00813423          	sd	s0,8(sp)
    8000349c:	01010413          	addi	s0,sp,16
    800034a0:	00002617          	auipc	a2,0x2
    800034a4:	47060613          	addi	a2,a2,1136 # 80005910 <uart_tx_r>
    800034a8:	00002517          	auipc	a0,0x2
    800034ac:	47050513          	addi	a0,a0,1136 # 80005918 <uart_tx_w>
    800034b0:	00063783          	ld	a5,0(a2)
    800034b4:	00053703          	ld	a4,0(a0)
    800034b8:	04f70263          	beq	a4,a5,800034fc <uartstart+0x68>
    800034bc:	100005b7          	lui	a1,0x10000
    800034c0:	00003817          	auipc	a6,0x3
    800034c4:	6e080813          	addi	a6,a6,1760 # 80006ba0 <uart_tx_buf>
    800034c8:	01c0006f          	j	800034e4 <uartstart+0x50>
    800034cc:	0006c703          	lbu	a4,0(a3)
    800034d0:	00f63023          	sd	a5,0(a2)
    800034d4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800034d8:	00063783          	ld	a5,0(a2)
    800034dc:	00053703          	ld	a4,0(a0)
    800034e0:	00f70e63          	beq	a4,a5,800034fc <uartstart+0x68>
    800034e4:	01f7f713          	andi	a4,a5,31
    800034e8:	00e806b3          	add	a3,a6,a4
    800034ec:	0055c703          	lbu	a4,5(a1)
    800034f0:	00178793          	addi	a5,a5,1
    800034f4:	02077713          	andi	a4,a4,32
    800034f8:	fc071ae3          	bnez	a4,800034cc <uartstart+0x38>
    800034fc:	00813403          	ld	s0,8(sp)
    80003500:	01010113          	addi	sp,sp,16
    80003504:	00008067          	ret

0000000080003508 <uartgetc>:
    80003508:	ff010113          	addi	sp,sp,-16
    8000350c:	00813423          	sd	s0,8(sp)
    80003510:	01010413          	addi	s0,sp,16
    80003514:	10000737          	lui	a4,0x10000
    80003518:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000351c:	0017f793          	andi	a5,a5,1
    80003520:	00078c63          	beqz	a5,80003538 <uartgetc+0x30>
    80003524:	00074503          	lbu	a0,0(a4)
    80003528:	0ff57513          	andi	a0,a0,255
    8000352c:	00813403          	ld	s0,8(sp)
    80003530:	01010113          	addi	sp,sp,16
    80003534:	00008067          	ret
    80003538:	fff00513          	li	a0,-1
    8000353c:	ff1ff06f          	j	8000352c <uartgetc+0x24>

0000000080003540 <uartintr>:
    80003540:	100007b7          	lui	a5,0x10000
    80003544:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003548:	0017f793          	andi	a5,a5,1
    8000354c:	0a078463          	beqz	a5,800035f4 <uartintr+0xb4>
    80003550:	fe010113          	addi	sp,sp,-32
    80003554:	00813823          	sd	s0,16(sp)
    80003558:	00913423          	sd	s1,8(sp)
    8000355c:	00113c23          	sd	ra,24(sp)
    80003560:	02010413          	addi	s0,sp,32
    80003564:	100004b7          	lui	s1,0x10000
    80003568:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000356c:	0ff57513          	andi	a0,a0,255
    80003570:	fffff097          	auipc	ra,0xfffff
    80003574:	534080e7          	jalr	1332(ra) # 80002aa4 <consoleintr>
    80003578:	0054c783          	lbu	a5,5(s1)
    8000357c:	0017f793          	andi	a5,a5,1
    80003580:	fe0794e3          	bnez	a5,80003568 <uartintr+0x28>
    80003584:	00002617          	auipc	a2,0x2
    80003588:	38c60613          	addi	a2,a2,908 # 80005910 <uart_tx_r>
    8000358c:	00002517          	auipc	a0,0x2
    80003590:	38c50513          	addi	a0,a0,908 # 80005918 <uart_tx_w>
    80003594:	00063783          	ld	a5,0(a2)
    80003598:	00053703          	ld	a4,0(a0)
    8000359c:	04f70263          	beq	a4,a5,800035e0 <uartintr+0xa0>
    800035a0:	100005b7          	lui	a1,0x10000
    800035a4:	00003817          	auipc	a6,0x3
    800035a8:	5fc80813          	addi	a6,a6,1532 # 80006ba0 <uart_tx_buf>
    800035ac:	01c0006f          	j	800035c8 <uartintr+0x88>
    800035b0:	0006c703          	lbu	a4,0(a3)
    800035b4:	00f63023          	sd	a5,0(a2)
    800035b8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800035bc:	00063783          	ld	a5,0(a2)
    800035c0:	00053703          	ld	a4,0(a0)
    800035c4:	00f70e63          	beq	a4,a5,800035e0 <uartintr+0xa0>
    800035c8:	01f7f713          	andi	a4,a5,31
    800035cc:	00e806b3          	add	a3,a6,a4
    800035d0:	0055c703          	lbu	a4,5(a1)
    800035d4:	00178793          	addi	a5,a5,1
    800035d8:	02077713          	andi	a4,a4,32
    800035dc:	fc071ae3          	bnez	a4,800035b0 <uartintr+0x70>
    800035e0:	01813083          	ld	ra,24(sp)
    800035e4:	01013403          	ld	s0,16(sp)
    800035e8:	00813483          	ld	s1,8(sp)
    800035ec:	02010113          	addi	sp,sp,32
    800035f0:	00008067          	ret
    800035f4:	00002617          	auipc	a2,0x2
    800035f8:	31c60613          	addi	a2,a2,796 # 80005910 <uart_tx_r>
    800035fc:	00002517          	auipc	a0,0x2
    80003600:	31c50513          	addi	a0,a0,796 # 80005918 <uart_tx_w>
    80003604:	00063783          	ld	a5,0(a2)
    80003608:	00053703          	ld	a4,0(a0)
    8000360c:	04f70263          	beq	a4,a5,80003650 <uartintr+0x110>
    80003610:	100005b7          	lui	a1,0x10000
    80003614:	00003817          	auipc	a6,0x3
    80003618:	58c80813          	addi	a6,a6,1420 # 80006ba0 <uart_tx_buf>
    8000361c:	01c0006f          	j	80003638 <uartintr+0xf8>
    80003620:	0006c703          	lbu	a4,0(a3)
    80003624:	00f63023          	sd	a5,0(a2)
    80003628:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000362c:	00063783          	ld	a5,0(a2)
    80003630:	00053703          	ld	a4,0(a0)
    80003634:	02f70063          	beq	a4,a5,80003654 <uartintr+0x114>
    80003638:	01f7f713          	andi	a4,a5,31
    8000363c:	00e806b3          	add	a3,a6,a4
    80003640:	0055c703          	lbu	a4,5(a1)
    80003644:	00178793          	addi	a5,a5,1
    80003648:	02077713          	andi	a4,a4,32
    8000364c:	fc071ae3          	bnez	a4,80003620 <uartintr+0xe0>
    80003650:	00008067          	ret
    80003654:	00008067          	ret

0000000080003658 <kinit>:
    80003658:	fc010113          	addi	sp,sp,-64
    8000365c:	02913423          	sd	s1,40(sp)
    80003660:	fffff7b7          	lui	a5,0xfffff
    80003664:	00004497          	auipc	s1,0x4
    80003668:	55b48493          	addi	s1,s1,1371 # 80007bbf <end+0xfff>
    8000366c:	02813823          	sd	s0,48(sp)
    80003670:	01313c23          	sd	s3,24(sp)
    80003674:	00f4f4b3          	and	s1,s1,a5
    80003678:	02113c23          	sd	ra,56(sp)
    8000367c:	03213023          	sd	s2,32(sp)
    80003680:	01413823          	sd	s4,16(sp)
    80003684:	01513423          	sd	s5,8(sp)
    80003688:	04010413          	addi	s0,sp,64
    8000368c:	000017b7          	lui	a5,0x1
    80003690:	01100993          	li	s3,17
    80003694:	00f487b3          	add	a5,s1,a5
    80003698:	01b99993          	slli	s3,s3,0x1b
    8000369c:	06f9e063          	bltu	s3,a5,800036fc <kinit+0xa4>
    800036a0:	00003a97          	auipc	s5,0x3
    800036a4:	520a8a93          	addi	s5,s5,1312 # 80006bc0 <end>
    800036a8:	0754ec63          	bltu	s1,s5,80003720 <kinit+0xc8>
    800036ac:	0734fa63          	bgeu	s1,s3,80003720 <kinit+0xc8>
    800036b0:	00088a37          	lui	s4,0x88
    800036b4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    800036b8:	00002917          	auipc	s2,0x2
    800036bc:	26890913          	addi	s2,s2,616 # 80005920 <kmem>
    800036c0:	00ca1a13          	slli	s4,s4,0xc
    800036c4:	0140006f          	j	800036d8 <kinit+0x80>
    800036c8:	000017b7          	lui	a5,0x1
    800036cc:	00f484b3          	add	s1,s1,a5
    800036d0:	0554e863          	bltu	s1,s5,80003720 <kinit+0xc8>
    800036d4:	0534f663          	bgeu	s1,s3,80003720 <kinit+0xc8>
    800036d8:	00001637          	lui	a2,0x1
    800036dc:	00100593          	li	a1,1
    800036e0:	00048513          	mv	a0,s1
    800036e4:	00000097          	auipc	ra,0x0
    800036e8:	5e4080e7          	jalr	1508(ra) # 80003cc8 <__memset>
    800036ec:	00093783          	ld	a5,0(s2)
    800036f0:	00f4b023          	sd	a5,0(s1)
    800036f4:	00993023          	sd	s1,0(s2)
    800036f8:	fd4498e3          	bne	s1,s4,800036c8 <kinit+0x70>
    800036fc:	03813083          	ld	ra,56(sp)
    80003700:	03013403          	ld	s0,48(sp)
    80003704:	02813483          	ld	s1,40(sp)
    80003708:	02013903          	ld	s2,32(sp)
    8000370c:	01813983          	ld	s3,24(sp)
    80003710:	01013a03          	ld	s4,16(sp)
    80003714:	00813a83          	ld	s5,8(sp)
    80003718:	04010113          	addi	sp,sp,64
    8000371c:	00008067          	ret
    80003720:	00002517          	auipc	a0,0x2
    80003724:	ac850513          	addi	a0,a0,-1336 # 800051e8 <digits+0x18>
    80003728:	fffff097          	auipc	ra,0xfffff
    8000372c:	4b4080e7          	jalr	1204(ra) # 80002bdc <panic>

0000000080003730 <freerange>:
    80003730:	fc010113          	addi	sp,sp,-64
    80003734:	000017b7          	lui	a5,0x1
    80003738:	02913423          	sd	s1,40(sp)
    8000373c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003740:	009504b3          	add	s1,a0,s1
    80003744:	fffff537          	lui	a0,0xfffff
    80003748:	02813823          	sd	s0,48(sp)
    8000374c:	02113c23          	sd	ra,56(sp)
    80003750:	03213023          	sd	s2,32(sp)
    80003754:	01313c23          	sd	s3,24(sp)
    80003758:	01413823          	sd	s4,16(sp)
    8000375c:	01513423          	sd	s5,8(sp)
    80003760:	01613023          	sd	s6,0(sp)
    80003764:	04010413          	addi	s0,sp,64
    80003768:	00a4f4b3          	and	s1,s1,a0
    8000376c:	00f487b3          	add	a5,s1,a5
    80003770:	06f5e463          	bltu	a1,a5,800037d8 <freerange+0xa8>
    80003774:	00003a97          	auipc	s5,0x3
    80003778:	44ca8a93          	addi	s5,s5,1100 # 80006bc0 <end>
    8000377c:	0954e263          	bltu	s1,s5,80003800 <freerange+0xd0>
    80003780:	01100993          	li	s3,17
    80003784:	01b99993          	slli	s3,s3,0x1b
    80003788:	0734fc63          	bgeu	s1,s3,80003800 <freerange+0xd0>
    8000378c:	00058a13          	mv	s4,a1
    80003790:	00002917          	auipc	s2,0x2
    80003794:	19090913          	addi	s2,s2,400 # 80005920 <kmem>
    80003798:	00002b37          	lui	s6,0x2
    8000379c:	0140006f          	j	800037b0 <freerange+0x80>
    800037a0:	000017b7          	lui	a5,0x1
    800037a4:	00f484b3          	add	s1,s1,a5
    800037a8:	0554ec63          	bltu	s1,s5,80003800 <freerange+0xd0>
    800037ac:	0534fa63          	bgeu	s1,s3,80003800 <freerange+0xd0>
    800037b0:	00001637          	lui	a2,0x1
    800037b4:	00100593          	li	a1,1
    800037b8:	00048513          	mv	a0,s1
    800037bc:	00000097          	auipc	ra,0x0
    800037c0:	50c080e7          	jalr	1292(ra) # 80003cc8 <__memset>
    800037c4:	00093703          	ld	a4,0(s2)
    800037c8:	016487b3          	add	a5,s1,s6
    800037cc:	00e4b023          	sd	a4,0(s1)
    800037d0:	00993023          	sd	s1,0(s2)
    800037d4:	fcfa76e3          	bgeu	s4,a5,800037a0 <freerange+0x70>
    800037d8:	03813083          	ld	ra,56(sp)
    800037dc:	03013403          	ld	s0,48(sp)
    800037e0:	02813483          	ld	s1,40(sp)
    800037e4:	02013903          	ld	s2,32(sp)
    800037e8:	01813983          	ld	s3,24(sp)
    800037ec:	01013a03          	ld	s4,16(sp)
    800037f0:	00813a83          	ld	s5,8(sp)
    800037f4:	00013b03          	ld	s6,0(sp)
    800037f8:	04010113          	addi	sp,sp,64
    800037fc:	00008067          	ret
    80003800:	00002517          	auipc	a0,0x2
    80003804:	9e850513          	addi	a0,a0,-1560 # 800051e8 <digits+0x18>
    80003808:	fffff097          	auipc	ra,0xfffff
    8000380c:	3d4080e7          	jalr	980(ra) # 80002bdc <panic>

0000000080003810 <kfree>:
    80003810:	fe010113          	addi	sp,sp,-32
    80003814:	00813823          	sd	s0,16(sp)
    80003818:	00113c23          	sd	ra,24(sp)
    8000381c:	00913423          	sd	s1,8(sp)
    80003820:	02010413          	addi	s0,sp,32
    80003824:	03451793          	slli	a5,a0,0x34
    80003828:	04079c63          	bnez	a5,80003880 <kfree+0x70>
    8000382c:	00003797          	auipc	a5,0x3
    80003830:	39478793          	addi	a5,a5,916 # 80006bc0 <end>
    80003834:	00050493          	mv	s1,a0
    80003838:	04f56463          	bltu	a0,a5,80003880 <kfree+0x70>
    8000383c:	01100793          	li	a5,17
    80003840:	01b79793          	slli	a5,a5,0x1b
    80003844:	02f57e63          	bgeu	a0,a5,80003880 <kfree+0x70>
    80003848:	00001637          	lui	a2,0x1
    8000384c:	00100593          	li	a1,1
    80003850:	00000097          	auipc	ra,0x0
    80003854:	478080e7          	jalr	1144(ra) # 80003cc8 <__memset>
    80003858:	00002797          	auipc	a5,0x2
    8000385c:	0c878793          	addi	a5,a5,200 # 80005920 <kmem>
    80003860:	0007b703          	ld	a4,0(a5)
    80003864:	01813083          	ld	ra,24(sp)
    80003868:	01013403          	ld	s0,16(sp)
    8000386c:	00e4b023          	sd	a4,0(s1)
    80003870:	0097b023          	sd	s1,0(a5)
    80003874:	00813483          	ld	s1,8(sp)
    80003878:	02010113          	addi	sp,sp,32
    8000387c:	00008067          	ret
    80003880:	00002517          	auipc	a0,0x2
    80003884:	96850513          	addi	a0,a0,-1688 # 800051e8 <digits+0x18>
    80003888:	fffff097          	auipc	ra,0xfffff
    8000388c:	354080e7          	jalr	852(ra) # 80002bdc <panic>

0000000080003890 <kalloc>:
    80003890:	fe010113          	addi	sp,sp,-32
    80003894:	00813823          	sd	s0,16(sp)
    80003898:	00913423          	sd	s1,8(sp)
    8000389c:	00113c23          	sd	ra,24(sp)
    800038a0:	02010413          	addi	s0,sp,32
    800038a4:	00002797          	auipc	a5,0x2
    800038a8:	07c78793          	addi	a5,a5,124 # 80005920 <kmem>
    800038ac:	0007b483          	ld	s1,0(a5)
    800038b0:	02048063          	beqz	s1,800038d0 <kalloc+0x40>
    800038b4:	0004b703          	ld	a4,0(s1)
    800038b8:	00001637          	lui	a2,0x1
    800038bc:	00500593          	li	a1,5
    800038c0:	00048513          	mv	a0,s1
    800038c4:	00e7b023          	sd	a4,0(a5)
    800038c8:	00000097          	auipc	ra,0x0
    800038cc:	400080e7          	jalr	1024(ra) # 80003cc8 <__memset>
    800038d0:	01813083          	ld	ra,24(sp)
    800038d4:	01013403          	ld	s0,16(sp)
    800038d8:	00048513          	mv	a0,s1
    800038dc:	00813483          	ld	s1,8(sp)
    800038e0:	02010113          	addi	sp,sp,32
    800038e4:	00008067          	ret

00000000800038e8 <initlock>:
    800038e8:	ff010113          	addi	sp,sp,-16
    800038ec:	00813423          	sd	s0,8(sp)
    800038f0:	01010413          	addi	s0,sp,16
    800038f4:	00813403          	ld	s0,8(sp)
    800038f8:	00b53423          	sd	a1,8(a0)
    800038fc:	00052023          	sw	zero,0(a0)
    80003900:	00053823          	sd	zero,16(a0)
    80003904:	01010113          	addi	sp,sp,16
    80003908:	00008067          	ret

000000008000390c <acquire>:
    8000390c:	fe010113          	addi	sp,sp,-32
    80003910:	00813823          	sd	s0,16(sp)
    80003914:	00913423          	sd	s1,8(sp)
    80003918:	00113c23          	sd	ra,24(sp)
    8000391c:	01213023          	sd	s2,0(sp)
    80003920:	02010413          	addi	s0,sp,32
    80003924:	00050493          	mv	s1,a0
    80003928:	10002973          	csrr	s2,sstatus
    8000392c:	100027f3          	csrr	a5,sstatus
    80003930:	ffd7f793          	andi	a5,a5,-3
    80003934:	10079073          	csrw	sstatus,a5
    80003938:	fffff097          	auipc	ra,0xfffff
    8000393c:	8e0080e7          	jalr	-1824(ra) # 80002218 <mycpu>
    80003940:	07852783          	lw	a5,120(a0)
    80003944:	06078e63          	beqz	a5,800039c0 <acquire+0xb4>
    80003948:	fffff097          	auipc	ra,0xfffff
    8000394c:	8d0080e7          	jalr	-1840(ra) # 80002218 <mycpu>
    80003950:	07852783          	lw	a5,120(a0)
    80003954:	0004a703          	lw	a4,0(s1)
    80003958:	0017879b          	addiw	a5,a5,1
    8000395c:	06f52c23          	sw	a5,120(a0)
    80003960:	04071063          	bnez	a4,800039a0 <acquire+0x94>
    80003964:	00100713          	li	a4,1
    80003968:	00070793          	mv	a5,a4
    8000396c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003970:	0007879b          	sext.w	a5,a5
    80003974:	fe079ae3          	bnez	a5,80003968 <acquire+0x5c>
    80003978:	0ff0000f          	fence
    8000397c:	fffff097          	auipc	ra,0xfffff
    80003980:	89c080e7          	jalr	-1892(ra) # 80002218 <mycpu>
    80003984:	01813083          	ld	ra,24(sp)
    80003988:	01013403          	ld	s0,16(sp)
    8000398c:	00a4b823          	sd	a0,16(s1)
    80003990:	00013903          	ld	s2,0(sp)
    80003994:	00813483          	ld	s1,8(sp)
    80003998:	02010113          	addi	sp,sp,32
    8000399c:	00008067          	ret
    800039a0:	0104b903          	ld	s2,16(s1)
    800039a4:	fffff097          	auipc	ra,0xfffff
    800039a8:	874080e7          	jalr	-1932(ra) # 80002218 <mycpu>
    800039ac:	faa91ce3          	bne	s2,a0,80003964 <acquire+0x58>
    800039b0:	00002517          	auipc	a0,0x2
    800039b4:	84050513          	addi	a0,a0,-1984 # 800051f0 <digits+0x20>
    800039b8:	fffff097          	auipc	ra,0xfffff
    800039bc:	224080e7          	jalr	548(ra) # 80002bdc <panic>
    800039c0:	00195913          	srli	s2,s2,0x1
    800039c4:	fffff097          	auipc	ra,0xfffff
    800039c8:	854080e7          	jalr	-1964(ra) # 80002218 <mycpu>
    800039cc:	00197913          	andi	s2,s2,1
    800039d0:	07252e23          	sw	s2,124(a0)
    800039d4:	f75ff06f          	j	80003948 <acquire+0x3c>

00000000800039d8 <release>:
    800039d8:	fe010113          	addi	sp,sp,-32
    800039dc:	00813823          	sd	s0,16(sp)
    800039e0:	00113c23          	sd	ra,24(sp)
    800039e4:	00913423          	sd	s1,8(sp)
    800039e8:	01213023          	sd	s2,0(sp)
    800039ec:	02010413          	addi	s0,sp,32
    800039f0:	00052783          	lw	a5,0(a0)
    800039f4:	00079a63          	bnez	a5,80003a08 <release+0x30>
    800039f8:	00002517          	auipc	a0,0x2
    800039fc:	80050513          	addi	a0,a0,-2048 # 800051f8 <digits+0x28>
    80003a00:	fffff097          	auipc	ra,0xfffff
    80003a04:	1dc080e7          	jalr	476(ra) # 80002bdc <panic>
    80003a08:	01053903          	ld	s2,16(a0)
    80003a0c:	00050493          	mv	s1,a0
    80003a10:	fffff097          	auipc	ra,0xfffff
    80003a14:	808080e7          	jalr	-2040(ra) # 80002218 <mycpu>
    80003a18:	fea910e3          	bne	s2,a0,800039f8 <release+0x20>
    80003a1c:	0004b823          	sd	zero,16(s1)
    80003a20:	0ff0000f          	fence
    80003a24:	0f50000f          	fence	iorw,ow
    80003a28:	0804a02f          	amoswap.w	zero,zero,(s1)
    80003a2c:	ffffe097          	auipc	ra,0xffffe
    80003a30:	7ec080e7          	jalr	2028(ra) # 80002218 <mycpu>
    80003a34:	100027f3          	csrr	a5,sstatus
    80003a38:	0027f793          	andi	a5,a5,2
    80003a3c:	04079a63          	bnez	a5,80003a90 <release+0xb8>
    80003a40:	07852783          	lw	a5,120(a0)
    80003a44:	02f05e63          	blez	a5,80003a80 <release+0xa8>
    80003a48:	fff7871b          	addiw	a4,a5,-1
    80003a4c:	06e52c23          	sw	a4,120(a0)
    80003a50:	00071c63          	bnez	a4,80003a68 <release+0x90>
    80003a54:	07c52783          	lw	a5,124(a0)
    80003a58:	00078863          	beqz	a5,80003a68 <release+0x90>
    80003a5c:	100027f3          	csrr	a5,sstatus
    80003a60:	0027e793          	ori	a5,a5,2
    80003a64:	10079073          	csrw	sstatus,a5
    80003a68:	01813083          	ld	ra,24(sp)
    80003a6c:	01013403          	ld	s0,16(sp)
    80003a70:	00813483          	ld	s1,8(sp)
    80003a74:	00013903          	ld	s2,0(sp)
    80003a78:	02010113          	addi	sp,sp,32
    80003a7c:	00008067          	ret
    80003a80:	00001517          	auipc	a0,0x1
    80003a84:	79850513          	addi	a0,a0,1944 # 80005218 <digits+0x48>
    80003a88:	fffff097          	auipc	ra,0xfffff
    80003a8c:	154080e7          	jalr	340(ra) # 80002bdc <panic>
    80003a90:	00001517          	auipc	a0,0x1
    80003a94:	77050513          	addi	a0,a0,1904 # 80005200 <digits+0x30>
    80003a98:	fffff097          	auipc	ra,0xfffff
    80003a9c:	144080e7          	jalr	324(ra) # 80002bdc <panic>

0000000080003aa0 <holding>:
    80003aa0:	00052783          	lw	a5,0(a0)
    80003aa4:	00079663          	bnez	a5,80003ab0 <holding+0x10>
    80003aa8:	00000513          	li	a0,0
    80003aac:	00008067          	ret
    80003ab0:	fe010113          	addi	sp,sp,-32
    80003ab4:	00813823          	sd	s0,16(sp)
    80003ab8:	00913423          	sd	s1,8(sp)
    80003abc:	00113c23          	sd	ra,24(sp)
    80003ac0:	02010413          	addi	s0,sp,32
    80003ac4:	01053483          	ld	s1,16(a0)
    80003ac8:	ffffe097          	auipc	ra,0xffffe
    80003acc:	750080e7          	jalr	1872(ra) # 80002218 <mycpu>
    80003ad0:	01813083          	ld	ra,24(sp)
    80003ad4:	01013403          	ld	s0,16(sp)
    80003ad8:	40a48533          	sub	a0,s1,a0
    80003adc:	00153513          	seqz	a0,a0
    80003ae0:	00813483          	ld	s1,8(sp)
    80003ae4:	02010113          	addi	sp,sp,32
    80003ae8:	00008067          	ret

0000000080003aec <push_off>:
    80003aec:	fe010113          	addi	sp,sp,-32
    80003af0:	00813823          	sd	s0,16(sp)
    80003af4:	00113c23          	sd	ra,24(sp)
    80003af8:	00913423          	sd	s1,8(sp)
    80003afc:	02010413          	addi	s0,sp,32
    80003b00:	100024f3          	csrr	s1,sstatus
    80003b04:	100027f3          	csrr	a5,sstatus
    80003b08:	ffd7f793          	andi	a5,a5,-3
    80003b0c:	10079073          	csrw	sstatus,a5
    80003b10:	ffffe097          	auipc	ra,0xffffe
    80003b14:	708080e7          	jalr	1800(ra) # 80002218 <mycpu>
    80003b18:	07852783          	lw	a5,120(a0)
    80003b1c:	02078663          	beqz	a5,80003b48 <push_off+0x5c>
    80003b20:	ffffe097          	auipc	ra,0xffffe
    80003b24:	6f8080e7          	jalr	1784(ra) # 80002218 <mycpu>
    80003b28:	07852783          	lw	a5,120(a0)
    80003b2c:	01813083          	ld	ra,24(sp)
    80003b30:	01013403          	ld	s0,16(sp)
    80003b34:	0017879b          	addiw	a5,a5,1
    80003b38:	06f52c23          	sw	a5,120(a0)
    80003b3c:	00813483          	ld	s1,8(sp)
    80003b40:	02010113          	addi	sp,sp,32
    80003b44:	00008067          	ret
    80003b48:	0014d493          	srli	s1,s1,0x1
    80003b4c:	ffffe097          	auipc	ra,0xffffe
    80003b50:	6cc080e7          	jalr	1740(ra) # 80002218 <mycpu>
    80003b54:	0014f493          	andi	s1,s1,1
    80003b58:	06952e23          	sw	s1,124(a0)
    80003b5c:	fc5ff06f          	j	80003b20 <push_off+0x34>

0000000080003b60 <pop_off>:
    80003b60:	ff010113          	addi	sp,sp,-16
    80003b64:	00813023          	sd	s0,0(sp)
    80003b68:	00113423          	sd	ra,8(sp)
    80003b6c:	01010413          	addi	s0,sp,16
    80003b70:	ffffe097          	auipc	ra,0xffffe
    80003b74:	6a8080e7          	jalr	1704(ra) # 80002218 <mycpu>
    80003b78:	100027f3          	csrr	a5,sstatus
    80003b7c:	0027f793          	andi	a5,a5,2
    80003b80:	04079663          	bnez	a5,80003bcc <pop_off+0x6c>
    80003b84:	07852783          	lw	a5,120(a0)
    80003b88:	02f05a63          	blez	a5,80003bbc <pop_off+0x5c>
    80003b8c:	fff7871b          	addiw	a4,a5,-1
    80003b90:	06e52c23          	sw	a4,120(a0)
    80003b94:	00071c63          	bnez	a4,80003bac <pop_off+0x4c>
    80003b98:	07c52783          	lw	a5,124(a0)
    80003b9c:	00078863          	beqz	a5,80003bac <pop_off+0x4c>
    80003ba0:	100027f3          	csrr	a5,sstatus
    80003ba4:	0027e793          	ori	a5,a5,2
    80003ba8:	10079073          	csrw	sstatus,a5
    80003bac:	00813083          	ld	ra,8(sp)
    80003bb0:	00013403          	ld	s0,0(sp)
    80003bb4:	01010113          	addi	sp,sp,16
    80003bb8:	00008067          	ret
    80003bbc:	00001517          	auipc	a0,0x1
    80003bc0:	65c50513          	addi	a0,a0,1628 # 80005218 <digits+0x48>
    80003bc4:	fffff097          	auipc	ra,0xfffff
    80003bc8:	018080e7          	jalr	24(ra) # 80002bdc <panic>
    80003bcc:	00001517          	auipc	a0,0x1
    80003bd0:	63450513          	addi	a0,a0,1588 # 80005200 <digits+0x30>
    80003bd4:	fffff097          	auipc	ra,0xfffff
    80003bd8:	008080e7          	jalr	8(ra) # 80002bdc <panic>

0000000080003bdc <push_on>:
    80003bdc:	fe010113          	addi	sp,sp,-32
    80003be0:	00813823          	sd	s0,16(sp)
    80003be4:	00113c23          	sd	ra,24(sp)
    80003be8:	00913423          	sd	s1,8(sp)
    80003bec:	02010413          	addi	s0,sp,32
    80003bf0:	100024f3          	csrr	s1,sstatus
    80003bf4:	100027f3          	csrr	a5,sstatus
    80003bf8:	0027e793          	ori	a5,a5,2
    80003bfc:	10079073          	csrw	sstatus,a5
    80003c00:	ffffe097          	auipc	ra,0xffffe
    80003c04:	618080e7          	jalr	1560(ra) # 80002218 <mycpu>
    80003c08:	07852783          	lw	a5,120(a0)
    80003c0c:	02078663          	beqz	a5,80003c38 <push_on+0x5c>
    80003c10:	ffffe097          	auipc	ra,0xffffe
    80003c14:	608080e7          	jalr	1544(ra) # 80002218 <mycpu>
    80003c18:	07852783          	lw	a5,120(a0)
    80003c1c:	01813083          	ld	ra,24(sp)
    80003c20:	01013403          	ld	s0,16(sp)
    80003c24:	0017879b          	addiw	a5,a5,1
    80003c28:	06f52c23          	sw	a5,120(a0)
    80003c2c:	00813483          	ld	s1,8(sp)
    80003c30:	02010113          	addi	sp,sp,32
    80003c34:	00008067          	ret
    80003c38:	0014d493          	srli	s1,s1,0x1
    80003c3c:	ffffe097          	auipc	ra,0xffffe
    80003c40:	5dc080e7          	jalr	1500(ra) # 80002218 <mycpu>
    80003c44:	0014f493          	andi	s1,s1,1
    80003c48:	06952e23          	sw	s1,124(a0)
    80003c4c:	fc5ff06f          	j	80003c10 <push_on+0x34>

0000000080003c50 <pop_on>:
    80003c50:	ff010113          	addi	sp,sp,-16
    80003c54:	00813023          	sd	s0,0(sp)
    80003c58:	00113423          	sd	ra,8(sp)
    80003c5c:	01010413          	addi	s0,sp,16
    80003c60:	ffffe097          	auipc	ra,0xffffe
    80003c64:	5b8080e7          	jalr	1464(ra) # 80002218 <mycpu>
    80003c68:	100027f3          	csrr	a5,sstatus
    80003c6c:	0027f793          	andi	a5,a5,2
    80003c70:	04078463          	beqz	a5,80003cb8 <pop_on+0x68>
    80003c74:	07852783          	lw	a5,120(a0)
    80003c78:	02f05863          	blez	a5,80003ca8 <pop_on+0x58>
    80003c7c:	fff7879b          	addiw	a5,a5,-1
    80003c80:	06f52c23          	sw	a5,120(a0)
    80003c84:	07853783          	ld	a5,120(a0)
    80003c88:	00079863          	bnez	a5,80003c98 <pop_on+0x48>
    80003c8c:	100027f3          	csrr	a5,sstatus
    80003c90:	ffd7f793          	andi	a5,a5,-3
    80003c94:	10079073          	csrw	sstatus,a5
    80003c98:	00813083          	ld	ra,8(sp)
    80003c9c:	00013403          	ld	s0,0(sp)
    80003ca0:	01010113          	addi	sp,sp,16
    80003ca4:	00008067          	ret
    80003ca8:	00001517          	auipc	a0,0x1
    80003cac:	59850513          	addi	a0,a0,1432 # 80005240 <digits+0x70>
    80003cb0:	fffff097          	auipc	ra,0xfffff
    80003cb4:	f2c080e7          	jalr	-212(ra) # 80002bdc <panic>
    80003cb8:	00001517          	auipc	a0,0x1
    80003cbc:	56850513          	addi	a0,a0,1384 # 80005220 <digits+0x50>
    80003cc0:	fffff097          	auipc	ra,0xfffff
    80003cc4:	f1c080e7          	jalr	-228(ra) # 80002bdc <panic>

0000000080003cc8 <__memset>:
    80003cc8:	ff010113          	addi	sp,sp,-16
    80003ccc:	00813423          	sd	s0,8(sp)
    80003cd0:	01010413          	addi	s0,sp,16
    80003cd4:	1a060e63          	beqz	a2,80003e90 <__memset+0x1c8>
    80003cd8:	40a007b3          	neg	a5,a0
    80003cdc:	0077f793          	andi	a5,a5,7
    80003ce0:	00778693          	addi	a3,a5,7
    80003ce4:	00b00813          	li	a6,11
    80003ce8:	0ff5f593          	andi	a1,a1,255
    80003cec:	fff6071b          	addiw	a4,a2,-1
    80003cf0:	1b06e663          	bltu	a3,a6,80003e9c <__memset+0x1d4>
    80003cf4:	1cd76463          	bltu	a4,a3,80003ebc <__memset+0x1f4>
    80003cf8:	1a078e63          	beqz	a5,80003eb4 <__memset+0x1ec>
    80003cfc:	00b50023          	sb	a1,0(a0)
    80003d00:	00100713          	li	a4,1
    80003d04:	1ae78463          	beq	a5,a4,80003eac <__memset+0x1e4>
    80003d08:	00b500a3          	sb	a1,1(a0)
    80003d0c:	00200713          	li	a4,2
    80003d10:	1ae78a63          	beq	a5,a4,80003ec4 <__memset+0x1fc>
    80003d14:	00b50123          	sb	a1,2(a0)
    80003d18:	00300713          	li	a4,3
    80003d1c:	18e78463          	beq	a5,a4,80003ea4 <__memset+0x1dc>
    80003d20:	00b501a3          	sb	a1,3(a0)
    80003d24:	00400713          	li	a4,4
    80003d28:	1ae78263          	beq	a5,a4,80003ecc <__memset+0x204>
    80003d2c:	00b50223          	sb	a1,4(a0)
    80003d30:	00500713          	li	a4,5
    80003d34:	1ae78063          	beq	a5,a4,80003ed4 <__memset+0x20c>
    80003d38:	00b502a3          	sb	a1,5(a0)
    80003d3c:	00700713          	li	a4,7
    80003d40:	18e79e63          	bne	a5,a4,80003edc <__memset+0x214>
    80003d44:	00b50323          	sb	a1,6(a0)
    80003d48:	00700e93          	li	t4,7
    80003d4c:	00859713          	slli	a4,a1,0x8
    80003d50:	00e5e733          	or	a4,a1,a4
    80003d54:	01059e13          	slli	t3,a1,0x10
    80003d58:	01c76e33          	or	t3,a4,t3
    80003d5c:	01859313          	slli	t1,a1,0x18
    80003d60:	006e6333          	or	t1,t3,t1
    80003d64:	02059893          	slli	a7,a1,0x20
    80003d68:	40f60e3b          	subw	t3,a2,a5
    80003d6c:	011368b3          	or	a7,t1,a7
    80003d70:	02859813          	slli	a6,a1,0x28
    80003d74:	0108e833          	or	a6,a7,a6
    80003d78:	03059693          	slli	a3,a1,0x30
    80003d7c:	003e589b          	srliw	a7,t3,0x3
    80003d80:	00d866b3          	or	a3,a6,a3
    80003d84:	03859713          	slli	a4,a1,0x38
    80003d88:	00389813          	slli	a6,a7,0x3
    80003d8c:	00f507b3          	add	a5,a0,a5
    80003d90:	00e6e733          	or	a4,a3,a4
    80003d94:	000e089b          	sext.w	a7,t3
    80003d98:	00f806b3          	add	a3,a6,a5
    80003d9c:	00e7b023          	sd	a4,0(a5)
    80003da0:	00878793          	addi	a5,a5,8
    80003da4:	fed79ce3          	bne	a5,a3,80003d9c <__memset+0xd4>
    80003da8:	ff8e7793          	andi	a5,t3,-8
    80003dac:	0007871b          	sext.w	a4,a5
    80003db0:	01d787bb          	addw	a5,a5,t4
    80003db4:	0ce88e63          	beq	a7,a4,80003e90 <__memset+0x1c8>
    80003db8:	00f50733          	add	a4,a0,a5
    80003dbc:	00b70023          	sb	a1,0(a4)
    80003dc0:	0017871b          	addiw	a4,a5,1
    80003dc4:	0cc77663          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003dc8:	00e50733          	add	a4,a0,a4
    80003dcc:	00b70023          	sb	a1,0(a4)
    80003dd0:	0027871b          	addiw	a4,a5,2
    80003dd4:	0ac77e63          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003dd8:	00e50733          	add	a4,a0,a4
    80003ddc:	00b70023          	sb	a1,0(a4)
    80003de0:	0037871b          	addiw	a4,a5,3
    80003de4:	0ac77663          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003de8:	00e50733          	add	a4,a0,a4
    80003dec:	00b70023          	sb	a1,0(a4)
    80003df0:	0047871b          	addiw	a4,a5,4
    80003df4:	08c77e63          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003df8:	00e50733          	add	a4,a0,a4
    80003dfc:	00b70023          	sb	a1,0(a4)
    80003e00:	0057871b          	addiw	a4,a5,5
    80003e04:	08c77663          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e08:	00e50733          	add	a4,a0,a4
    80003e0c:	00b70023          	sb	a1,0(a4)
    80003e10:	0067871b          	addiw	a4,a5,6
    80003e14:	06c77e63          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e18:	00e50733          	add	a4,a0,a4
    80003e1c:	00b70023          	sb	a1,0(a4)
    80003e20:	0077871b          	addiw	a4,a5,7
    80003e24:	06c77663          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e28:	00e50733          	add	a4,a0,a4
    80003e2c:	00b70023          	sb	a1,0(a4)
    80003e30:	0087871b          	addiw	a4,a5,8
    80003e34:	04c77e63          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e38:	00e50733          	add	a4,a0,a4
    80003e3c:	00b70023          	sb	a1,0(a4)
    80003e40:	0097871b          	addiw	a4,a5,9
    80003e44:	04c77663          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e48:	00e50733          	add	a4,a0,a4
    80003e4c:	00b70023          	sb	a1,0(a4)
    80003e50:	00a7871b          	addiw	a4,a5,10
    80003e54:	02c77e63          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e58:	00e50733          	add	a4,a0,a4
    80003e5c:	00b70023          	sb	a1,0(a4)
    80003e60:	00b7871b          	addiw	a4,a5,11
    80003e64:	02c77663          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e68:	00e50733          	add	a4,a0,a4
    80003e6c:	00b70023          	sb	a1,0(a4)
    80003e70:	00c7871b          	addiw	a4,a5,12
    80003e74:	00c77e63          	bgeu	a4,a2,80003e90 <__memset+0x1c8>
    80003e78:	00e50733          	add	a4,a0,a4
    80003e7c:	00b70023          	sb	a1,0(a4)
    80003e80:	00d7879b          	addiw	a5,a5,13
    80003e84:	00c7f663          	bgeu	a5,a2,80003e90 <__memset+0x1c8>
    80003e88:	00f507b3          	add	a5,a0,a5
    80003e8c:	00b78023          	sb	a1,0(a5)
    80003e90:	00813403          	ld	s0,8(sp)
    80003e94:	01010113          	addi	sp,sp,16
    80003e98:	00008067          	ret
    80003e9c:	00b00693          	li	a3,11
    80003ea0:	e55ff06f          	j	80003cf4 <__memset+0x2c>
    80003ea4:	00300e93          	li	t4,3
    80003ea8:	ea5ff06f          	j	80003d4c <__memset+0x84>
    80003eac:	00100e93          	li	t4,1
    80003eb0:	e9dff06f          	j	80003d4c <__memset+0x84>
    80003eb4:	00000e93          	li	t4,0
    80003eb8:	e95ff06f          	j	80003d4c <__memset+0x84>
    80003ebc:	00000793          	li	a5,0
    80003ec0:	ef9ff06f          	j	80003db8 <__memset+0xf0>
    80003ec4:	00200e93          	li	t4,2
    80003ec8:	e85ff06f          	j	80003d4c <__memset+0x84>
    80003ecc:	00400e93          	li	t4,4
    80003ed0:	e7dff06f          	j	80003d4c <__memset+0x84>
    80003ed4:	00500e93          	li	t4,5
    80003ed8:	e75ff06f          	j	80003d4c <__memset+0x84>
    80003edc:	00600e93          	li	t4,6
    80003ee0:	e6dff06f          	j	80003d4c <__memset+0x84>

0000000080003ee4 <__memmove>:
    80003ee4:	ff010113          	addi	sp,sp,-16
    80003ee8:	00813423          	sd	s0,8(sp)
    80003eec:	01010413          	addi	s0,sp,16
    80003ef0:	0e060863          	beqz	a2,80003fe0 <__memmove+0xfc>
    80003ef4:	fff6069b          	addiw	a3,a2,-1
    80003ef8:	0006881b          	sext.w	a6,a3
    80003efc:	0ea5e863          	bltu	a1,a0,80003fec <__memmove+0x108>
    80003f00:	00758713          	addi	a4,a1,7
    80003f04:	00a5e7b3          	or	a5,a1,a0
    80003f08:	40a70733          	sub	a4,a4,a0
    80003f0c:	0077f793          	andi	a5,a5,7
    80003f10:	00f73713          	sltiu	a4,a4,15
    80003f14:	00174713          	xori	a4,a4,1
    80003f18:	0017b793          	seqz	a5,a5
    80003f1c:	00e7f7b3          	and	a5,a5,a4
    80003f20:	10078863          	beqz	a5,80004030 <__memmove+0x14c>
    80003f24:	00900793          	li	a5,9
    80003f28:	1107f463          	bgeu	a5,a6,80004030 <__memmove+0x14c>
    80003f2c:	0036581b          	srliw	a6,a2,0x3
    80003f30:	fff8081b          	addiw	a6,a6,-1
    80003f34:	02081813          	slli	a6,a6,0x20
    80003f38:	01d85893          	srli	a7,a6,0x1d
    80003f3c:	00858813          	addi	a6,a1,8
    80003f40:	00058793          	mv	a5,a1
    80003f44:	00050713          	mv	a4,a0
    80003f48:	01088833          	add	a6,a7,a6
    80003f4c:	0007b883          	ld	a7,0(a5)
    80003f50:	00878793          	addi	a5,a5,8
    80003f54:	00870713          	addi	a4,a4,8
    80003f58:	ff173c23          	sd	a7,-8(a4)
    80003f5c:	ff0798e3          	bne	a5,a6,80003f4c <__memmove+0x68>
    80003f60:	ff867713          	andi	a4,a2,-8
    80003f64:	02071793          	slli	a5,a4,0x20
    80003f68:	0207d793          	srli	a5,a5,0x20
    80003f6c:	00f585b3          	add	a1,a1,a5
    80003f70:	40e686bb          	subw	a3,a3,a4
    80003f74:	00f507b3          	add	a5,a0,a5
    80003f78:	06e60463          	beq	a2,a4,80003fe0 <__memmove+0xfc>
    80003f7c:	0005c703          	lbu	a4,0(a1)
    80003f80:	00e78023          	sb	a4,0(a5)
    80003f84:	04068e63          	beqz	a3,80003fe0 <__memmove+0xfc>
    80003f88:	0015c603          	lbu	a2,1(a1)
    80003f8c:	00100713          	li	a4,1
    80003f90:	00c780a3          	sb	a2,1(a5)
    80003f94:	04e68663          	beq	a3,a4,80003fe0 <__memmove+0xfc>
    80003f98:	0025c603          	lbu	a2,2(a1)
    80003f9c:	00200713          	li	a4,2
    80003fa0:	00c78123          	sb	a2,2(a5)
    80003fa4:	02e68e63          	beq	a3,a4,80003fe0 <__memmove+0xfc>
    80003fa8:	0035c603          	lbu	a2,3(a1)
    80003fac:	00300713          	li	a4,3
    80003fb0:	00c781a3          	sb	a2,3(a5)
    80003fb4:	02e68663          	beq	a3,a4,80003fe0 <__memmove+0xfc>
    80003fb8:	0045c603          	lbu	a2,4(a1)
    80003fbc:	00400713          	li	a4,4
    80003fc0:	00c78223          	sb	a2,4(a5)
    80003fc4:	00e68e63          	beq	a3,a4,80003fe0 <__memmove+0xfc>
    80003fc8:	0055c603          	lbu	a2,5(a1)
    80003fcc:	00500713          	li	a4,5
    80003fd0:	00c782a3          	sb	a2,5(a5)
    80003fd4:	00e68663          	beq	a3,a4,80003fe0 <__memmove+0xfc>
    80003fd8:	0065c703          	lbu	a4,6(a1)
    80003fdc:	00e78323          	sb	a4,6(a5)
    80003fe0:	00813403          	ld	s0,8(sp)
    80003fe4:	01010113          	addi	sp,sp,16
    80003fe8:	00008067          	ret
    80003fec:	02061713          	slli	a4,a2,0x20
    80003ff0:	02075713          	srli	a4,a4,0x20
    80003ff4:	00e587b3          	add	a5,a1,a4
    80003ff8:	f0f574e3          	bgeu	a0,a5,80003f00 <__memmove+0x1c>
    80003ffc:	02069613          	slli	a2,a3,0x20
    80004000:	02065613          	srli	a2,a2,0x20
    80004004:	fff64613          	not	a2,a2
    80004008:	00e50733          	add	a4,a0,a4
    8000400c:	00c78633          	add	a2,a5,a2
    80004010:	fff7c683          	lbu	a3,-1(a5)
    80004014:	fff78793          	addi	a5,a5,-1
    80004018:	fff70713          	addi	a4,a4,-1
    8000401c:	00d70023          	sb	a3,0(a4)
    80004020:	fec798e3          	bne	a5,a2,80004010 <__memmove+0x12c>
    80004024:	00813403          	ld	s0,8(sp)
    80004028:	01010113          	addi	sp,sp,16
    8000402c:	00008067          	ret
    80004030:	02069713          	slli	a4,a3,0x20
    80004034:	02075713          	srli	a4,a4,0x20
    80004038:	00170713          	addi	a4,a4,1
    8000403c:	00e50733          	add	a4,a0,a4
    80004040:	00050793          	mv	a5,a0
    80004044:	0005c683          	lbu	a3,0(a1)
    80004048:	00178793          	addi	a5,a5,1
    8000404c:	00158593          	addi	a1,a1,1
    80004050:	fed78fa3          	sb	a3,-1(a5)
    80004054:	fee798e3          	bne	a5,a4,80004044 <__memmove+0x160>
    80004058:	f89ff06f          	j	80003fe0 <__memmove+0xfc>

000000008000405c <__putc>:
    8000405c:	fe010113          	addi	sp,sp,-32
    80004060:	00813823          	sd	s0,16(sp)
    80004064:	00113c23          	sd	ra,24(sp)
    80004068:	02010413          	addi	s0,sp,32
    8000406c:	00050793          	mv	a5,a0
    80004070:	fef40593          	addi	a1,s0,-17
    80004074:	00100613          	li	a2,1
    80004078:	00000513          	li	a0,0
    8000407c:	fef407a3          	sb	a5,-17(s0)
    80004080:	fffff097          	auipc	ra,0xfffff
    80004084:	b3c080e7          	jalr	-1220(ra) # 80002bbc <console_write>
    80004088:	01813083          	ld	ra,24(sp)
    8000408c:	01013403          	ld	s0,16(sp)
    80004090:	02010113          	addi	sp,sp,32
    80004094:	00008067          	ret

0000000080004098 <__getc>:
    80004098:	fe010113          	addi	sp,sp,-32
    8000409c:	00813823          	sd	s0,16(sp)
    800040a0:	00113c23          	sd	ra,24(sp)
    800040a4:	02010413          	addi	s0,sp,32
    800040a8:	fe840593          	addi	a1,s0,-24
    800040ac:	00100613          	li	a2,1
    800040b0:	00000513          	li	a0,0
    800040b4:	fffff097          	auipc	ra,0xfffff
    800040b8:	ae8080e7          	jalr	-1304(ra) # 80002b9c <console_read>
    800040bc:	fe844503          	lbu	a0,-24(s0)
    800040c0:	01813083          	ld	ra,24(sp)
    800040c4:	01013403          	ld	s0,16(sp)
    800040c8:	02010113          	addi	sp,sp,32
    800040cc:	00008067          	ret

00000000800040d0 <console_handler>:
    800040d0:	fe010113          	addi	sp,sp,-32
    800040d4:	00813823          	sd	s0,16(sp)
    800040d8:	00113c23          	sd	ra,24(sp)
    800040dc:	00913423          	sd	s1,8(sp)
    800040e0:	02010413          	addi	s0,sp,32
    800040e4:	14202773          	csrr	a4,scause
    800040e8:	100027f3          	csrr	a5,sstatus
    800040ec:	0027f793          	andi	a5,a5,2
    800040f0:	06079e63          	bnez	a5,8000416c <console_handler+0x9c>
    800040f4:	00074c63          	bltz	a4,8000410c <console_handler+0x3c>
    800040f8:	01813083          	ld	ra,24(sp)
    800040fc:	01013403          	ld	s0,16(sp)
    80004100:	00813483          	ld	s1,8(sp)
    80004104:	02010113          	addi	sp,sp,32
    80004108:	00008067          	ret
    8000410c:	0ff77713          	andi	a4,a4,255
    80004110:	00900793          	li	a5,9
    80004114:	fef712e3          	bne	a4,a5,800040f8 <console_handler+0x28>
    80004118:	ffffe097          	auipc	ra,0xffffe
    8000411c:	6dc080e7          	jalr	1756(ra) # 800027f4 <plic_claim>
    80004120:	00a00793          	li	a5,10
    80004124:	00050493          	mv	s1,a0
    80004128:	02f50c63          	beq	a0,a5,80004160 <console_handler+0x90>
    8000412c:	fc0506e3          	beqz	a0,800040f8 <console_handler+0x28>
    80004130:	00050593          	mv	a1,a0
    80004134:	00001517          	auipc	a0,0x1
    80004138:	01450513          	addi	a0,a0,20 # 80005148 <CONSOLE_STATUS+0x138>
    8000413c:	fffff097          	auipc	ra,0xfffff
    80004140:	afc080e7          	jalr	-1284(ra) # 80002c38 <__printf>
    80004144:	01013403          	ld	s0,16(sp)
    80004148:	01813083          	ld	ra,24(sp)
    8000414c:	00048513          	mv	a0,s1
    80004150:	00813483          	ld	s1,8(sp)
    80004154:	02010113          	addi	sp,sp,32
    80004158:	ffffe317          	auipc	t1,0xffffe
    8000415c:	6d430067          	jr	1748(t1) # 8000282c <plic_complete>
    80004160:	fffff097          	auipc	ra,0xfffff
    80004164:	3e0080e7          	jalr	992(ra) # 80003540 <uartintr>
    80004168:	fddff06f          	j	80004144 <console_handler+0x74>
    8000416c:	00001517          	auipc	a0,0x1
    80004170:	0dc50513          	addi	a0,a0,220 # 80005248 <digits+0x78>
    80004174:	fffff097          	auipc	ra,0xfffff
    80004178:	a68080e7          	jalr	-1432(ra) # 80002bdc <panic>
	...
