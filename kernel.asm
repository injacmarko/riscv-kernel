
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	9e813103          	ld	sp,-1560(sp) # 800059e8 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	3bc020ef          	jal	ra,800023d8 <start>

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
    80001094:	048010ef          	jal	ra,800020dc <set_sp>

    call trap_dispatch
    80001098:	080010ef          	jal	ra,80002118 <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	004010ef          	jal	ra,800020a0 <get_sp>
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
    80001160:	5d4080e7          	jalr	1492(ra) # 80001730 <_ZN15MemoryAllocator8blockifyEm>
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
    80001214:	6f4080e7          	jalr	1780(ra) # 80001904 <_ZN15MemoryAllocator13allocateStackEv>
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

00000000800012f4 <sem_open>:

int sem_open(sem_t *handle, unsigned init) {
    800012f4:	ff010113          	addi	sp,sp,-16
    800012f8:	00113423          	sd	ra,8(sp)
    800012fc:	00813023          	sd	s0,0(sp)
    80001300:	01010413          	addi	s0,sp,16
    return (int)syscall(0x21, (uint64)handle, (uint64)init);
    80001304:	00000893          	li	a7,0
    80001308:	00000813          	li	a6,0
    8000130c:	00000793          	li	a5,0
    80001310:	00000713          	li	a4,0
    80001314:	00000693          	li	a3,0
    80001318:	02059613          	slli	a2,a1,0x20
    8000131c:	02065613          	srli	a2,a2,0x20
    80001320:	00050593          	mv	a1,a0
    80001324:	02100513          	li	a0,33
    80001328:	00000097          	auipc	ra,0x0
    8000132c:	e04080e7          	jalr	-508(ra) # 8000112c <syscall>
}
    80001330:	0005051b          	sext.w	a0,a0
    80001334:	00813083          	ld	ra,8(sp)
    80001338:	00013403          	ld	s0,0(sp)
    8000133c:	01010113          	addi	sp,sp,16
    80001340:	00008067          	ret

0000000080001344 <sem_close>:

int sem_close(sem_t handle) {
    80001344:	ff010113          	addi	sp,sp,-16
    80001348:	00113423          	sd	ra,8(sp)
    8000134c:	00813023          	sd	s0,0(sp)
    80001350:	01010413          	addi	s0,sp,16
    80001354:	00050593          	mv	a1,a0
    return (int)syscall(0x22, (uint64)handle);
    80001358:	00000893          	li	a7,0
    8000135c:	00000813          	li	a6,0
    80001360:	00000793          	li	a5,0
    80001364:	00000713          	li	a4,0
    80001368:	00000693          	li	a3,0
    8000136c:	00000613          	li	a2,0
    80001370:	02200513          	li	a0,34
    80001374:	00000097          	auipc	ra,0x0
    80001378:	db8080e7          	jalr	-584(ra) # 8000112c <syscall>
}
    8000137c:	0005051b          	sext.w	a0,a0
    80001380:	00813083          	ld	ra,8(sp)
    80001384:	00013403          	ld	s0,0(sp)
    80001388:	01010113          	addi	sp,sp,16
    8000138c:	00008067          	ret

0000000080001390 <sem_wait>:

int sem_wait(sem_t id) {
    80001390:	ff010113          	addi	sp,sp,-16
    80001394:	00113423          	sd	ra,8(sp)
    80001398:	00813023          	sd	s0,0(sp)
    8000139c:	01010413          	addi	s0,sp,16
    800013a0:	00050593          	mv	a1,a0
    return (int)syscall(0x23, (uint64)id);
    800013a4:	00000893          	li	a7,0
    800013a8:	00000813          	li	a6,0
    800013ac:	00000793          	li	a5,0
    800013b0:	00000713          	li	a4,0
    800013b4:	00000693          	li	a3,0
    800013b8:	00000613          	li	a2,0
    800013bc:	02300513          	li	a0,35
    800013c0:	00000097          	auipc	ra,0x0
    800013c4:	d6c080e7          	jalr	-660(ra) # 8000112c <syscall>
}
    800013c8:	0005051b          	sext.w	a0,a0
    800013cc:	00813083          	ld	ra,8(sp)
    800013d0:	00013403          	ld	s0,0(sp)
    800013d4:	01010113          	addi	sp,sp,16
    800013d8:	00008067          	ret

00000000800013dc <sem_signal>:

int sem_signal(sem_t id) {
    800013dc:	ff010113          	addi	sp,sp,-16
    800013e0:	00113423          	sd	ra,8(sp)
    800013e4:	00813023          	sd	s0,0(sp)
    800013e8:	01010413          	addi	s0,sp,16
    800013ec:	00050593          	mv	a1,a0
    return (int)syscall(0x24, (uint64)id);
    800013f0:	00000893          	li	a7,0
    800013f4:	00000813          	li	a6,0
    800013f8:	00000793          	li	a5,0
    800013fc:	00000713          	li	a4,0
    80001400:	00000693          	li	a3,0
    80001404:	00000613          	li	a2,0
    80001408:	02400513          	li	a0,36
    8000140c:	00000097          	auipc	ra,0x0
    80001410:	d20080e7          	jalr	-736(ra) # 8000112c <syscall>
}
    80001414:	0005051b          	sext.w	a0,a0
    80001418:	00813083          	ld	ra,8(sp)
    8000141c:	00013403          	ld	s0,0(sp)
    80001420:	01010113          	addi	sp,sp,16
    80001424:	00008067          	ret

0000000080001428 <sem_wait_n>:

int sem_wait_n(sem_t id, unsigned n) {
    80001428:	ff010113          	addi	sp,sp,-16
    8000142c:	00113423          	sd	ra,8(sp)
    80001430:	00813023          	sd	s0,0(sp)
    80001434:	01010413          	addi	s0,sp,16
    return (int)syscall(0x25, (uint64)id, (uint64)n);
    80001438:	00000893          	li	a7,0
    8000143c:	00000813          	li	a6,0
    80001440:	00000793          	li	a5,0
    80001444:	00000713          	li	a4,0
    80001448:	00000693          	li	a3,0
    8000144c:	02059613          	slli	a2,a1,0x20
    80001450:	02065613          	srli	a2,a2,0x20
    80001454:	00050593          	mv	a1,a0
    80001458:	02500513          	li	a0,37
    8000145c:	00000097          	auipc	ra,0x0
    80001460:	cd0080e7          	jalr	-816(ra) # 8000112c <syscall>
}
    80001464:	0005051b          	sext.w	a0,a0
    80001468:	00813083          	ld	ra,8(sp)
    8000146c:	00013403          	ld	s0,0(sp)
    80001470:	01010113          	addi	sp,sp,16
    80001474:	00008067          	ret

0000000080001478 <sem_signal_n>:

int sem_signal_n(sem_t id, unsigned n) {
    80001478:	ff010113          	addi	sp,sp,-16
    8000147c:	00113423          	sd	ra,8(sp)
    80001480:	00813023          	sd	s0,0(sp)
    80001484:	01010413          	addi	s0,sp,16
    return (int)syscall(0x26, (uint64)id, (uint64)n);
    80001488:	00000893          	li	a7,0
    8000148c:	00000813          	li	a6,0
    80001490:	00000793          	li	a5,0
    80001494:	00000713          	li	a4,0
    80001498:	00000693          	li	a3,0
    8000149c:	02059613          	slli	a2,a1,0x20
    800014a0:	02065613          	srli	a2,a2,0x20
    800014a4:	00050593          	mv	a1,a0
    800014a8:	02600513          	li	a0,38
    800014ac:	00000097          	auipc	ra,0x0
    800014b0:	c80080e7          	jalr	-896(ra) # 8000112c <syscall>
}
    800014b4:	0005051b          	sext.w	a0,a0
    800014b8:	00813083          	ld	ra,8(sp)
    800014bc:	00013403          	ld	s0,0(sp)
    800014c0:	01010113          	addi	sp,sp,16
    800014c4:	00008067          	ret

00000000800014c8 <_ZN7KThread7wrapperEPS_>:
KThread* KThread::running = nullptr;
time_t KThread::timeLeft = 0;

int KThread::lockLevel = 0;

void KThread::wrapper(KThread* t) {
    800014c8:	ff010113          	addi	sp,sp,-16
    800014cc:	00113423          	sd	ra,8(sp)
    800014d0:	00813023          	sd	s0,0(sp)
    800014d4:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    800014d8:	01053783          	ld	a5,16(a0)
    800014dc:	01853503          	ld	a0,24(a0)
    800014e0:	000780e7          	jalr	a5
    thread_exit();
    800014e4:	00000097          	auipc	ra,0x0
    800014e8:	d7c080e7          	jalr	-644(ra) # 80001260 <thread_exit>
}
    800014ec:	00813083          	ld	ra,8(sp)
    800014f0:	00013403          	ld	s0,0(sp)
    800014f4:	01010113          	addi	sp,sp,16
    800014f8:	00008067          	ret

00000000800014fc <_ZN7KThread10threadExitEv>:

int KThread::threadExit() {
    800014fc:	fe010113          	addi	sp,sp,-32
    80001500:	00113c23          	sd	ra,24(sp)
    80001504:	00813823          	sd	s0,16(sp)
    80001508:	00913423          	sd	s1,8(sp)
    8000150c:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001510:	00004797          	auipc	a5,0x4
    80001514:	5407b783          	ld	a5,1344(a5) # 80005a50 <_ZN7KThread7runningE>
    80001518:	0087b503          	ld	a0,8(a5)
    8000151c:	00000097          	auipc	ra,0x0
    80001520:	42c080e7          	jalr	1068(ra) # 80001948 <_ZN15MemoryAllocator7memFreeEPv>
    80001524:	04051263          	bnez	a0,80001568 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001528:	00004517          	auipc	a0,0x4
    8000152c:	52853503          	ld	a0,1320(a0) # 80005a50 <_ZN7KThread7runningE>
    80001530:	00000097          	auipc	ra,0x0
    80001534:	418080e7          	jalr	1048(ra) # 80001948 <_ZN15MemoryAllocator7memFreeEPv>
    80001538:	00050493          	mv	s1,a0
    8000153c:	02051a63          	bnez	a0,80001570 <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    80001540:	00004797          	auipc	a5,0x4
    80001544:	5007b823          	sd	zero,1296(a5) # 80005a50 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001548:	00000097          	auipc	ra,0x0
    8000154c:	190080e7          	jalr	400(ra) # 800016d8 <_ZN9Scheduler5yieldEv>
    return 0;
}
    80001550:	00048513          	mv	a0,s1
    80001554:	01813083          	ld	ra,24(sp)
    80001558:	01013403          	ld	s0,16(sp)
    8000155c:	00813483          	ld	s1,8(sp)
    80001560:	02010113          	addi	sp,sp,32
    80001564:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    80001568:	fff00493          	li	s1,-1
    8000156c:	fe5ff06f          	j	80001550 <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001570:	ffe00493          	li	s1,-2
    80001574:	fddff06f          	j	80001550 <_ZN7KThread10threadExitEv+0x54>

0000000080001578 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    80001578:	fd010113          	addi	sp,sp,-48
    8000157c:	02113423          	sd	ra,40(sp)
    80001580:	02813023          	sd	s0,32(sp)
    80001584:	00913c23          	sd	s1,24(sp)
    80001588:	01213823          	sd	s2,16(sp)
    8000158c:	01313423          	sd	s3,8(sp)
    80001590:	01413023          	sd	s4,0(sp)
    80001594:	03010413          	addi	s0,sp,48
    80001598:	00050913          	mv	s2,a0
    8000159c:	00058a13          	mv	s4,a1
    800015a0:	00060993          	mv	s3,a2
    800015a4:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    800015a8:	03800513          	li	a0,56
    800015ac:	00000097          	auipc	ra,0x0
    800015b0:	184080e7          	jalr	388(ra) # 80001730 <_ZN15MemoryAllocator8blockifyEm>
    800015b4:	00000097          	auipc	ra,0x0
    800015b8:	220080e7          	jalr	544(ra) # 800017d4 <_ZN15MemoryAllocator8memAllocEm>
    800015bc:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    800015c0:	08050663          	beqz	a0,8000164c <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xd4>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    800015c4:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    800015c8:	fffff7b7          	lui	a5,0xfffff
    800015cc:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff82c0>
    800015d0:	00f487b3          	add	a5,s1,a5
    800015d4:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    800015d8:	01453823          	sd	s4,16(a0)
    t->arg = arg;
    800015dc:	01353c23          	sd	s3,24(a0)
    t->nextReady = nullptr;
    800015e0:	02053023          	sd	zero,32(a0)
    t->nextBlocked = nullptr;
    800015e4:	02053423          	sd	zero,40(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    800015e8:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    800015ec:	00000797          	auipc	a5,0x0
    800015f0:	edc78793          	addi	a5,a5,-292 # 800014c8 <_ZN7KThread7wrapperEPS_>
    800015f4:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    800015f8:	02000793          	li	a5,32
    800015fc:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001600:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    80001604:	fe843c23          	sd	s0,-8(s0)
    80001608:	f0040413          	addi	s0,s0,-256
    8000160c:	0e943823          	sd	s1,240(s0)
    80001610:	0f243423          	sd	s2,232(s0)
    80001614:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    80001618:	00040793          	mv	a5,s0
    8000161c:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    80001620:	00000097          	auipc	ra,0x0
    80001624:	034080e7          	jalr	52(ra) # 80001654 <_ZN9Scheduler3putEP7KThread>
    return 0;
    80001628:	00000513          	li	a0,0
    8000162c:	02813083          	ld	ra,40(sp)
    80001630:	02013403          	ld	s0,32(sp)
    80001634:	01813483          	ld	s1,24(sp)
    80001638:	01013903          	ld	s2,16(sp)
    8000163c:	00813983          	ld	s3,8(sp)
    80001640:	00013a03          	ld	s4,0(sp)
    80001644:	03010113          	addi	sp,sp,48
    80001648:	00008067          	ret
    if (*handle == nullptr) return -1;
    8000164c:	fff00513          	li	a0,-1
    80001650:	fddff06f          	j	8000162c <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xb4>

0000000080001654 <_ZN9Scheduler3putEP7KThread>:
    put(KThread::running);
    KThread::running = get();
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    80001654:	ff010113          	addi	sp,sp,-16
    80001658:	00813423          	sd	s0,8(sp)
    8000165c:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    80001660:	02050263          	beqz	a0,80001684 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    80001664:	00004797          	auipc	a5,0x4
    80001668:	4047b783          	ld	a5,1028(a5) # 80005a68 <_ZN9Scheduler9readyHeadE>
    8000166c:	02078263          	beqz	a5,80001690 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    80001670:	00004797          	auipc	a5,0x4
    80001674:	3f878793          	addi	a5,a5,1016 # 80005a68 <_ZN9Scheduler9readyHeadE>
    80001678:	0087b703          	ld	a4,8(a5)
    8000167c:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    80001680:	00a7b423          	sd	a0,8(a5)
    }
}
    80001684:	00813403          	ld	s0,8(sp)
    80001688:	01010113          	addi	sp,sp,16
    8000168c:	00008067          	ret
        readyHead = readyTail = t;
    80001690:	00004797          	auipc	a5,0x4
    80001694:	3d878793          	addi	a5,a5,984 # 80005a68 <_ZN9Scheduler9readyHeadE>
    80001698:	00a7b423          	sd	a0,8(a5)
    8000169c:	00a7b023          	sd	a0,0(a5)
    800016a0:	fe5ff06f          	j	80001684 <_ZN9Scheduler3putEP7KThread+0x30>

00000000800016a4 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800016a4:	ff010113          	addi	sp,sp,-16
    800016a8:	00813423          	sd	s0,8(sp)
    800016ac:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    800016b0:	00004517          	auipc	a0,0x4
    800016b4:	3b853503          	ld	a0,952(a0) # 80005a68 <_ZN9Scheduler9readyHeadE>
    800016b8:	00050a63          	beqz	a0,800016cc <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    800016bc:	02053783          	ld	a5,32(a0)
    800016c0:	00004717          	auipc	a4,0x4
    800016c4:	3af73423          	sd	a5,936(a4) # 80005a68 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    800016c8:	02053023          	sd	zero,32(a0)
    return ret;
}
    800016cc:	00813403          	ld	s0,8(sp)
    800016d0:	01010113          	addi	sp,sp,16
    800016d4:	00008067          	ret

00000000800016d8 <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    800016d8:	fe010113          	addi	sp,sp,-32
    800016dc:	00113c23          	sd	ra,24(sp)
    800016e0:	00813823          	sd	s0,16(sp)
    800016e4:	00913423          	sd	s1,8(sp)
    800016e8:	02010413          	addi	s0,sp,32
    put(KThread::running);
    800016ec:	00004497          	auipc	s1,0x4
    800016f0:	31c4b483          	ld	s1,796(s1) # 80005a08 <_GLOBAL_OFFSET_TABLE_+0x38>
    800016f4:	0004b503          	ld	a0,0(s1)
    800016f8:	00000097          	auipc	ra,0x0
    800016fc:	f5c080e7          	jalr	-164(ra) # 80001654 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001700:	00000097          	auipc	ra,0x0
    80001704:	fa4080e7          	jalr	-92(ra) # 800016a4 <_ZN9Scheduler3getEv>
    80001708:	00a4b023          	sd	a0,0(s1)
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    8000170c:	00004797          	auipc	a5,0x4
    80001710:	2f47b783          	ld	a5,756(a5) # 80005a00 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001714:	00200713          	li	a4,2
    80001718:	00e7b023          	sd	a4,0(a5)
}
    8000171c:	01813083          	ld	ra,24(sp)
    80001720:	01013403          	ld	s0,16(sp)
    80001724:	00813483          	ld	s1,8(sp)
    80001728:	02010113          	addi	sp,sp,32
    8000172c:	00008067          	ret

0000000080001730 <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001730:	ff010113          	addi	sp,sp,-16
    80001734:	00813423          	sd	s0,8(sp)
    80001738:	01010413          	addi	s0,sp,16
    return (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    8000173c:	03f50513          	addi	a0,a0,63
}
    80001740:	00655513          	srli	a0,a0,0x6
    80001744:	00813403          	ld	s0,8(sp)
    80001748:	01010113          	addi	sp,sp,16
    8000174c:	00008067          	ret

0000000080001750 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    80001750:	ff010113          	addi	sp,sp,-16
    80001754:	00813423          	sd	s0,8(sp)
    80001758:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    8000175c:	00004797          	auipc	a5,0x4
    80001760:	27c7b783          	ld	a5,636(a5) # 800059d8 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001764:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001768:	00004717          	auipc	a4,0x4
    8000176c:	29073703          	ld	a4,656(a4) # 800059f8 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001770:	00073703          	ld	a4,0(a4)
    80001774:	40f70733          	sub	a4,a4,a5
    80001778:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    8000177c:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    80001780:	00004717          	auipc	a4,0x4
    80001784:	30f73023          	sd	a5,768(a4) # 80005a80 <_ZN15MemoryAllocator6fmHeadE>
}
    80001788:	00813403          	ld	s0,8(sp)
    8000178c:	01010113          	addi	sp,sp,16
    80001790:	00008067          	ret

0000000080001794 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    80001794:	ff010113          	addi	sp,sp,-16
    80001798:	00813423          	sd	s0,8(sp)
    8000179c:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    800017a0:	02050463          	beqz	a0,800017c8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    800017a4:	02058263          	beqz	a1,800017c8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    800017a8:	00053783          	ld	a5,0(a0)
    800017ac:	00f50733          	add	a4,a0,a5
    800017b0:	00b71c63          	bne	a4,a1,800017c8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    800017b4:	0085b703          	ld	a4,8(a1)
    800017b8:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    800017bc:	0005b703          	ld	a4,0(a1)
    800017c0:	00e787b3          	add	a5,a5,a4
    800017c4:	00f53023          	sd	a5,0(a0)
}
    800017c8:	00813403          	ld	s0,8(sp)
    800017cc:	01010113          	addi	sp,sp,16
    800017d0:	00008067          	ret

00000000800017d4 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    800017d4:	fd010113          	addi	sp,sp,-48
    800017d8:	02113423          	sd	ra,40(sp)
    800017dc:	02813023          	sd	s0,32(sp)
    800017e0:	00913c23          	sd	s1,24(sp)
    800017e4:	01213823          	sd	s2,16(sp)
    800017e8:	01313423          	sd	s3,8(sp)
    800017ec:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    800017f0:	10050663          	beqz	a0,800018fc <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    800017f4:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    800017f8:	00004797          	auipc	a5,0x4
    800017fc:	2887b783          	ld	a5,648(a5) # 80005a80 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001800:	00004717          	auipc	a4,0x4
    80001804:	1f873703          	ld	a4,504(a4) # 800059f8 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001808:	00073683          	ld	a3,0(a4)
    8000180c:	00004717          	auipc	a4,0x4
    80001810:	1cc73703          	ld	a4,460(a4) # 800059d8 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001814:	00073703          	ld	a4,0(a4)
    80001818:	40e686b3          	sub	a3,a3,a4
    8000181c:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001820:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    80001824:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001828:	00000613          	li	a2,0
    8000182c:	00c0006f          	j	80001838 <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001830:	00078613          	mv	a2,a5
        fm = fm->next;
    80001834:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001838:	02078263          	beqz	a5,8000185c <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    8000183c:	0007b703          	ld	a4,0(a5)
    80001840:	fe9768e3          	bltu	a4,s1,80001830 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    80001844:	40970733          	sub	a4,a4,s1
    80001848:	fed774e3          	bgeu	a4,a3,80001830 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    8000184c:	00060513          	mv	a0,a2
            best_fit = fm;
    80001850:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    80001854:	00070693          	mv	a3,a4
    80001858:	fd9ff06f          	j	80001830 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    8000185c:	06090a63          	beqz	s2,800018d0 <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001860:	00f00793          	li	a5,15
    80001864:	02d7e263          	bltu	a5,a3,80001888 <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    80001868:	00050863          	beqz	a0,80001878 <_ZN15MemoryAllocator8memAllocEm+0xa4>
    8000186c:	00893783          	ld	a5,8(s2)
    80001870:	00f53423          	sd	a5,8(a0)
    80001874:	0480006f          	j	800018bc <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    80001878:	00893783          	ld	a5,8(s2)
    8000187c:	00004717          	auipc	a4,0x4
    80001880:	20f73223          	sd	a5,516(a4) # 80005a80 <_ZN15MemoryAllocator6fmHeadE>
    80001884:	0380006f          	j	800018bc <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    80001888:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    8000188c:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    80001890:	06050063          	beqz	a0,800018f0 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    80001894:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    80001898:	00893783          	ld	a5,8(s2)
    8000189c:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    800018a0:	00098593          	mv	a1,s3
    800018a4:	00000097          	auipc	ra,0x0
    800018a8:	ef0080e7          	jalr	-272(ra) # 80001794 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    800018ac:	0089b583          	ld	a1,8(s3)
    800018b0:	00098513          	mv	a0,s3
    800018b4:	00000097          	auipc	ra,0x0
    800018b8:	ee0080e7          	jalr	-288(ra) # 80001794 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    800018bc:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    800018c0:	00003797          	auipc	a5,0x3
    800018c4:	7607b783          	ld	a5,1888(a5) # 80005020 <CONSOLE_STATUS+0x10>
    800018c8:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    800018cc:	01090913          	addi	s2,s2,16
    return alloc;
}
    800018d0:	00090513          	mv	a0,s2
    800018d4:	02813083          	ld	ra,40(sp)
    800018d8:	02013403          	ld	s0,32(sp)
    800018dc:	01813483          	ld	s1,24(sp)
    800018e0:	01013903          	ld	s2,16(sp)
    800018e4:	00813983          	ld	s3,8(sp)
    800018e8:	03010113          	addi	sp,sp,48
    800018ec:	00008067          	ret
        else fmHead = remainder;
    800018f0:	00004797          	auipc	a5,0x4
    800018f4:	1937b823          	sd	s3,400(a5) # 80005a80 <_ZN15MemoryAllocator6fmHeadE>
    800018f8:	fa1ff06f          	j	80001898 <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    800018fc:	00000913          	li	s2,0
    80001900:	fd1ff06f          	j	800018d0 <_ZN15MemoryAllocator8memAllocEm+0xfc>

0000000080001904 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001904:	ff010113          	addi	sp,sp,-16
    80001908:	00113423          	sd	ra,8(sp)
    8000190c:	00813023          	sd	s0,0(sp)
    80001910:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    80001914:	00001537          	lui	a0,0x1
    80001918:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    8000191c:	00000097          	auipc	ra,0x0
    80001920:	e14080e7          	jalr	-492(ra) # 80001730 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001924:	00000097          	auipc	ra,0x0
    80001928:	eb0080e7          	jalr	-336(ra) # 800017d4 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    8000192c:	ff053783          	ld	a5,-16(a0)
    80001930:	00f50533          	add	a0,a0,a5
}
    80001934:	ff050513          	addi	a0,a0,-16
    80001938:	00813083          	ld	ra,8(sp)
    8000193c:	00013403          	ld	s0,0(sp)
    80001940:	01010113          	addi	sp,sp,16
    80001944:	00008067          	ret

0000000080001948 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001948:	0a050e63          	beqz	a0,80001a04 <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    8000194c:	ff853703          	ld	a4,-8(a0)
    80001950:	00003797          	auipc	a5,0x3
    80001954:	6d07b783          	ld	a5,1744(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001958:	0af71a63          	bne	a4,a5,80001a0c <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    8000195c:	fe010113          	addi	sp,sp,-32
    80001960:	00113c23          	sd	ra,24(sp)
    80001964:	00813823          	sd	s0,16(sp)
    80001968:	00913423          	sd	s1,8(sp)
    8000196c:	01213023          	sd	s2,0(sp)
    80001970:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    80001974:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    80001978:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    8000197c:	00004597          	auipc	a1,0x4
    80001980:	1045b583          	ld	a1,260(a1) # 80005a80 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001984:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    80001988:	00058a63          	beqz	a1,8000199c <_ZN15MemoryAllocator7memFreeEPv+0x54>
    8000198c:	0095f863          	bgeu	a1,s1,8000199c <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    80001990:	00058913          	mv	s2,a1
        fm = fm->next;
    80001994:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    80001998:	ff1ff06f          	j	80001988 <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    8000199c:	00f487b3          	add	a5,s1,a5
    800019a0:	00004717          	auipc	a4,0x4
    800019a4:	05873703          	ld	a4,88(a4) # 800059f8 <_GLOBAL_OFFSET_TABLE_+0x28>
    800019a8:	00073703          	ld	a4,0(a4)
    800019ac:	06f76463          	bltu	a4,a5,80001a14 <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    800019b0:	06f5e663          	bltu	a1,a5,80001a1c <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    800019b4:	04090263          	beqz	s2,800019f8 <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    800019b8:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    800019bc:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    800019c0:	00048513          	mv	a0,s1
    800019c4:	00000097          	auipc	ra,0x0
    800019c8:	dd0080e7          	jalr	-560(ra) # 80001794 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    800019cc:	00048593          	mv	a1,s1
    800019d0:	00090513          	mv	a0,s2
    800019d4:	00000097          	auipc	ra,0x0
    800019d8:	dc0080e7          	jalr	-576(ra) # 80001794 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    800019dc:	00000513          	li	a0,0
    800019e0:	01813083          	ld	ra,24(sp)
    800019e4:	01013403          	ld	s0,16(sp)
    800019e8:	00813483          	ld	s1,8(sp)
    800019ec:	00013903          	ld	s2,0(sp)
    800019f0:	02010113          	addi	sp,sp,32
    800019f4:	00008067          	ret
    else fmHead = new_fm;
    800019f8:	00004797          	auipc	a5,0x4
    800019fc:	0897b423          	sd	s1,136(a5) # 80005a80 <_ZN15MemoryAllocator6fmHeadE>
    80001a00:	fbdff06f          	j	800019bc <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    80001a04:	fff00513          	li	a0,-1
    80001a08:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001a0c:	ffe00513          	li	a0,-2
    80001a10:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001a14:	ffd00513          	li	a0,-3
    80001a18:	fc9ff06f          	j	800019e0 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001a1c:	ffd00513          	li	a0,-3
    80001a20:	fc1ff06f          	j	800019e0 <_ZN15MemoryAllocator7memFreeEPv+0x98>

0000000080001a24 <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001a24:	fe010113          	addi	sp,sp,-32
    80001a28:	00113c23          	sd	ra,24(sp)
    80001a2c:	00813823          	sd	s0,16(sp)
    80001a30:	00913423          	sd	s1,8(sp)
    80001a34:	01213023          	sd	s2,0(sp)
    80001a38:	02010413          	addi	s0,sp,32
    80001a3c:	00050493          	mv	s1,a0
    80001a40:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    80001a44:	01800513          	li	a0,24
    80001a48:	00000097          	auipc	ra,0x0
    80001a4c:	ce8080e7          	jalr	-792(ra) # 80001730 <_ZN15MemoryAllocator8blockifyEm>
    80001a50:	00000097          	auipc	ra,0x0
    80001a54:	d84080e7          	jalr	-636(ra) # 800017d4 <_ZN15MemoryAllocator8memAllocEm>
    80001a58:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001a5c:	02050663          	beqz	a0,80001a88 <_ZN10KSemaphore7semOpenEPP4_semj+0x64>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001a60:	01252023          	sw	s2,0(a0)
    s->blockedHead = nullptr;
    80001a64:	00053423          	sd	zero,8(a0)
    s->blockedTail = nullptr;
    80001a68:	00053823          	sd	zero,16(a0)
    return 0;
    80001a6c:	00000513          	li	a0,0
}
    80001a70:	01813083          	ld	ra,24(sp)
    80001a74:	01013403          	ld	s0,16(sp)
    80001a78:	00813483          	ld	s1,8(sp)
    80001a7c:	00013903          	ld	s2,0(sp)
    80001a80:	02010113          	addi	sp,sp,32
    80001a84:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001a88:	fff00513          	li	a0,-1
    80001a8c:	fe5ff06f          	j	80001a70 <_ZN10KSemaphore7semOpenEPP4_semj+0x4c>

0000000080001a90 <_ZN10KSemaphore8semCloseEP4_sem>:

int KSemaphore::semClose(sem_t handle) {
    80001a90:	fe010113          	addi	sp,sp,-32
    80001a94:	00113c23          	sd	ra,24(sp)
    80001a98:	00813823          	sd	s0,16(sp)
    80001a9c:	00913423          	sd	s1,8(sp)
    80001aa0:	02010413          	addi	s0,sp,32
    80001aa4:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001aa8:	00000097          	auipc	ra,0x0
    80001aac:	ea0080e7          	jalr	-352(ra) # 80001948 <_ZN15MemoryAllocator7memFreeEPv>
    80001ab0:	02051263          	bnez	a0,80001ad4 <_ZN10KSemaphore8semCloseEP4_sem+0x44>
    *(uint64*)handle = 0xDEAD;
    80001ab4:	0000e7b7          	lui	a5,0xe
    80001ab8:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80001abc:	00f4b023          	sd	a5,0(s1)
    handle = nullptr;
    return 0;
}
    80001ac0:	01813083          	ld	ra,24(sp)
    80001ac4:	01013403          	ld	s0,16(sp)
    80001ac8:	00813483          	ld	s1,8(sp)
    80001acc:	02010113          	addi	sp,sp,32
    80001ad0:	00008067          	ret
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001ad4:	fff00513          	li	a0,-1
    80001ad8:	fe9ff06f          	j	80001ac0 <_ZN10KSemaphore8semCloseEP4_sem+0x30>

0000000080001adc <_ZN10KSemaphore5blockEv>:
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    80001adc:	ff010113          	addi	sp,sp,-16
    80001ae0:	00113423          	sd	ra,8(sp)
    80001ae4:	00813023          	sd	s0,0(sp)
    80001ae8:	01010413          	addi	s0,sp,16
    KThread::running->blockedWaiting = 1;
    80001aec:	00004797          	auipc	a5,0x4
    80001af0:	f1c7b783          	ld	a5,-228(a5) # 80005a08 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001af4:	0007b783          	ld	a5,0(a5)
    80001af8:	00100713          	li	a4,1
    80001afc:	02e7a823          	sw	a4,48(a5)
    if (blockedHead == nullptr) {
    80001b00:	00853703          	ld	a4,8(a0)
    80001b04:	02070e63          	beqz	a4,80001b40 <_ZN10KSemaphore5blockEv+0x64>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001b08:	01053703          	ld	a4,16(a0)
    80001b0c:	02f73423          	sd	a5,40(a4)
        blockedTail = blockedTail->nextBlocked;
    80001b10:	01053783          	ld	a5,16(a0)
    80001b14:	0287b783          	ld	a5,40(a5)
    80001b18:	00f53823          	sd	a5,16(a0)
    }
    KThread::running = nullptr;
    80001b1c:	00004797          	auipc	a5,0x4
    80001b20:	eec7b783          	ld	a5,-276(a5) # 80005a08 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001b24:	0007b023          	sd	zero,0(a5)
    Scheduler::yield();
    80001b28:	00000097          	auipc	ra,0x0
    80001b2c:	bb0080e7          	jalr	-1104(ra) # 800016d8 <_ZN9Scheduler5yieldEv>
}
    80001b30:	00813083          	ld	ra,8(sp)
    80001b34:	00013403          	ld	s0,0(sp)
    80001b38:	01010113          	addi	sp,sp,16
    80001b3c:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001b40:	00f53423          	sd	a5,8(a0)
    80001b44:	00f53823          	sd	a5,16(a0)
    80001b48:	fd5ff06f          	j	80001b1c <_ZN10KSemaphore5blockEv+0x40>

0000000080001b4c <_ZN10KSemaphore4waitEv>:
    if (val <= 0) block();
    80001b4c:	00052783          	lw	a5,0(a0)
    80001b50:	00f05a63          	blez	a5,80001b64 <_ZN10KSemaphore4waitEv+0x18>
    else val--;
    80001b54:	fff7879b          	addiw	a5,a5,-1
    80001b58:	00f52023          	sw	a5,0(a0)
}
    80001b5c:	00000513          	li	a0,0
    80001b60:	00008067          	ret
int KSemaphore::wait() {
    80001b64:	ff010113          	addi	sp,sp,-16
    80001b68:	00113423          	sd	ra,8(sp)
    80001b6c:	00813023          	sd	s0,0(sp)
    80001b70:	01010413          	addi	s0,sp,16
    if (val <= 0) block();
    80001b74:	00000097          	auipc	ra,0x0
    80001b78:	f68080e7          	jalr	-152(ra) # 80001adc <_ZN10KSemaphore5blockEv>
}
    80001b7c:	00000513          	li	a0,0
    80001b80:	00813083          	ld	ra,8(sp)
    80001b84:	00013403          	ld	s0,0(sp)
    80001b88:	01010113          	addi	sp,sp,16
    80001b8c:	00008067          	ret

0000000080001b90 <_ZN10KSemaphore5waitNEj>:
    KThread::running->blockedWaiting = n;
    80001b90:	00004797          	auipc	a5,0x4
    80001b94:	e787b783          	ld	a5,-392(a5) # 80005a08 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001b98:	0007b783          	ld	a5,0(a5)
    80001b9c:	02b7a823          	sw	a1,48(a5)
    if (val < (int)n) block();
    80001ba0:	00052783          	lw	a5,0(a0)
    80001ba4:	0005871b          	sext.w	a4,a1
    80001ba8:	00e7ca63          	blt	a5,a4,80001bbc <_ZN10KSemaphore5waitNEj+0x2c>
    else val -= n;
    80001bac:	40b785bb          	subw	a1,a5,a1
    80001bb0:	00b52023          	sw	a1,0(a0)
}
    80001bb4:	00000513          	li	a0,0
    80001bb8:	00008067          	ret
int KSemaphore::waitN(unsigned n) {
    80001bbc:	ff010113          	addi	sp,sp,-16
    80001bc0:	00113423          	sd	ra,8(sp)
    80001bc4:	00813023          	sd	s0,0(sp)
    80001bc8:	01010413          	addi	s0,sp,16
    if (val < (int)n) block();
    80001bcc:	00000097          	auipc	ra,0x0
    80001bd0:	f10080e7          	jalr	-240(ra) # 80001adc <_ZN10KSemaphore5blockEv>
}
    80001bd4:	00000513          	li	a0,0
    80001bd8:	00813083          	ld	ra,8(sp)
    80001bdc:	00013403          	ld	s0,0(sp)
    80001be0:	01010113          	addi	sp,sp,16
    80001be4:	00008067          	ret

0000000080001be8 <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    80001be8:	fd010113          	addi	sp,sp,-48
    80001bec:	02113423          	sd	ra,40(sp)
    80001bf0:	02813023          	sd	s0,32(sp)
    80001bf4:	00913c23          	sd	s1,24(sp)
    80001bf8:	01213823          	sd	s2,16(sp)
    80001bfc:	01313423          	sd	s3,8(sp)
    80001c00:	03010413          	addi	s0,sp,48
    80001c04:	00050913          	mv	s2,a0
    KThread* tek = blockedHead;
    80001c08:	00853483          	ld	s1,8(a0)
    KThread* ptek = nullptr;
    80001c0c:	00000993          	li	s3,0
    80001c10:	0340006f          	j	80001c44 <_ZN10KSemaphore7unblockEv+0x5c>
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
    80001c14:	40e787bb          	subw	a5,a5,a4
    80001c18:	00f92023          	sw	a5,0(s2)
            Scheduler::put(tek);
    80001c1c:	00048513          	mv	a0,s1
    80001c20:	00000097          	auipc	ra,0x0
    80001c24:	a34080e7          	jalr	-1484(ra) # 80001654 <_ZN9Scheduler3putEP7KThread>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001c28:	04098063          	beqz	s3,80001c68 <_ZN10KSemaphore7unblockEv+0x80>
            else ptek->nextBlocked = tek->nextBlocked;
    80001c2c:	0284b783          	ld	a5,40(s1)
    80001c30:	02f9b423          	sd	a5,40(s3)
            KThread* t = tek;
            tek = tek->nextBlocked;
    80001c34:	0284b783          	ld	a5,40(s1)
            t->nextBlocked = nullptr;
    80001c38:	0204b423          	sd	zero,40(s1)
            t->blockedWaiting = 0;
    80001c3c:	0204a823          	sw	zero,48(s1)
            tek = tek->nextBlocked;
    80001c40:	00078493          	mv	s1,a5
    while (tek && val > 0) {
    80001c44:	02048863          	beqz	s1,80001c74 <_ZN10KSemaphore7unblockEv+0x8c>
    80001c48:	00092783          	lw	a5,0(s2)
    80001c4c:	02f05463          	blez	a5,80001c74 <_ZN10KSemaphore7unblockEv+0x8c>
        if ((int)tek->blockedWaiting <= val) {
    80001c50:	0304a703          	lw	a4,48(s1)
    80001c54:	0007069b          	sext.w	a3,a4
    80001c58:	fad7dee3          	bge	a5,a3,80001c14 <_ZN10KSemaphore7unblockEv+0x2c>
        }
        else {
            ptek = tek;
    80001c5c:	00048993          	mv	s3,s1
            tek = tek->nextBlocked;
    80001c60:	0284b483          	ld	s1,40(s1)
    80001c64:	fe1ff06f          	j	80001c44 <_ZN10KSemaphore7unblockEv+0x5c>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001c68:	0284b783          	ld	a5,40(s1)
    80001c6c:	00f93423          	sd	a5,8(s2)
    80001c70:	fc5ff06f          	j	80001c34 <_ZN10KSemaphore7unblockEv+0x4c>
        }
    }
}
    80001c74:	02813083          	ld	ra,40(sp)
    80001c78:	02013403          	ld	s0,32(sp)
    80001c7c:	01813483          	ld	s1,24(sp)
    80001c80:	01013903          	ld	s2,16(sp)
    80001c84:	00813983          	ld	s3,8(sp)
    80001c88:	03010113          	addi	sp,sp,48
    80001c8c:	00008067          	ret

0000000080001c90 <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80001c90:	ff010113          	addi	sp,sp,-16
    80001c94:	00113423          	sd	ra,8(sp)
    80001c98:	00813023          	sd	s0,0(sp)
    80001c9c:	01010413          	addi	s0,sp,16
    val++;
    80001ca0:	00052703          	lw	a4,0(a0)
    80001ca4:	0017071b          	addiw	a4,a4,1
    80001ca8:	00e52023          	sw	a4,0(a0)
    unblock();
    80001cac:	00000097          	auipc	ra,0x0
    80001cb0:	f3c080e7          	jalr	-196(ra) # 80001be8 <_ZN10KSemaphore7unblockEv>
}
    80001cb4:	00000513          	li	a0,0
    80001cb8:	00813083          	ld	ra,8(sp)
    80001cbc:	00013403          	ld	s0,0(sp)
    80001cc0:	01010113          	addi	sp,sp,16
    80001cc4:	00008067          	ret

0000000080001cc8 <_ZN10KSemaphore7signalNEj>:
int KSemaphore::signalN(unsigned n) {
    80001cc8:	ff010113          	addi	sp,sp,-16
    80001ccc:	00113423          	sd	ra,8(sp)
    80001cd0:	00813023          	sd	s0,0(sp)
    80001cd4:	01010413          	addi	s0,sp,16
    val += n;
    80001cd8:	00052703          	lw	a4,0(a0)
    80001cdc:	00b7073b          	addw	a4,a4,a1
    80001ce0:	00e52023          	sw	a4,0(a0)
    unblock();
    80001ce4:	00000097          	auipc	ra,0x0
    80001ce8:	f04080e7          	jalr	-252(ra) # 80001be8 <_ZN10KSemaphore7unblockEv>
}
    80001cec:	00000513          	li	a0,0
    80001cf0:	00813083          	ld	ra,8(sp)
    80001cf4:	00013403          	ld	s0,0(sp)
    80001cf8:	01010113          	addi	sp,sp,16
    80001cfc:	00008067          	ret

0000000080001d00 <_Z1aPv>:
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    80001d00:	fe010113          	addi	sp,sp,-32
    80001d04:	00113c23          	sd	ra,24(sp)
    80001d08:	00813823          	sd	s0,16(sp)
    80001d0c:	00913423          	sd	s1,8(sp)
    80001d10:	01213023          	sd	s2,0(sp)
    80001d14:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    80001d18:	00000913          	li	s2,0
    80001d1c:	00400793          	li	a5,4
    80001d20:	0727ce63          	blt	a5,s2,80001d9c <_Z1aPv+0x9c>
        sem_wait(zReady);
    80001d24:	00004497          	auipc	s1,0x4
    80001d28:	d6448493          	addi	s1,s1,-668 # 80005a88 <_ZL6zReady>
    80001d2c:	0004b503          	ld	a0,0(s1)
    80001d30:	fffff097          	auipc	ra,0xfffff
    80001d34:	660080e7          	jalr	1632(ra) # 80001390 <sem_wait>
        sem_wait(mutex);
    80001d38:	0084b503          	ld	a0,8(s1)
    80001d3c:	fffff097          	auipc	ra,0xfffff
    80001d40:	654080e7          	jalr	1620(ra) # 80001390 <sem_wait>
        x = i;
    80001d44:	0124a823          	sw	s2,16(s1)
        y = 10;
    80001d48:	00a00793          	li	a5,10
    80001d4c:	00f4aa23          	sw	a5,20(s1)
        __putc('x');
    80001d50:	07800513          	li	a0,120
    80001d54:	00002097          	auipc	ra,0x2
    80001d58:	748080e7          	jalr	1864(ra) # 8000449c <__putc>
        __putc(x+48);
    80001d5c:	0104a503          	lw	a0,16(s1)
    80001d60:	0305051b          	addiw	a0,a0,48
    80001d64:	0ff57513          	andi	a0,a0,255
    80001d68:	00002097          	auipc	ra,0x2
    80001d6c:	734080e7          	jalr	1844(ra) # 8000449c <__putc>
        __putc('\n');
    80001d70:	00a00513          	li	a0,10
    80001d74:	00002097          	auipc	ra,0x2
    80001d78:	728080e7          	jalr	1832(ra) # 8000449c <__putc>
        sem_signal(mutex);
    80001d7c:	0084b503          	ld	a0,8(s1)
    80001d80:	fffff097          	auipc	ra,0xfffff
    80001d84:	65c080e7          	jalr	1628(ra) # 800013dc <sem_signal>
        sem_signal(xyReady);
    80001d88:	0184b503          	ld	a0,24(s1)
    80001d8c:	fffff097          	auipc	ra,0xfffff
    80001d90:	650080e7          	jalr	1616(ra) # 800013dc <sem_signal>
    for (int i = 0; i < 5; i++) {
    80001d94:	0019091b          	addiw	s2,s2,1
    80001d98:	f85ff06f          	j	80001d1c <_Z1aPv+0x1c>
    }
    sem_signal(finished);
    80001d9c:	00004517          	auipc	a0,0x4
    80001da0:	d0c53503          	ld	a0,-756(a0) # 80005aa8 <_ZL8finished>
    80001da4:	fffff097          	auipc	ra,0xfffff
    80001da8:	638080e7          	jalr	1592(ra) # 800013dc <sem_signal>
}
    80001dac:	01813083          	ld	ra,24(sp)
    80001db0:	01013403          	ld	s0,16(sp)
    80001db4:	00813483          	ld	s1,8(sp)
    80001db8:	00013903          	ld	s2,0(sp)
    80001dbc:	02010113          	addi	sp,sp,32
    80001dc0:	00008067          	ret

0000000080001dc4 <_Z1bPv>:

void b(void*) {
    80001dc4:	fe010113          	addi	sp,sp,-32
    80001dc8:	00113c23          	sd	ra,24(sp)
    80001dcc:	00813823          	sd	s0,16(sp)
    80001dd0:	00913423          	sd	s1,8(sp)
    80001dd4:	01213023          	sd	s2,0(sp)
    80001dd8:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    80001ddc:	00000913          	li	s2,0
    80001de0:	0440006f          	j	80001e24 <_Z1bPv+0x60>
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
    80001de4:	0305051b          	addiw	a0,a0,48
    80001de8:	0ff57513          	andi	a0,a0,255
    80001dec:	00002097          	auipc	ra,0x2
    80001df0:	6b0080e7          	jalr	1712(ra) # 8000449c <__putc>
        __putc('\n');
    80001df4:	00a00513          	li	a0,10
    80001df8:	00002097          	auipc	ra,0x2
    80001dfc:	6a4080e7          	jalr	1700(ra) # 8000449c <__putc>
        sem_signal(mutex);
    80001e00:	00004497          	auipc	s1,0x4
    80001e04:	c8848493          	addi	s1,s1,-888 # 80005a88 <_ZL6zReady>
    80001e08:	0084b503          	ld	a0,8(s1)
    80001e0c:	fffff097          	auipc	ra,0xfffff
    80001e10:	5d0080e7          	jalr	1488(ra) # 800013dc <sem_signal>
        sem_signal(zReady);
    80001e14:	0004b503          	ld	a0,0(s1)
    80001e18:	fffff097          	auipc	ra,0xfffff
    80001e1c:	5c4080e7          	jalr	1476(ra) # 800013dc <sem_signal>
    for (int i = 0; i < 5; i++) {
    80001e20:	0019091b          	addiw	s2,s2,1
    80001e24:	00400793          	li	a5,4
    80001e28:	0927c263          	blt	a5,s2,80001eac <_Z1bPv+0xe8>
        sem_wait(xyReady);
    80001e2c:	00004497          	auipc	s1,0x4
    80001e30:	c5c48493          	addi	s1,s1,-932 # 80005a88 <_ZL6zReady>
    80001e34:	0184b503          	ld	a0,24(s1)
    80001e38:	fffff097          	auipc	ra,0xfffff
    80001e3c:	558080e7          	jalr	1368(ra) # 80001390 <sem_wait>
        sem_wait(mutex);
    80001e40:	0084b503          	ld	a0,8(s1)
    80001e44:	fffff097          	auipc	ra,0xfffff
    80001e48:	54c080e7          	jalr	1356(ra) # 80001390 <sem_wait>
        z = x + y;
    80001e4c:	0104a783          	lw	a5,16(s1)
    80001e50:	0144a703          	lw	a4,20(s1)
    80001e54:	00e787bb          	addw	a5,a5,a4
    80001e58:	02f4a423          	sw	a5,40(s1)
        __putc('z');
    80001e5c:	07a00513          	li	a0,122
    80001e60:	00002097          	auipc	ra,0x2
    80001e64:	63c080e7          	jalr	1596(ra) # 8000449c <__putc>
        if (z >= 10) {
    80001e68:	0284a503          	lw	a0,40(s1)
    80001e6c:	00900793          	li	a5,9
    80001e70:	f6a7dae3          	bge	a5,a0,80001de4 <_Z1bPv+0x20>
            __putc(z/10+48);
    80001e74:	00a00493          	li	s1,10
    80001e78:	0295453b          	divw	a0,a0,s1
    80001e7c:	0305051b          	addiw	a0,a0,48
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00002097          	auipc	ra,0x2
    80001e88:	618080e7          	jalr	1560(ra) # 8000449c <__putc>
            __putc(z%10+48);
    80001e8c:	00004517          	auipc	a0,0x4
    80001e90:	c2452503          	lw	a0,-988(a0) # 80005ab0 <_ZL1z>
    80001e94:	0295653b          	remw	a0,a0,s1
    80001e98:	0305051b          	addiw	a0,a0,48
    80001e9c:	0ff57513          	andi	a0,a0,255
    80001ea0:	00002097          	auipc	ra,0x2
    80001ea4:	5fc080e7          	jalr	1532(ra) # 8000449c <__putc>
    80001ea8:	f4dff06f          	j	80001df4 <_Z1bPv+0x30>
    }
    sem_signal(finished);
    80001eac:	00004517          	auipc	a0,0x4
    80001eb0:	bfc53503          	ld	a0,-1028(a0) # 80005aa8 <_ZL8finished>
    80001eb4:	fffff097          	auipc	ra,0xfffff
    80001eb8:	528080e7          	jalr	1320(ra) # 800013dc <sem_signal>
}
    80001ebc:	01813083          	ld	ra,24(sp)
    80001ec0:	01013403          	ld	s0,16(sp)
    80001ec4:	00813483          	ld	s1,8(sp)
    80001ec8:	00013903          	ld	s2,0(sp)
    80001ecc:	02010113          	addi	sp,sp,32
    80001ed0:	00008067          	ret

0000000080001ed4 <userMain>:

extern "C" void userMain() {
    80001ed4:	fd010113          	addi	sp,sp,-48
    80001ed8:	02113423          	sd	ra,40(sp)
    80001edc:	02813023          	sd	s0,32(sp)
    80001ee0:	00913c23          	sd	s1,24(sp)
    80001ee4:	03010413          	addi	s0,sp,48
    sem_open(&mutex, 1);
    80001ee8:	00004497          	auipc	s1,0x4
    80001eec:	ba048493          	addi	s1,s1,-1120 # 80005a88 <_ZL6zReady>
    80001ef0:	00100593          	li	a1,1
    80001ef4:	00004517          	auipc	a0,0x4
    80001ef8:	b9c50513          	addi	a0,a0,-1124 # 80005a90 <_ZL5mutex>
    80001efc:	fffff097          	auipc	ra,0xfffff
    80001f00:	3f8080e7          	jalr	1016(ra) # 800012f4 <sem_open>
    sem_open(&xyReady, 0);
    80001f04:	00000593          	li	a1,0
    80001f08:	00004517          	auipc	a0,0x4
    80001f0c:	b9850513          	addi	a0,a0,-1128 # 80005aa0 <_ZL7xyReady>
    80001f10:	fffff097          	auipc	ra,0xfffff
    80001f14:	3e4080e7          	jalr	996(ra) # 800012f4 <sem_open>
    sem_open(&zReady, 1);
    80001f18:	00100593          	li	a1,1
    80001f1c:	00048513          	mv	a0,s1
    80001f20:	fffff097          	auipc	ra,0xfffff
    80001f24:	3d4080e7          	jalr	980(ra) # 800012f4 <sem_open>
    sem_open(&finished, 0);
    80001f28:	00000593          	li	a1,0
    80001f2c:	00004517          	auipc	a0,0x4
    80001f30:	b7c50513          	addi	a0,a0,-1156 # 80005aa8 <_ZL8finished>
    80001f34:	fffff097          	auipc	ra,0xfffff
    80001f38:	3c0080e7          	jalr	960(ra) # 800012f4 <sem_open>

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    80001f3c:	00000613          	li	a2,0
    80001f40:	00000597          	auipc	a1,0x0
    80001f44:	dc058593          	addi	a1,a1,-576 # 80001d00 <_Z1aPv>
    80001f48:	fd840513          	addi	a0,s0,-40
    80001f4c:	fffff097          	auipc	ra,0xfffff
    80001f50:	29c080e7          	jalr	668(ra) # 800011e8 <thread_create>
    thread_create(&t2, &b, 0);
    80001f54:	00000613          	li	a2,0
    80001f58:	00000597          	auipc	a1,0x0
    80001f5c:	e6c58593          	addi	a1,a1,-404 # 80001dc4 <_Z1bPv>
    80001f60:	fd040513          	addi	a0,s0,-48
    80001f64:	fffff097          	auipc	ra,0xfffff
    80001f68:	284080e7          	jalr	644(ra) # 800011e8 <thread_create>

    sem_wait_n(finished, 2);
    80001f6c:	00200593          	li	a1,2
    80001f70:	0204b503          	ld	a0,32(s1)
    80001f74:	fffff097          	auipc	ra,0xfffff
    80001f78:	4b4080e7          	jalr	1204(ra) # 80001428 <sem_wait_n>
    __putc('f');
    80001f7c:	06600513          	li	a0,102
    80001f80:	00002097          	auipc	ra,0x2
    80001f84:	51c080e7          	jalr	1308(ra) # 8000449c <__putc>
    __putc('i');
    80001f88:	06900513          	li	a0,105
    80001f8c:	00002097          	auipc	ra,0x2
    80001f90:	510080e7          	jalr	1296(ra) # 8000449c <__putc>
    __putc('n');
    80001f94:	06e00513          	li	a0,110
    80001f98:	00002097          	auipc	ra,0x2
    80001f9c:	504080e7          	jalr	1284(ra) # 8000449c <__putc>
    __putc('\n');
    80001fa0:	00a00513          	li	a0,10
    80001fa4:	00002097          	auipc	ra,0x2
    80001fa8:	4f8080e7          	jalr	1272(ra) # 8000449c <__putc>

    sem_close(mutex);
    80001fac:	0084b503          	ld	a0,8(s1)
    80001fb0:	fffff097          	auipc	ra,0xfffff
    80001fb4:	394080e7          	jalr	916(ra) # 80001344 <sem_close>
    sem_close(xyReady);
    80001fb8:	0184b503          	ld	a0,24(s1)
    80001fbc:	fffff097          	auipc	ra,0xfffff
    80001fc0:	388080e7          	jalr	904(ra) # 80001344 <sem_close>
    sem_close(zReady);
    80001fc4:	0004b503          	ld	a0,0(s1)
    80001fc8:	fffff097          	auipc	ra,0xfffff
    80001fcc:	37c080e7          	jalr	892(ra) # 80001344 <sem_close>
}
    80001fd0:	02813083          	ld	ra,40(sp)
    80001fd4:	02013403          	ld	s0,32(sp)
    80001fd8:	01813483          	ld	s1,24(sp)
    80001fdc:	03010113          	addi	sp,sp,48
    80001fe0:	00008067          	ret

0000000080001fe4 <user_entry>:
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    80001fe4:	ff010113          	addi	sp,sp,-16
    80001fe8:	00113423          	sd	ra,8(sp)
    80001fec:	00813023          	sd	s0,0(sp)
    80001ff0:	01010413          	addi	s0,sp,16
    __putc('h');
    80001ff4:	06800513          	li	a0,104
    80001ff8:	00002097          	auipc	ra,0x2
    80001ffc:	4a4080e7          	jalr	1188(ra) # 8000449c <__putc>
    __putc('i');
    80002000:	06900513          	li	a0,105
    80002004:	00002097          	auipc	ra,0x2
    80002008:	498080e7          	jalr	1176(ra) # 8000449c <__putc>
    __putc('\n');
    8000200c:	00a00513          	li	a0,10
    80002010:	00002097          	auipc	ra,0x2
    80002014:	48c080e7          	jalr	1164(ra) # 8000449c <__putc>

    userMain();
    80002018:	00000097          	auipc	ra,0x0
    8000201c:	ebc080e7          	jalr	-324(ra) # 80001ed4 <userMain>
}
    80002020:	00813083          	ld	ra,8(sp)
    80002024:	00013403          	ld	s0,0(sp)
    80002028:	01010113          	addi	sp,sp,16
    8000202c:	00008067          	ret

0000000080002030 <main>:

extern "C" void main() {
    80002030:	fd010113          	addi	sp,sp,-48
    80002034:	02113423          	sd	ra,40(sp)
    80002038:	02813023          	sd	s0,32(sp)
    8000203c:	00913c23          	sd	s1,24(sp)
    80002040:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    80002044:	fffff097          	auipc	ra,0xfffff
    80002048:	70c080e7          	jalr	1804(ra) # 80001750 <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    8000204c:	00004297          	auipc	t0,0x4
    80002050:	9a42b283          	ld	t0,-1628(t0) # 800059f0 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    80002054:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    80002058:	00000097          	auipc	ra,0x0
    8000205c:	8ac080e7          	jalr	-1876(ra) # 80001904 <_ZN15MemoryAllocator13allocateStackEv>
    80002060:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    80002064:	00048693          	mv	a3,s1
    80002068:	00000613          	li	a2,0
    8000206c:	00000597          	auipc	a1,0x0
    80002070:	f7858593          	addi	a1,a1,-136 # 80001fe4 <user_entry>
    80002074:	fd840513          	addi	a0,s0,-40
    80002078:	fffff097          	auipc	ra,0xfffff
    8000207c:	500080e7          	jalr	1280(ra) # 80001578 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002080:	fe0512e3          	bnez	a0,80002064 <main+0x34>

    // poziv za promenu konteksta
    thread_dispatch();
    80002084:	fffff097          	auipc	ra,0xfffff
    80002088:	228080e7          	jalr	552(ra) # 800012ac <thread_dispatch>
    8000208c:	02813083          	ld	ra,40(sp)
    80002090:	02013403          	ld	s0,32(sp)
    80002094:	01813483          	ld	s1,24(sp)
    80002098:	03010113          	addi	sp,sp,48
    8000209c:	00008067          	ret

00000000800020a0 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    800020a0:	ff010113          	addi	sp,sp,-16
    800020a4:	00813423          	sd	s0,8(sp)
    800020a8:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    800020ac:	00004797          	auipc	a5,0x4
    800020b0:	95c7b783          	ld	a5,-1700(a5) # 80005a08 <_GLOBAL_OFFSET_TABLE_+0x38>
    800020b4:	0007b783          	ld	a5,0(a5)
    800020b8:	00078a63          	beqz	a5,800020cc <get_sp+0x2c>

class KThread {
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    uint64 getSp() { return sp; }
    800020bc:	0007b503          	ld	a0,0(a5)
    else return Scheduler::bootSp;
}
    800020c0:	00813403          	ld	s0,8(sp)
    800020c4:	01010113          	addi	sp,sp,16
    800020c8:	00008067          	ret
    else return Scheduler::bootSp;
    800020cc:	00004797          	auipc	a5,0x4
    800020d0:	9147b783          	ld	a5,-1772(a5) # 800059e0 <_GLOBAL_OFFSET_TABLE_+0x10>
    800020d4:	0007b503          	ld	a0,0(a5)
    800020d8:	fe9ff06f          	j	800020c0 <get_sp+0x20>

00000000800020dc <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    800020dc:	ff010113          	addi	sp,sp,-16
    800020e0:	00813423          	sd	s0,8(sp)
    800020e4:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    800020e8:	00004797          	auipc	a5,0x4
    800020ec:	9207b783          	ld	a5,-1760(a5) # 80005a08 <_GLOBAL_OFFSET_TABLE_+0x38>
    800020f0:	0007b783          	ld	a5,0(a5)
    800020f4:	00078a63          	beqz	a5,80002108 <set_sp+0x2c>
    void setSp(uint64 new_sp) { sp = new_sp; }
    800020f8:	00a7b023          	sd	a0,0(a5)
    else Scheduler::bootSp = new_sp;
}
    800020fc:	00813403          	ld	s0,8(sp)
    80002100:	01010113          	addi	sp,sp,16
    80002104:	00008067          	ret
    else Scheduler::bootSp = new_sp;
    80002108:	00004797          	auipc	a5,0x4
    8000210c:	8d87b783          	ld	a5,-1832(a5) # 800059e0 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002110:	00a7b023          	sd	a0,0(a5)
}
    80002114:	fe9ff06f          	j	800020fc <set_sp+0x20>

0000000080002118 <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    80002118:	fe010113          	addi	sp,sp,-32
    8000211c:	00113c23          	sd	ra,24(sp)
    80002120:	00813823          	sd	s0,16(sp)
    80002124:	00913423          	sd	s1,8(sp)
    80002128:	01213023          	sd	s2,0(sp)
    8000212c:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80002130:	00053783          	ld	a5,0(a0)
    80002134:	fff00493          	li	s1,-1
    80002138:	0014d493          	srli	s1,s1,0x1
    8000213c:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    80002140:	2207c463          	bltz	a5,80002368 <trap_dispatch+0x250>
    80002144:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    80002148:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    8000214c:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    80002150:	00000097          	auipc	ra,0x0
    80002154:	f50080e7          	jalr	-176(ra) # 800020a0 <get_sp>
    80002158:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    8000215c:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    80002160:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    80002164:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    80002168:	00700793          	li	a5,7
    8000216c:	00f48c63          	beq	s1,a5,80002184 <trap_dispatch+0x6c>
    80002170:	0297e263          	bltu	a5,s1,80002194 <trap_dispatch+0x7c>
    80002174:	00200793          	li	a5,2
    80002178:	1cf48863          	beq	s1,a5,80002348 <trap_dispatch+0x230>
    8000217c:	00500793          	li	a5,5
    80002180:	1cf49c63          	bne	s1,a5,80002358 <trap_dispatch+0x240>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80002184:	06e00513          	li	a0,110
    80002188:	00002097          	auipc	ra,0x2
    8000218c:	314080e7          	jalr	788(ra) # 8000449c <__putc>
                break;
    80002190:	1e80006f          	j	80002378 <trap_dispatch+0x260>
        switch (cause) {
    80002194:	ff848493          	addi	s1,s1,-8
    80002198:	00100793          	li	a5,1
    8000219c:	1a97ee63          	bltu	a5,s1,80002358 <trap_dispatch+0x240>
                switch (tf->a0) {
    800021a0:	00893783          	ld	a5,8(s2)
    800021a4:	02600713          	li	a4,38
    800021a8:	1cf76863          	bltu	a4,a5,80002378 <trap_dispatch+0x260>
    800021ac:	00279793          	slli	a5,a5,0x2
    800021b0:	00003717          	auipc	a4,0x3
    800021b4:	e7870713          	addi	a4,a4,-392 # 80005028 <CONSOLE_STATUS+0x18>
    800021b8:	00e787b3          	add	a5,a5,a4
    800021bc:	0007a783          	lw	a5,0(a5)
    800021c0:	00e787b3          	add	a5,a5,a4
    800021c4:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    800021c8:	01093503          	ld	a0,16(s2)
    800021cc:	fffff097          	auipc	ra,0xfffff
    800021d0:	608080e7          	jalr	1544(ra) # 800017d4 <_ZN15MemoryAllocator8memAllocEm>
    800021d4:	00a93423          	sd	a0,8(s2)
                        break;
    800021d8:	1a00006f          	j	80002378 <trap_dispatch+0x260>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    800021dc:	01093503          	ld	a0,16(s2)
    800021e0:	fffff097          	auipc	ra,0xfffff
    800021e4:	768080e7          	jalr	1896(ra) # 80001948 <_ZN15MemoryAllocator7memFreeEPv>
    800021e8:	00a93423          	sd	a0,8(s2)
                        break;
    800021ec:	18c0006f          	j	80002378 <trap_dispatch+0x260>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, (void*)tf->a4);
    800021f0:	02893683          	ld	a3,40(s2)
    800021f4:	02093603          	ld	a2,32(s2)
    800021f8:	01893583          	ld	a1,24(s2)
    800021fc:	01093503          	ld	a0,16(s2)
    80002200:	fffff097          	auipc	ra,0xfffff
    80002204:	378080e7          	jalr	888(ra) # 80001578 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002208:	00a93423          	sd	a0,8(s2)
                        break;
    8000220c:	16c0006f          	j	80002378 <trap_dispatch+0x260>
                        tf->a0 = KThread::threadExit();
    80002210:	fffff097          	auipc	ra,0xfffff
    80002214:	2ec080e7          	jalr	748(ra) # 800014fc <_ZN7KThread10threadExitEv>
    80002218:	00a93423          	sd	a0,8(s2)
                        break;
    8000221c:	15c0006f          	j	80002378 <trap_dispatch+0x260>
                        Scheduler::yield();
    80002220:	fffff097          	auipc	ra,0xfffff
    80002224:	4b8080e7          	jalr	1208(ra) # 800016d8 <_ZN9Scheduler5yieldEv>
                        break;
    80002228:	1500006f          	j	80002378 <trap_dispatch+0x260>
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
    8000222c:	01892583          	lw	a1,24(s2)
    80002230:	01093503          	ld	a0,16(s2)
    80002234:	fffff097          	auipc	ra,0xfffff
    80002238:	7f0080e7          	jalr	2032(ra) # 80001a24 <_ZN10KSemaphore7semOpenEPP4_semj>
    8000223c:	00a93423          	sd	a0,8(s2)
                        break;
    80002240:	1380006f          	j	80002378 <trap_dispatch+0x260>
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
    80002244:	01093503          	ld	a0,16(s2)
    80002248:	00000097          	auipc	ra,0x0
    8000224c:	848080e7          	jalr	-1976(ra) # 80001a90 <_ZN10KSemaphore8semCloseEP4_sem>
    80002250:	00a93423          	sd	a0,8(s2)
                        break;
    80002254:	1240006f          	j	80002378 <trap_dispatch+0x260>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002258:	01093483          	ld	s1,16(s2)
    8000225c:	0004b703          	ld	a4,0(s1)
    80002260:	0000e7b7          	lui	a5,0xe
    80002264:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002268:	00f71863          	bne	a4,a5,80002278 <trap_dispatch+0x160>
    8000226c:	fff00793          	li	a5,-1
    80002270:	00f93423          	sd	a5,8(s2)
    80002274:	1040006f          	j	80002378 <trap_dispatch+0x260>
                            tf->a0 = sem->wait();
    80002278:	00048513          	mv	a0,s1
    8000227c:	00000097          	auipc	ra,0x0
    80002280:	8d0080e7          	jalr	-1840(ra) # 80001b4c <_ZN10KSemaphore4waitEv>
    80002284:	00a93423          	sd	a0,8(s2)
                            tf->a7 = sem->val;
    80002288:	0004a783          	lw	a5,0(s1)
    8000228c:	04f93023          	sd	a5,64(s2)
                            tf->a7 = sem->val;
    80002290:	0004a783          	lw	a5,0(s1)
    80002294:	04f93023          	sd	a5,64(s2)
    80002298:	0e00006f          	j	80002378 <trap_dispatch+0x260>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    8000229c:	01093483          	ld	s1,16(s2)
    800022a0:	0004b703          	ld	a4,0(s1)
    800022a4:	0000e7b7          	lui	a5,0xe
    800022a8:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800022ac:	00f71863          	bne	a4,a5,800022bc <trap_dispatch+0x1a4>
    800022b0:	fff00793          	li	a5,-1
    800022b4:	00f93423          	sd	a5,8(s2)
    800022b8:	0c00006f          	j	80002378 <trap_dispatch+0x260>
                            tf->a0 = sem->signal();
    800022bc:	00048513          	mv	a0,s1
    800022c0:	00000097          	auipc	ra,0x0
    800022c4:	9d0080e7          	jalr	-1584(ra) # 80001c90 <_ZN10KSemaphore6signalEv>
    800022c8:	00a93423          	sd	a0,8(s2)
                            tf->a7 = sem->val;
    800022cc:	0004a783          	lw	a5,0(s1)
    800022d0:	04f93023          	sd	a5,64(s2)
                            tf->a7 = sem->val;
    800022d4:	0004a783          	lw	a5,0(s1)
    800022d8:	04f93023          	sd	a5,64(s2)
    800022dc:	09c0006f          	j	80002378 <trap_dispatch+0x260>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800022e0:	01093503          	ld	a0,16(s2)
    800022e4:	00053703          	ld	a4,0(a0)
    800022e8:	0000e7b7          	lui	a5,0xe
    800022ec:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800022f0:	00f71863          	bne	a4,a5,80002300 <trap_dispatch+0x1e8>
    800022f4:	fff00793          	li	a5,-1
    800022f8:	00f93423          	sd	a5,8(s2)
    800022fc:	07c0006f          	j	80002378 <trap_dispatch+0x260>
                            tf->a0 = sem->waitN(tf->a2);
    80002300:	01892583          	lw	a1,24(s2)
    80002304:	00000097          	auipc	ra,0x0
    80002308:	88c080e7          	jalr	-1908(ra) # 80001b90 <_ZN10KSemaphore5waitNEj>
    8000230c:	00a93423          	sd	a0,8(s2)
    80002310:	0680006f          	j	80002378 <trap_dispatch+0x260>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002314:	01093503          	ld	a0,16(s2)
    80002318:	00053703          	ld	a4,0(a0)
    8000231c:	0000e7b7          	lui	a5,0xe
    80002320:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002324:	00f71863          	bne	a4,a5,80002334 <trap_dispatch+0x21c>
    80002328:	fff00793          	li	a5,-1
    8000232c:	00f93423          	sd	a5,8(s2)
    80002330:	0480006f          	j	80002378 <trap_dispatch+0x260>
                            tf->a0 = sem->signalN(tf->a2);
    80002334:	01892583          	lw	a1,24(s2)
    80002338:	00000097          	auipc	ra,0x0
    8000233c:	990080e7          	jalr	-1648(ra) # 80001cc8 <_ZN10KSemaphore7signalNEj>
    80002340:	00a93423          	sd	a0,8(s2)
    80002344:	0340006f          	j	80002378 <trap_dispatch+0x260>
                __putc('f');
    80002348:	06600513          	li	a0,102
    8000234c:	00002097          	auipc	ra,0x2
    80002350:	150080e7          	jalr	336(ra) # 8000449c <__putc>
                break;
    80002354:	0240006f          	j	80002378 <trap_dispatch+0x260>
            default:
                __putc('d');
    80002358:	06400513          	li	a0,100
    8000235c:	00002097          	auipc	ra,0x2
    80002360:	140080e7          	jalr	320(ra) # 8000449c <__putc>
    80002364:	0140006f          	j	80002378 <trap_dispatch+0x260>
        }
    } else {
        if (cause == 1) {
    80002368:	00100793          	li	a5,1
    8000236c:	02f48263          	beq	s1,a5,80002390 <trap_dispatch+0x278>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
        }
        if (cause == 9) {
    80002370:	00900793          	li	a5,9
    80002374:	04f48463          	beq	s1,a5,800023bc <trap_dispatch+0x2a4>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    80002378:	01813083          	ld	ra,24(sp)
    8000237c:	01013403          	ld	s0,16(sp)
    80002380:	00813483          	ld	s1,8(sp)
    80002384:	00013903          	ld	s2,0(sp)
    80002388:	02010113          	addi	sp,sp,32
    8000238c:	00008067          	ret
            asm volatile("li t0, 0x2");
    80002390:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    80002394:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    80002398:	00003717          	auipc	a4,0x3
    8000239c:	66873703          	ld	a4,1640(a4) # 80005a00 <_GLOBAL_OFFSET_TABLE_+0x30>
    800023a0:	00073783          	ld	a5,0(a4)
    800023a4:	fff78793          	addi	a5,a5,-1
    800023a8:	00f73023          	sd	a5,0(a4)
    800023ac:	fc0792e3          	bnez	a5,80002370 <trap_dispatch+0x258>
    800023b0:	fffff097          	auipc	ra,0xfffff
    800023b4:	328080e7          	jalr	808(ra) # 800016d8 <_ZN9Scheduler5yieldEv>
    800023b8:	fb9ff06f          	j	80002370 <trap_dispatch+0x258>
            asm volatile("li t0, 0x200");
    800023bc:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    800023c0:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    800023c4:	00001097          	auipc	ra,0x1
    800023c8:	870080e7          	jalr	-1936(ra) # 80002c34 <plic_claim>
            plic_complete(id);
    800023cc:	00001097          	auipc	ra,0x1
    800023d0:	8a0080e7          	jalr	-1888(ra) # 80002c6c <plic_complete>
    800023d4:	fa5ff06f          	j	80002378 <trap_dispatch+0x260>

00000000800023d8 <start>:
    800023d8:	ff010113          	addi	sp,sp,-16
    800023dc:	00813423          	sd	s0,8(sp)
    800023e0:	01010413          	addi	s0,sp,16
    800023e4:	300027f3          	csrr	a5,mstatus
    800023e8:	ffffe737          	lui	a4,0xffffe
    800023ec:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff7aef>
    800023f0:	00e7f7b3          	and	a5,a5,a4
    800023f4:	00001737          	lui	a4,0x1
    800023f8:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    800023fc:	00e7e7b3          	or	a5,a5,a4
    80002400:	30079073          	csrw	mstatus,a5
    80002404:	00000797          	auipc	a5,0x0
    80002408:	16078793          	addi	a5,a5,352 # 80002564 <system_main>
    8000240c:	34179073          	csrw	mepc,a5
    80002410:	00000793          	li	a5,0
    80002414:	18079073          	csrw	satp,a5
    80002418:	000107b7          	lui	a5,0x10
    8000241c:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80002420:	30279073          	csrw	medeleg,a5
    80002424:	30379073          	csrw	mideleg,a5
    80002428:	104027f3          	csrr	a5,sie
    8000242c:	2227e793          	ori	a5,a5,546
    80002430:	10479073          	csrw	sie,a5
    80002434:	fff00793          	li	a5,-1
    80002438:	00a7d793          	srli	a5,a5,0xa
    8000243c:	3b079073          	csrw	pmpaddr0,a5
    80002440:	00f00793          	li	a5,15
    80002444:	3a079073          	csrw	pmpcfg0,a5
    80002448:	f14027f3          	csrr	a5,mhartid
    8000244c:	0200c737          	lui	a4,0x200c
    80002450:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002454:	0007869b          	sext.w	a3,a5
    80002458:	00269713          	slli	a4,a3,0x2
    8000245c:	000f4637          	lui	a2,0xf4
    80002460:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002464:	00d70733          	add	a4,a4,a3
    80002468:	0037979b          	slliw	a5,a5,0x3
    8000246c:	020046b7          	lui	a3,0x2004
    80002470:	00d787b3          	add	a5,a5,a3
    80002474:	00c585b3          	add	a1,a1,a2
    80002478:	00371693          	slli	a3,a4,0x3
    8000247c:	00003717          	auipc	a4,0x3
    80002480:	64470713          	addi	a4,a4,1604 # 80005ac0 <timer_scratch>
    80002484:	00b7b023          	sd	a1,0(a5)
    80002488:	00d70733          	add	a4,a4,a3
    8000248c:	00f73c23          	sd	a5,24(a4)
    80002490:	02c73023          	sd	a2,32(a4)
    80002494:	34071073          	csrw	mscratch,a4
    80002498:	00000797          	auipc	a5,0x0
    8000249c:	6e878793          	addi	a5,a5,1768 # 80002b80 <timervec>
    800024a0:	30579073          	csrw	mtvec,a5
    800024a4:	300027f3          	csrr	a5,mstatus
    800024a8:	0087e793          	ori	a5,a5,8
    800024ac:	30079073          	csrw	mstatus,a5
    800024b0:	304027f3          	csrr	a5,mie
    800024b4:	0807e793          	ori	a5,a5,128
    800024b8:	30479073          	csrw	mie,a5
    800024bc:	f14027f3          	csrr	a5,mhartid
    800024c0:	0007879b          	sext.w	a5,a5
    800024c4:	00078213          	mv	tp,a5
    800024c8:	30200073          	mret
    800024cc:	00813403          	ld	s0,8(sp)
    800024d0:	01010113          	addi	sp,sp,16
    800024d4:	00008067          	ret

00000000800024d8 <timerinit>:
    800024d8:	ff010113          	addi	sp,sp,-16
    800024dc:	00813423          	sd	s0,8(sp)
    800024e0:	01010413          	addi	s0,sp,16
    800024e4:	f14027f3          	csrr	a5,mhartid
    800024e8:	0200c737          	lui	a4,0x200c
    800024ec:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800024f0:	0007869b          	sext.w	a3,a5
    800024f4:	00269713          	slli	a4,a3,0x2
    800024f8:	000f4637          	lui	a2,0xf4
    800024fc:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002500:	00d70733          	add	a4,a4,a3
    80002504:	0037979b          	slliw	a5,a5,0x3
    80002508:	020046b7          	lui	a3,0x2004
    8000250c:	00d787b3          	add	a5,a5,a3
    80002510:	00c585b3          	add	a1,a1,a2
    80002514:	00371693          	slli	a3,a4,0x3
    80002518:	00003717          	auipc	a4,0x3
    8000251c:	5a870713          	addi	a4,a4,1448 # 80005ac0 <timer_scratch>
    80002520:	00b7b023          	sd	a1,0(a5)
    80002524:	00d70733          	add	a4,a4,a3
    80002528:	00f73c23          	sd	a5,24(a4)
    8000252c:	02c73023          	sd	a2,32(a4)
    80002530:	34071073          	csrw	mscratch,a4
    80002534:	00000797          	auipc	a5,0x0
    80002538:	64c78793          	addi	a5,a5,1612 # 80002b80 <timervec>
    8000253c:	30579073          	csrw	mtvec,a5
    80002540:	300027f3          	csrr	a5,mstatus
    80002544:	0087e793          	ori	a5,a5,8
    80002548:	30079073          	csrw	mstatus,a5
    8000254c:	304027f3          	csrr	a5,mie
    80002550:	0807e793          	ori	a5,a5,128
    80002554:	30479073          	csrw	mie,a5
    80002558:	00813403          	ld	s0,8(sp)
    8000255c:	01010113          	addi	sp,sp,16
    80002560:	00008067          	ret

0000000080002564 <system_main>:
    80002564:	fe010113          	addi	sp,sp,-32
    80002568:	00813823          	sd	s0,16(sp)
    8000256c:	00913423          	sd	s1,8(sp)
    80002570:	00113c23          	sd	ra,24(sp)
    80002574:	02010413          	addi	s0,sp,32
    80002578:	00000097          	auipc	ra,0x0
    8000257c:	0c4080e7          	jalr	196(ra) # 8000263c <cpuid>
    80002580:	00003497          	auipc	s1,0x3
    80002584:	4a048493          	addi	s1,s1,1184 # 80005a20 <started>
    80002588:	02050263          	beqz	a0,800025ac <system_main+0x48>
    8000258c:	0004a783          	lw	a5,0(s1)
    80002590:	0007879b          	sext.w	a5,a5
    80002594:	fe078ce3          	beqz	a5,8000258c <system_main+0x28>
    80002598:	0ff0000f          	fence
    8000259c:	00003517          	auipc	a0,0x3
    800025a0:	b5c50513          	addi	a0,a0,-1188 # 800050f8 <CONSOLE_STATUS+0xe8>
    800025a4:	00001097          	auipc	ra,0x1
    800025a8:	a78080e7          	jalr	-1416(ra) # 8000301c <panic>
    800025ac:	00001097          	auipc	ra,0x1
    800025b0:	9cc080e7          	jalr	-1588(ra) # 80002f78 <consoleinit>
    800025b4:	00001097          	auipc	ra,0x1
    800025b8:	158080e7          	jalr	344(ra) # 8000370c <printfinit>
    800025bc:	00003517          	auipc	a0,0x3
    800025c0:	c1c50513          	addi	a0,a0,-996 # 800051d8 <CONSOLE_STATUS+0x1c8>
    800025c4:	00001097          	auipc	ra,0x1
    800025c8:	ab4080e7          	jalr	-1356(ra) # 80003078 <__printf>
    800025cc:	00003517          	auipc	a0,0x3
    800025d0:	afc50513          	addi	a0,a0,-1284 # 800050c8 <CONSOLE_STATUS+0xb8>
    800025d4:	00001097          	auipc	ra,0x1
    800025d8:	aa4080e7          	jalr	-1372(ra) # 80003078 <__printf>
    800025dc:	00003517          	auipc	a0,0x3
    800025e0:	bfc50513          	addi	a0,a0,-1028 # 800051d8 <CONSOLE_STATUS+0x1c8>
    800025e4:	00001097          	auipc	ra,0x1
    800025e8:	a94080e7          	jalr	-1388(ra) # 80003078 <__printf>
    800025ec:	00001097          	auipc	ra,0x1
    800025f0:	4ac080e7          	jalr	1196(ra) # 80003a98 <kinit>
    800025f4:	00000097          	auipc	ra,0x0
    800025f8:	148080e7          	jalr	328(ra) # 8000273c <trapinit>
    800025fc:	00000097          	auipc	ra,0x0
    80002600:	16c080e7          	jalr	364(ra) # 80002768 <trapinithart>
    80002604:	00000097          	auipc	ra,0x0
    80002608:	5bc080e7          	jalr	1468(ra) # 80002bc0 <plicinit>
    8000260c:	00000097          	auipc	ra,0x0
    80002610:	5dc080e7          	jalr	1500(ra) # 80002be8 <plicinithart>
    80002614:	00000097          	auipc	ra,0x0
    80002618:	078080e7          	jalr	120(ra) # 8000268c <userinit>
    8000261c:	0ff0000f          	fence
    80002620:	00100793          	li	a5,1
    80002624:	00003517          	auipc	a0,0x3
    80002628:	abc50513          	addi	a0,a0,-1348 # 800050e0 <CONSOLE_STATUS+0xd0>
    8000262c:	00f4a023          	sw	a5,0(s1)
    80002630:	00001097          	auipc	ra,0x1
    80002634:	a48080e7          	jalr	-1464(ra) # 80003078 <__printf>
    80002638:	0000006f          	j	80002638 <system_main+0xd4>

000000008000263c <cpuid>:
    8000263c:	ff010113          	addi	sp,sp,-16
    80002640:	00813423          	sd	s0,8(sp)
    80002644:	01010413          	addi	s0,sp,16
    80002648:	00020513          	mv	a0,tp
    8000264c:	00813403          	ld	s0,8(sp)
    80002650:	0005051b          	sext.w	a0,a0
    80002654:	01010113          	addi	sp,sp,16
    80002658:	00008067          	ret

000000008000265c <mycpu>:
    8000265c:	ff010113          	addi	sp,sp,-16
    80002660:	00813423          	sd	s0,8(sp)
    80002664:	01010413          	addi	s0,sp,16
    80002668:	00020793          	mv	a5,tp
    8000266c:	00813403          	ld	s0,8(sp)
    80002670:	0007879b          	sext.w	a5,a5
    80002674:	00779793          	slli	a5,a5,0x7
    80002678:	00004517          	auipc	a0,0x4
    8000267c:	47850513          	addi	a0,a0,1144 # 80006af0 <cpus>
    80002680:	00f50533          	add	a0,a0,a5
    80002684:	01010113          	addi	sp,sp,16
    80002688:	00008067          	ret

000000008000268c <userinit>:
    8000268c:	ff010113          	addi	sp,sp,-16
    80002690:	00813423          	sd	s0,8(sp)
    80002694:	01010413          	addi	s0,sp,16
    80002698:	00813403          	ld	s0,8(sp)
    8000269c:	01010113          	addi	sp,sp,16
    800026a0:	00000317          	auipc	t1,0x0
    800026a4:	99030067          	jr	-1648(t1) # 80002030 <main>

00000000800026a8 <either_copyout>:
    800026a8:	ff010113          	addi	sp,sp,-16
    800026ac:	00813023          	sd	s0,0(sp)
    800026b0:	00113423          	sd	ra,8(sp)
    800026b4:	01010413          	addi	s0,sp,16
    800026b8:	02051663          	bnez	a0,800026e4 <either_copyout+0x3c>
    800026bc:	00058513          	mv	a0,a1
    800026c0:	00060593          	mv	a1,a2
    800026c4:	0006861b          	sext.w	a2,a3
    800026c8:	00002097          	auipc	ra,0x2
    800026cc:	c5c080e7          	jalr	-932(ra) # 80004324 <__memmove>
    800026d0:	00813083          	ld	ra,8(sp)
    800026d4:	00013403          	ld	s0,0(sp)
    800026d8:	00000513          	li	a0,0
    800026dc:	01010113          	addi	sp,sp,16
    800026e0:	00008067          	ret
    800026e4:	00003517          	auipc	a0,0x3
    800026e8:	a3c50513          	addi	a0,a0,-1476 # 80005120 <CONSOLE_STATUS+0x110>
    800026ec:	00001097          	auipc	ra,0x1
    800026f0:	930080e7          	jalr	-1744(ra) # 8000301c <panic>

00000000800026f4 <either_copyin>:
    800026f4:	ff010113          	addi	sp,sp,-16
    800026f8:	00813023          	sd	s0,0(sp)
    800026fc:	00113423          	sd	ra,8(sp)
    80002700:	01010413          	addi	s0,sp,16
    80002704:	02059463          	bnez	a1,8000272c <either_copyin+0x38>
    80002708:	00060593          	mv	a1,a2
    8000270c:	0006861b          	sext.w	a2,a3
    80002710:	00002097          	auipc	ra,0x2
    80002714:	c14080e7          	jalr	-1004(ra) # 80004324 <__memmove>
    80002718:	00813083          	ld	ra,8(sp)
    8000271c:	00013403          	ld	s0,0(sp)
    80002720:	00000513          	li	a0,0
    80002724:	01010113          	addi	sp,sp,16
    80002728:	00008067          	ret
    8000272c:	00003517          	auipc	a0,0x3
    80002730:	a1c50513          	addi	a0,a0,-1508 # 80005148 <CONSOLE_STATUS+0x138>
    80002734:	00001097          	auipc	ra,0x1
    80002738:	8e8080e7          	jalr	-1816(ra) # 8000301c <panic>

000000008000273c <trapinit>:
    8000273c:	ff010113          	addi	sp,sp,-16
    80002740:	00813423          	sd	s0,8(sp)
    80002744:	01010413          	addi	s0,sp,16
    80002748:	00813403          	ld	s0,8(sp)
    8000274c:	00003597          	auipc	a1,0x3
    80002750:	a2458593          	addi	a1,a1,-1500 # 80005170 <CONSOLE_STATUS+0x160>
    80002754:	00004517          	auipc	a0,0x4
    80002758:	41c50513          	addi	a0,a0,1052 # 80006b70 <tickslock>
    8000275c:	01010113          	addi	sp,sp,16
    80002760:	00001317          	auipc	t1,0x1
    80002764:	5c830067          	jr	1480(t1) # 80003d28 <initlock>

0000000080002768 <trapinithart>:
    80002768:	ff010113          	addi	sp,sp,-16
    8000276c:	00813423          	sd	s0,8(sp)
    80002770:	01010413          	addi	s0,sp,16
    80002774:	00000797          	auipc	a5,0x0
    80002778:	2fc78793          	addi	a5,a5,764 # 80002a70 <kernelvec>
    8000277c:	10579073          	csrw	stvec,a5
    80002780:	00813403          	ld	s0,8(sp)
    80002784:	01010113          	addi	sp,sp,16
    80002788:	00008067          	ret

000000008000278c <usertrap>:
    8000278c:	ff010113          	addi	sp,sp,-16
    80002790:	00813423          	sd	s0,8(sp)
    80002794:	01010413          	addi	s0,sp,16
    80002798:	00813403          	ld	s0,8(sp)
    8000279c:	01010113          	addi	sp,sp,16
    800027a0:	00008067          	ret

00000000800027a4 <usertrapret>:
    800027a4:	ff010113          	addi	sp,sp,-16
    800027a8:	00813423          	sd	s0,8(sp)
    800027ac:	01010413          	addi	s0,sp,16
    800027b0:	00813403          	ld	s0,8(sp)
    800027b4:	01010113          	addi	sp,sp,16
    800027b8:	00008067          	ret

00000000800027bc <kerneltrap>:
    800027bc:	fe010113          	addi	sp,sp,-32
    800027c0:	00813823          	sd	s0,16(sp)
    800027c4:	00113c23          	sd	ra,24(sp)
    800027c8:	00913423          	sd	s1,8(sp)
    800027cc:	02010413          	addi	s0,sp,32
    800027d0:	142025f3          	csrr	a1,scause
    800027d4:	100027f3          	csrr	a5,sstatus
    800027d8:	0027f793          	andi	a5,a5,2
    800027dc:	10079c63          	bnez	a5,800028f4 <kerneltrap+0x138>
    800027e0:	142027f3          	csrr	a5,scause
    800027e4:	0207ce63          	bltz	a5,80002820 <kerneltrap+0x64>
    800027e8:	00003517          	auipc	a0,0x3
    800027ec:	9d050513          	addi	a0,a0,-1584 # 800051b8 <CONSOLE_STATUS+0x1a8>
    800027f0:	00001097          	auipc	ra,0x1
    800027f4:	888080e7          	jalr	-1912(ra) # 80003078 <__printf>
    800027f8:	141025f3          	csrr	a1,sepc
    800027fc:	14302673          	csrr	a2,stval
    80002800:	00003517          	auipc	a0,0x3
    80002804:	9c850513          	addi	a0,a0,-1592 # 800051c8 <CONSOLE_STATUS+0x1b8>
    80002808:	00001097          	auipc	ra,0x1
    8000280c:	870080e7          	jalr	-1936(ra) # 80003078 <__printf>
    80002810:	00003517          	auipc	a0,0x3
    80002814:	9d050513          	addi	a0,a0,-1584 # 800051e0 <CONSOLE_STATUS+0x1d0>
    80002818:	00001097          	auipc	ra,0x1
    8000281c:	804080e7          	jalr	-2044(ra) # 8000301c <panic>
    80002820:	0ff7f713          	andi	a4,a5,255
    80002824:	00900693          	li	a3,9
    80002828:	04d70063          	beq	a4,a3,80002868 <kerneltrap+0xac>
    8000282c:	fff00713          	li	a4,-1
    80002830:	03f71713          	slli	a4,a4,0x3f
    80002834:	00170713          	addi	a4,a4,1
    80002838:	fae798e3          	bne	a5,a4,800027e8 <kerneltrap+0x2c>
    8000283c:	00000097          	auipc	ra,0x0
    80002840:	e00080e7          	jalr	-512(ra) # 8000263c <cpuid>
    80002844:	06050663          	beqz	a0,800028b0 <kerneltrap+0xf4>
    80002848:	144027f3          	csrr	a5,sip
    8000284c:	ffd7f793          	andi	a5,a5,-3
    80002850:	14479073          	csrw	sip,a5
    80002854:	01813083          	ld	ra,24(sp)
    80002858:	01013403          	ld	s0,16(sp)
    8000285c:	00813483          	ld	s1,8(sp)
    80002860:	02010113          	addi	sp,sp,32
    80002864:	00008067          	ret
    80002868:	00000097          	auipc	ra,0x0
    8000286c:	3cc080e7          	jalr	972(ra) # 80002c34 <plic_claim>
    80002870:	00a00793          	li	a5,10
    80002874:	00050493          	mv	s1,a0
    80002878:	06f50863          	beq	a0,a5,800028e8 <kerneltrap+0x12c>
    8000287c:	fc050ce3          	beqz	a0,80002854 <kerneltrap+0x98>
    80002880:	00050593          	mv	a1,a0
    80002884:	00003517          	auipc	a0,0x3
    80002888:	91450513          	addi	a0,a0,-1772 # 80005198 <CONSOLE_STATUS+0x188>
    8000288c:	00000097          	auipc	ra,0x0
    80002890:	7ec080e7          	jalr	2028(ra) # 80003078 <__printf>
    80002894:	01013403          	ld	s0,16(sp)
    80002898:	01813083          	ld	ra,24(sp)
    8000289c:	00048513          	mv	a0,s1
    800028a0:	00813483          	ld	s1,8(sp)
    800028a4:	02010113          	addi	sp,sp,32
    800028a8:	00000317          	auipc	t1,0x0
    800028ac:	3c430067          	jr	964(t1) # 80002c6c <plic_complete>
    800028b0:	00004517          	auipc	a0,0x4
    800028b4:	2c050513          	addi	a0,a0,704 # 80006b70 <tickslock>
    800028b8:	00001097          	auipc	ra,0x1
    800028bc:	494080e7          	jalr	1172(ra) # 80003d4c <acquire>
    800028c0:	00003717          	auipc	a4,0x3
    800028c4:	16470713          	addi	a4,a4,356 # 80005a24 <ticks>
    800028c8:	00072783          	lw	a5,0(a4)
    800028cc:	00004517          	auipc	a0,0x4
    800028d0:	2a450513          	addi	a0,a0,676 # 80006b70 <tickslock>
    800028d4:	0017879b          	addiw	a5,a5,1
    800028d8:	00f72023          	sw	a5,0(a4)
    800028dc:	00001097          	auipc	ra,0x1
    800028e0:	53c080e7          	jalr	1340(ra) # 80003e18 <release>
    800028e4:	f65ff06f          	j	80002848 <kerneltrap+0x8c>
    800028e8:	00001097          	auipc	ra,0x1
    800028ec:	098080e7          	jalr	152(ra) # 80003980 <uartintr>
    800028f0:	fa5ff06f          	j	80002894 <kerneltrap+0xd8>
    800028f4:	00003517          	auipc	a0,0x3
    800028f8:	88450513          	addi	a0,a0,-1916 # 80005178 <CONSOLE_STATUS+0x168>
    800028fc:	00000097          	auipc	ra,0x0
    80002900:	720080e7          	jalr	1824(ra) # 8000301c <panic>

0000000080002904 <clockintr>:
    80002904:	fe010113          	addi	sp,sp,-32
    80002908:	00813823          	sd	s0,16(sp)
    8000290c:	00913423          	sd	s1,8(sp)
    80002910:	00113c23          	sd	ra,24(sp)
    80002914:	02010413          	addi	s0,sp,32
    80002918:	00004497          	auipc	s1,0x4
    8000291c:	25848493          	addi	s1,s1,600 # 80006b70 <tickslock>
    80002920:	00048513          	mv	a0,s1
    80002924:	00001097          	auipc	ra,0x1
    80002928:	428080e7          	jalr	1064(ra) # 80003d4c <acquire>
    8000292c:	00003717          	auipc	a4,0x3
    80002930:	0f870713          	addi	a4,a4,248 # 80005a24 <ticks>
    80002934:	00072783          	lw	a5,0(a4)
    80002938:	01013403          	ld	s0,16(sp)
    8000293c:	01813083          	ld	ra,24(sp)
    80002940:	00048513          	mv	a0,s1
    80002944:	0017879b          	addiw	a5,a5,1
    80002948:	00813483          	ld	s1,8(sp)
    8000294c:	00f72023          	sw	a5,0(a4)
    80002950:	02010113          	addi	sp,sp,32
    80002954:	00001317          	auipc	t1,0x1
    80002958:	4c430067          	jr	1220(t1) # 80003e18 <release>

000000008000295c <devintr>:
    8000295c:	142027f3          	csrr	a5,scause
    80002960:	00000513          	li	a0,0
    80002964:	0007c463          	bltz	a5,8000296c <devintr+0x10>
    80002968:	00008067          	ret
    8000296c:	fe010113          	addi	sp,sp,-32
    80002970:	00813823          	sd	s0,16(sp)
    80002974:	00113c23          	sd	ra,24(sp)
    80002978:	00913423          	sd	s1,8(sp)
    8000297c:	02010413          	addi	s0,sp,32
    80002980:	0ff7f713          	andi	a4,a5,255
    80002984:	00900693          	li	a3,9
    80002988:	04d70c63          	beq	a4,a3,800029e0 <devintr+0x84>
    8000298c:	fff00713          	li	a4,-1
    80002990:	03f71713          	slli	a4,a4,0x3f
    80002994:	00170713          	addi	a4,a4,1
    80002998:	00e78c63          	beq	a5,a4,800029b0 <devintr+0x54>
    8000299c:	01813083          	ld	ra,24(sp)
    800029a0:	01013403          	ld	s0,16(sp)
    800029a4:	00813483          	ld	s1,8(sp)
    800029a8:	02010113          	addi	sp,sp,32
    800029ac:	00008067          	ret
    800029b0:	00000097          	auipc	ra,0x0
    800029b4:	c8c080e7          	jalr	-884(ra) # 8000263c <cpuid>
    800029b8:	06050663          	beqz	a0,80002a24 <devintr+0xc8>
    800029bc:	144027f3          	csrr	a5,sip
    800029c0:	ffd7f793          	andi	a5,a5,-3
    800029c4:	14479073          	csrw	sip,a5
    800029c8:	01813083          	ld	ra,24(sp)
    800029cc:	01013403          	ld	s0,16(sp)
    800029d0:	00813483          	ld	s1,8(sp)
    800029d4:	00200513          	li	a0,2
    800029d8:	02010113          	addi	sp,sp,32
    800029dc:	00008067          	ret
    800029e0:	00000097          	auipc	ra,0x0
    800029e4:	254080e7          	jalr	596(ra) # 80002c34 <plic_claim>
    800029e8:	00a00793          	li	a5,10
    800029ec:	00050493          	mv	s1,a0
    800029f0:	06f50663          	beq	a0,a5,80002a5c <devintr+0x100>
    800029f4:	00100513          	li	a0,1
    800029f8:	fa0482e3          	beqz	s1,8000299c <devintr+0x40>
    800029fc:	00048593          	mv	a1,s1
    80002a00:	00002517          	auipc	a0,0x2
    80002a04:	79850513          	addi	a0,a0,1944 # 80005198 <CONSOLE_STATUS+0x188>
    80002a08:	00000097          	auipc	ra,0x0
    80002a0c:	670080e7          	jalr	1648(ra) # 80003078 <__printf>
    80002a10:	00048513          	mv	a0,s1
    80002a14:	00000097          	auipc	ra,0x0
    80002a18:	258080e7          	jalr	600(ra) # 80002c6c <plic_complete>
    80002a1c:	00100513          	li	a0,1
    80002a20:	f7dff06f          	j	8000299c <devintr+0x40>
    80002a24:	00004517          	auipc	a0,0x4
    80002a28:	14c50513          	addi	a0,a0,332 # 80006b70 <tickslock>
    80002a2c:	00001097          	auipc	ra,0x1
    80002a30:	320080e7          	jalr	800(ra) # 80003d4c <acquire>
    80002a34:	00003717          	auipc	a4,0x3
    80002a38:	ff070713          	addi	a4,a4,-16 # 80005a24 <ticks>
    80002a3c:	00072783          	lw	a5,0(a4)
    80002a40:	00004517          	auipc	a0,0x4
    80002a44:	13050513          	addi	a0,a0,304 # 80006b70 <tickslock>
    80002a48:	0017879b          	addiw	a5,a5,1
    80002a4c:	00f72023          	sw	a5,0(a4)
    80002a50:	00001097          	auipc	ra,0x1
    80002a54:	3c8080e7          	jalr	968(ra) # 80003e18 <release>
    80002a58:	f65ff06f          	j	800029bc <devintr+0x60>
    80002a5c:	00001097          	auipc	ra,0x1
    80002a60:	f24080e7          	jalr	-220(ra) # 80003980 <uartintr>
    80002a64:	fadff06f          	j	80002a10 <devintr+0xb4>
	...

0000000080002a70 <kernelvec>:
    80002a70:	f0010113          	addi	sp,sp,-256
    80002a74:	00113023          	sd	ra,0(sp)
    80002a78:	00213423          	sd	sp,8(sp)
    80002a7c:	00313823          	sd	gp,16(sp)
    80002a80:	00413c23          	sd	tp,24(sp)
    80002a84:	02513023          	sd	t0,32(sp)
    80002a88:	02613423          	sd	t1,40(sp)
    80002a8c:	02713823          	sd	t2,48(sp)
    80002a90:	02813c23          	sd	s0,56(sp)
    80002a94:	04913023          	sd	s1,64(sp)
    80002a98:	04a13423          	sd	a0,72(sp)
    80002a9c:	04b13823          	sd	a1,80(sp)
    80002aa0:	04c13c23          	sd	a2,88(sp)
    80002aa4:	06d13023          	sd	a3,96(sp)
    80002aa8:	06e13423          	sd	a4,104(sp)
    80002aac:	06f13823          	sd	a5,112(sp)
    80002ab0:	07013c23          	sd	a6,120(sp)
    80002ab4:	09113023          	sd	a7,128(sp)
    80002ab8:	09213423          	sd	s2,136(sp)
    80002abc:	09313823          	sd	s3,144(sp)
    80002ac0:	09413c23          	sd	s4,152(sp)
    80002ac4:	0b513023          	sd	s5,160(sp)
    80002ac8:	0b613423          	sd	s6,168(sp)
    80002acc:	0b713823          	sd	s7,176(sp)
    80002ad0:	0b813c23          	sd	s8,184(sp)
    80002ad4:	0d913023          	sd	s9,192(sp)
    80002ad8:	0da13423          	sd	s10,200(sp)
    80002adc:	0db13823          	sd	s11,208(sp)
    80002ae0:	0dc13c23          	sd	t3,216(sp)
    80002ae4:	0fd13023          	sd	t4,224(sp)
    80002ae8:	0fe13423          	sd	t5,232(sp)
    80002aec:	0ff13823          	sd	t6,240(sp)
    80002af0:	ccdff0ef          	jal	ra,800027bc <kerneltrap>
    80002af4:	00013083          	ld	ra,0(sp)
    80002af8:	00813103          	ld	sp,8(sp)
    80002afc:	01013183          	ld	gp,16(sp)
    80002b00:	02013283          	ld	t0,32(sp)
    80002b04:	02813303          	ld	t1,40(sp)
    80002b08:	03013383          	ld	t2,48(sp)
    80002b0c:	03813403          	ld	s0,56(sp)
    80002b10:	04013483          	ld	s1,64(sp)
    80002b14:	04813503          	ld	a0,72(sp)
    80002b18:	05013583          	ld	a1,80(sp)
    80002b1c:	05813603          	ld	a2,88(sp)
    80002b20:	06013683          	ld	a3,96(sp)
    80002b24:	06813703          	ld	a4,104(sp)
    80002b28:	07013783          	ld	a5,112(sp)
    80002b2c:	07813803          	ld	a6,120(sp)
    80002b30:	08013883          	ld	a7,128(sp)
    80002b34:	08813903          	ld	s2,136(sp)
    80002b38:	09013983          	ld	s3,144(sp)
    80002b3c:	09813a03          	ld	s4,152(sp)
    80002b40:	0a013a83          	ld	s5,160(sp)
    80002b44:	0a813b03          	ld	s6,168(sp)
    80002b48:	0b013b83          	ld	s7,176(sp)
    80002b4c:	0b813c03          	ld	s8,184(sp)
    80002b50:	0c013c83          	ld	s9,192(sp)
    80002b54:	0c813d03          	ld	s10,200(sp)
    80002b58:	0d013d83          	ld	s11,208(sp)
    80002b5c:	0d813e03          	ld	t3,216(sp)
    80002b60:	0e013e83          	ld	t4,224(sp)
    80002b64:	0e813f03          	ld	t5,232(sp)
    80002b68:	0f013f83          	ld	t6,240(sp)
    80002b6c:	10010113          	addi	sp,sp,256
    80002b70:	10200073          	sret
    80002b74:	00000013          	nop
    80002b78:	00000013          	nop
    80002b7c:	00000013          	nop

0000000080002b80 <timervec>:
    80002b80:	34051573          	csrrw	a0,mscratch,a0
    80002b84:	00b53023          	sd	a1,0(a0)
    80002b88:	00c53423          	sd	a2,8(a0)
    80002b8c:	00d53823          	sd	a3,16(a0)
    80002b90:	01853583          	ld	a1,24(a0)
    80002b94:	02053603          	ld	a2,32(a0)
    80002b98:	0005b683          	ld	a3,0(a1)
    80002b9c:	00c686b3          	add	a3,a3,a2
    80002ba0:	00d5b023          	sd	a3,0(a1)
    80002ba4:	00200593          	li	a1,2
    80002ba8:	14459073          	csrw	sip,a1
    80002bac:	01053683          	ld	a3,16(a0)
    80002bb0:	00853603          	ld	a2,8(a0)
    80002bb4:	00053583          	ld	a1,0(a0)
    80002bb8:	34051573          	csrrw	a0,mscratch,a0
    80002bbc:	30200073          	mret

0000000080002bc0 <plicinit>:
    80002bc0:	ff010113          	addi	sp,sp,-16
    80002bc4:	00813423          	sd	s0,8(sp)
    80002bc8:	01010413          	addi	s0,sp,16
    80002bcc:	00813403          	ld	s0,8(sp)
    80002bd0:	0c0007b7          	lui	a5,0xc000
    80002bd4:	00100713          	li	a4,1
    80002bd8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80002bdc:	00e7a223          	sw	a4,4(a5)
    80002be0:	01010113          	addi	sp,sp,16
    80002be4:	00008067          	ret

0000000080002be8 <plicinithart>:
    80002be8:	ff010113          	addi	sp,sp,-16
    80002bec:	00813023          	sd	s0,0(sp)
    80002bf0:	00113423          	sd	ra,8(sp)
    80002bf4:	01010413          	addi	s0,sp,16
    80002bf8:	00000097          	auipc	ra,0x0
    80002bfc:	a44080e7          	jalr	-1468(ra) # 8000263c <cpuid>
    80002c00:	0085171b          	slliw	a4,a0,0x8
    80002c04:	0c0027b7          	lui	a5,0xc002
    80002c08:	00e787b3          	add	a5,a5,a4
    80002c0c:	40200713          	li	a4,1026
    80002c10:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80002c14:	00813083          	ld	ra,8(sp)
    80002c18:	00013403          	ld	s0,0(sp)
    80002c1c:	00d5151b          	slliw	a0,a0,0xd
    80002c20:	0c2017b7          	lui	a5,0xc201
    80002c24:	00a78533          	add	a0,a5,a0
    80002c28:	00052023          	sw	zero,0(a0)
    80002c2c:	01010113          	addi	sp,sp,16
    80002c30:	00008067          	ret

0000000080002c34 <plic_claim>:
    80002c34:	ff010113          	addi	sp,sp,-16
    80002c38:	00813023          	sd	s0,0(sp)
    80002c3c:	00113423          	sd	ra,8(sp)
    80002c40:	01010413          	addi	s0,sp,16
    80002c44:	00000097          	auipc	ra,0x0
    80002c48:	9f8080e7          	jalr	-1544(ra) # 8000263c <cpuid>
    80002c4c:	00813083          	ld	ra,8(sp)
    80002c50:	00013403          	ld	s0,0(sp)
    80002c54:	00d5151b          	slliw	a0,a0,0xd
    80002c58:	0c2017b7          	lui	a5,0xc201
    80002c5c:	00a78533          	add	a0,a5,a0
    80002c60:	00452503          	lw	a0,4(a0)
    80002c64:	01010113          	addi	sp,sp,16
    80002c68:	00008067          	ret

0000000080002c6c <plic_complete>:
    80002c6c:	fe010113          	addi	sp,sp,-32
    80002c70:	00813823          	sd	s0,16(sp)
    80002c74:	00913423          	sd	s1,8(sp)
    80002c78:	00113c23          	sd	ra,24(sp)
    80002c7c:	02010413          	addi	s0,sp,32
    80002c80:	00050493          	mv	s1,a0
    80002c84:	00000097          	auipc	ra,0x0
    80002c88:	9b8080e7          	jalr	-1608(ra) # 8000263c <cpuid>
    80002c8c:	01813083          	ld	ra,24(sp)
    80002c90:	01013403          	ld	s0,16(sp)
    80002c94:	00d5179b          	slliw	a5,a0,0xd
    80002c98:	0c201737          	lui	a4,0xc201
    80002c9c:	00f707b3          	add	a5,a4,a5
    80002ca0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002ca4:	00813483          	ld	s1,8(sp)
    80002ca8:	02010113          	addi	sp,sp,32
    80002cac:	00008067          	ret

0000000080002cb0 <consolewrite>:
    80002cb0:	fb010113          	addi	sp,sp,-80
    80002cb4:	04813023          	sd	s0,64(sp)
    80002cb8:	04113423          	sd	ra,72(sp)
    80002cbc:	02913c23          	sd	s1,56(sp)
    80002cc0:	03213823          	sd	s2,48(sp)
    80002cc4:	03313423          	sd	s3,40(sp)
    80002cc8:	03413023          	sd	s4,32(sp)
    80002ccc:	01513c23          	sd	s5,24(sp)
    80002cd0:	05010413          	addi	s0,sp,80
    80002cd4:	06c05c63          	blez	a2,80002d4c <consolewrite+0x9c>
    80002cd8:	00060993          	mv	s3,a2
    80002cdc:	00050a13          	mv	s4,a0
    80002ce0:	00058493          	mv	s1,a1
    80002ce4:	00000913          	li	s2,0
    80002ce8:	fff00a93          	li	s5,-1
    80002cec:	01c0006f          	j	80002d08 <consolewrite+0x58>
    80002cf0:	fbf44503          	lbu	a0,-65(s0)
    80002cf4:	0019091b          	addiw	s2,s2,1
    80002cf8:	00148493          	addi	s1,s1,1
    80002cfc:	00001097          	auipc	ra,0x1
    80002d00:	a9c080e7          	jalr	-1380(ra) # 80003798 <uartputc>
    80002d04:	03298063          	beq	s3,s2,80002d24 <consolewrite+0x74>
    80002d08:	00048613          	mv	a2,s1
    80002d0c:	00100693          	li	a3,1
    80002d10:	000a0593          	mv	a1,s4
    80002d14:	fbf40513          	addi	a0,s0,-65
    80002d18:	00000097          	auipc	ra,0x0
    80002d1c:	9dc080e7          	jalr	-1572(ra) # 800026f4 <either_copyin>
    80002d20:	fd5518e3          	bne	a0,s5,80002cf0 <consolewrite+0x40>
    80002d24:	04813083          	ld	ra,72(sp)
    80002d28:	04013403          	ld	s0,64(sp)
    80002d2c:	03813483          	ld	s1,56(sp)
    80002d30:	02813983          	ld	s3,40(sp)
    80002d34:	02013a03          	ld	s4,32(sp)
    80002d38:	01813a83          	ld	s5,24(sp)
    80002d3c:	00090513          	mv	a0,s2
    80002d40:	03013903          	ld	s2,48(sp)
    80002d44:	05010113          	addi	sp,sp,80
    80002d48:	00008067          	ret
    80002d4c:	00000913          	li	s2,0
    80002d50:	fd5ff06f          	j	80002d24 <consolewrite+0x74>

0000000080002d54 <consoleread>:
    80002d54:	f9010113          	addi	sp,sp,-112
    80002d58:	06813023          	sd	s0,96(sp)
    80002d5c:	04913c23          	sd	s1,88(sp)
    80002d60:	05213823          	sd	s2,80(sp)
    80002d64:	05313423          	sd	s3,72(sp)
    80002d68:	05413023          	sd	s4,64(sp)
    80002d6c:	03513c23          	sd	s5,56(sp)
    80002d70:	03613823          	sd	s6,48(sp)
    80002d74:	03713423          	sd	s7,40(sp)
    80002d78:	03813023          	sd	s8,32(sp)
    80002d7c:	06113423          	sd	ra,104(sp)
    80002d80:	01913c23          	sd	s9,24(sp)
    80002d84:	07010413          	addi	s0,sp,112
    80002d88:	00060b93          	mv	s7,a2
    80002d8c:	00050913          	mv	s2,a0
    80002d90:	00058c13          	mv	s8,a1
    80002d94:	00060b1b          	sext.w	s6,a2
    80002d98:	00004497          	auipc	s1,0x4
    80002d9c:	df048493          	addi	s1,s1,-528 # 80006b88 <cons>
    80002da0:	00400993          	li	s3,4
    80002da4:	fff00a13          	li	s4,-1
    80002da8:	00a00a93          	li	s5,10
    80002dac:	05705e63          	blez	s7,80002e08 <consoleread+0xb4>
    80002db0:	09c4a703          	lw	a4,156(s1)
    80002db4:	0984a783          	lw	a5,152(s1)
    80002db8:	0007071b          	sext.w	a4,a4
    80002dbc:	08e78463          	beq	a5,a4,80002e44 <consoleread+0xf0>
    80002dc0:	07f7f713          	andi	a4,a5,127
    80002dc4:	00e48733          	add	a4,s1,a4
    80002dc8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80002dcc:	0017869b          	addiw	a3,a5,1
    80002dd0:	08d4ac23          	sw	a3,152(s1)
    80002dd4:	00070c9b          	sext.w	s9,a4
    80002dd8:	0b370663          	beq	a4,s3,80002e84 <consoleread+0x130>
    80002ddc:	00100693          	li	a3,1
    80002de0:	f9f40613          	addi	a2,s0,-97
    80002de4:	000c0593          	mv	a1,s8
    80002de8:	00090513          	mv	a0,s2
    80002dec:	f8e40fa3          	sb	a4,-97(s0)
    80002df0:	00000097          	auipc	ra,0x0
    80002df4:	8b8080e7          	jalr	-1864(ra) # 800026a8 <either_copyout>
    80002df8:	01450863          	beq	a0,s4,80002e08 <consoleread+0xb4>
    80002dfc:	001c0c13          	addi	s8,s8,1
    80002e00:	fffb8b9b          	addiw	s7,s7,-1
    80002e04:	fb5c94e3          	bne	s9,s5,80002dac <consoleread+0x58>
    80002e08:	000b851b          	sext.w	a0,s7
    80002e0c:	06813083          	ld	ra,104(sp)
    80002e10:	06013403          	ld	s0,96(sp)
    80002e14:	05813483          	ld	s1,88(sp)
    80002e18:	05013903          	ld	s2,80(sp)
    80002e1c:	04813983          	ld	s3,72(sp)
    80002e20:	04013a03          	ld	s4,64(sp)
    80002e24:	03813a83          	ld	s5,56(sp)
    80002e28:	02813b83          	ld	s7,40(sp)
    80002e2c:	02013c03          	ld	s8,32(sp)
    80002e30:	01813c83          	ld	s9,24(sp)
    80002e34:	40ab053b          	subw	a0,s6,a0
    80002e38:	03013b03          	ld	s6,48(sp)
    80002e3c:	07010113          	addi	sp,sp,112
    80002e40:	00008067          	ret
    80002e44:	00001097          	auipc	ra,0x1
    80002e48:	1d8080e7          	jalr	472(ra) # 8000401c <push_on>
    80002e4c:	0984a703          	lw	a4,152(s1)
    80002e50:	09c4a783          	lw	a5,156(s1)
    80002e54:	0007879b          	sext.w	a5,a5
    80002e58:	fef70ce3          	beq	a4,a5,80002e50 <consoleread+0xfc>
    80002e5c:	00001097          	auipc	ra,0x1
    80002e60:	234080e7          	jalr	564(ra) # 80004090 <pop_on>
    80002e64:	0984a783          	lw	a5,152(s1)
    80002e68:	07f7f713          	andi	a4,a5,127
    80002e6c:	00e48733          	add	a4,s1,a4
    80002e70:	01874703          	lbu	a4,24(a4)
    80002e74:	0017869b          	addiw	a3,a5,1
    80002e78:	08d4ac23          	sw	a3,152(s1)
    80002e7c:	00070c9b          	sext.w	s9,a4
    80002e80:	f5371ee3          	bne	a4,s3,80002ddc <consoleread+0x88>
    80002e84:	000b851b          	sext.w	a0,s7
    80002e88:	f96bf2e3          	bgeu	s7,s6,80002e0c <consoleread+0xb8>
    80002e8c:	08f4ac23          	sw	a5,152(s1)
    80002e90:	f7dff06f          	j	80002e0c <consoleread+0xb8>

0000000080002e94 <consputc>:
    80002e94:	10000793          	li	a5,256
    80002e98:	00f50663          	beq	a0,a5,80002ea4 <consputc+0x10>
    80002e9c:	00001317          	auipc	t1,0x1
    80002ea0:	9f430067          	jr	-1548(t1) # 80003890 <uartputc_sync>
    80002ea4:	ff010113          	addi	sp,sp,-16
    80002ea8:	00113423          	sd	ra,8(sp)
    80002eac:	00813023          	sd	s0,0(sp)
    80002eb0:	01010413          	addi	s0,sp,16
    80002eb4:	00800513          	li	a0,8
    80002eb8:	00001097          	auipc	ra,0x1
    80002ebc:	9d8080e7          	jalr	-1576(ra) # 80003890 <uartputc_sync>
    80002ec0:	02000513          	li	a0,32
    80002ec4:	00001097          	auipc	ra,0x1
    80002ec8:	9cc080e7          	jalr	-1588(ra) # 80003890 <uartputc_sync>
    80002ecc:	00013403          	ld	s0,0(sp)
    80002ed0:	00813083          	ld	ra,8(sp)
    80002ed4:	00800513          	li	a0,8
    80002ed8:	01010113          	addi	sp,sp,16
    80002edc:	00001317          	auipc	t1,0x1
    80002ee0:	9b430067          	jr	-1612(t1) # 80003890 <uartputc_sync>

0000000080002ee4 <consoleintr>:
    80002ee4:	fe010113          	addi	sp,sp,-32
    80002ee8:	00813823          	sd	s0,16(sp)
    80002eec:	00913423          	sd	s1,8(sp)
    80002ef0:	01213023          	sd	s2,0(sp)
    80002ef4:	00113c23          	sd	ra,24(sp)
    80002ef8:	02010413          	addi	s0,sp,32
    80002efc:	00004917          	auipc	s2,0x4
    80002f00:	c8c90913          	addi	s2,s2,-884 # 80006b88 <cons>
    80002f04:	00050493          	mv	s1,a0
    80002f08:	00090513          	mv	a0,s2
    80002f0c:	00001097          	auipc	ra,0x1
    80002f10:	e40080e7          	jalr	-448(ra) # 80003d4c <acquire>
    80002f14:	02048c63          	beqz	s1,80002f4c <consoleintr+0x68>
    80002f18:	0a092783          	lw	a5,160(s2)
    80002f1c:	09892703          	lw	a4,152(s2)
    80002f20:	07f00693          	li	a3,127
    80002f24:	40e7873b          	subw	a4,a5,a4
    80002f28:	02e6e263          	bltu	a3,a4,80002f4c <consoleintr+0x68>
    80002f2c:	00d00713          	li	a4,13
    80002f30:	04e48063          	beq	s1,a4,80002f70 <consoleintr+0x8c>
    80002f34:	07f7f713          	andi	a4,a5,127
    80002f38:	00e90733          	add	a4,s2,a4
    80002f3c:	0017879b          	addiw	a5,a5,1
    80002f40:	0af92023          	sw	a5,160(s2)
    80002f44:	00970c23          	sb	s1,24(a4)
    80002f48:	08f92e23          	sw	a5,156(s2)
    80002f4c:	01013403          	ld	s0,16(sp)
    80002f50:	01813083          	ld	ra,24(sp)
    80002f54:	00813483          	ld	s1,8(sp)
    80002f58:	00013903          	ld	s2,0(sp)
    80002f5c:	00004517          	auipc	a0,0x4
    80002f60:	c2c50513          	addi	a0,a0,-980 # 80006b88 <cons>
    80002f64:	02010113          	addi	sp,sp,32
    80002f68:	00001317          	auipc	t1,0x1
    80002f6c:	eb030067          	jr	-336(t1) # 80003e18 <release>
    80002f70:	00a00493          	li	s1,10
    80002f74:	fc1ff06f          	j	80002f34 <consoleintr+0x50>

0000000080002f78 <consoleinit>:
    80002f78:	fe010113          	addi	sp,sp,-32
    80002f7c:	00113c23          	sd	ra,24(sp)
    80002f80:	00813823          	sd	s0,16(sp)
    80002f84:	00913423          	sd	s1,8(sp)
    80002f88:	02010413          	addi	s0,sp,32
    80002f8c:	00004497          	auipc	s1,0x4
    80002f90:	bfc48493          	addi	s1,s1,-1028 # 80006b88 <cons>
    80002f94:	00048513          	mv	a0,s1
    80002f98:	00002597          	auipc	a1,0x2
    80002f9c:	25858593          	addi	a1,a1,600 # 800051f0 <CONSOLE_STATUS+0x1e0>
    80002fa0:	00001097          	auipc	ra,0x1
    80002fa4:	d88080e7          	jalr	-632(ra) # 80003d28 <initlock>
    80002fa8:	00000097          	auipc	ra,0x0
    80002fac:	7ac080e7          	jalr	1964(ra) # 80003754 <uartinit>
    80002fb0:	01813083          	ld	ra,24(sp)
    80002fb4:	01013403          	ld	s0,16(sp)
    80002fb8:	00000797          	auipc	a5,0x0
    80002fbc:	d9c78793          	addi	a5,a5,-612 # 80002d54 <consoleread>
    80002fc0:	0af4bc23          	sd	a5,184(s1)
    80002fc4:	00000797          	auipc	a5,0x0
    80002fc8:	cec78793          	addi	a5,a5,-788 # 80002cb0 <consolewrite>
    80002fcc:	0cf4b023          	sd	a5,192(s1)
    80002fd0:	00813483          	ld	s1,8(sp)
    80002fd4:	02010113          	addi	sp,sp,32
    80002fd8:	00008067          	ret

0000000080002fdc <console_read>:
    80002fdc:	ff010113          	addi	sp,sp,-16
    80002fe0:	00813423          	sd	s0,8(sp)
    80002fe4:	01010413          	addi	s0,sp,16
    80002fe8:	00813403          	ld	s0,8(sp)
    80002fec:	00004317          	auipc	t1,0x4
    80002ff0:	c5433303          	ld	t1,-940(t1) # 80006c40 <devsw+0x10>
    80002ff4:	01010113          	addi	sp,sp,16
    80002ff8:	00030067          	jr	t1

0000000080002ffc <console_write>:
    80002ffc:	ff010113          	addi	sp,sp,-16
    80003000:	00813423          	sd	s0,8(sp)
    80003004:	01010413          	addi	s0,sp,16
    80003008:	00813403          	ld	s0,8(sp)
    8000300c:	00004317          	auipc	t1,0x4
    80003010:	c3c33303          	ld	t1,-964(t1) # 80006c48 <devsw+0x18>
    80003014:	01010113          	addi	sp,sp,16
    80003018:	00030067          	jr	t1

000000008000301c <panic>:
    8000301c:	fe010113          	addi	sp,sp,-32
    80003020:	00113c23          	sd	ra,24(sp)
    80003024:	00813823          	sd	s0,16(sp)
    80003028:	00913423          	sd	s1,8(sp)
    8000302c:	02010413          	addi	s0,sp,32
    80003030:	00050493          	mv	s1,a0
    80003034:	00002517          	auipc	a0,0x2
    80003038:	1c450513          	addi	a0,a0,452 # 800051f8 <CONSOLE_STATUS+0x1e8>
    8000303c:	00004797          	auipc	a5,0x4
    80003040:	ca07a623          	sw	zero,-852(a5) # 80006ce8 <pr+0x18>
    80003044:	00000097          	auipc	ra,0x0
    80003048:	034080e7          	jalr	52(ra) # 80003078 <__printf>
    8000304c:	00048513          	mv	a0,s1
    80003050:	00000097          	auipc	ra,0x0
    80003054:	028080e7          	jalr	40(ra) # 80003078 <__printf>
    80003058:	00002517          	auipc	a0,0x2
    8000305c:	18050513          	addi	a0,a0,384 # 800051d8 <CONSOLE_STATUS+0x1c8>
    80003060:	00000097          	auipc	ra,0x0
    80003064:	018080e7          	jalr	24(ra) # 80003078 <__printf>
    80003068:	00100793          	li	a5,1
    8000306c:	00003717          	auipc	a4,0x3
    80003070:	9af72e23          	sw	a5,-1604(a4) # 80005a28 <panicked>
    80003074:	0000006f          	j	80003074 <panic+0x58>

0000000080003078 <__printf>:
    80003078:	f3010113          	addi	sp,sp,-208
    8000307c:	08813023          	sd	s0,128(sp)
    80003080:	07313423          	sd	s3,104(sp)
    80003084:	09010413          	addi	s0,sp,144
    80003088:	05813023          	sd	s8,64(sp)
    8000308c:	08113423          	sd	ra,136(sp)
    80003090:	06913c23          	sd	s1,120(sp)
    80003094:	07213823          	sd	s2,112(sp)
    80003098:	07413023          	sd	s4,96(sp)
    8000309c:	05513c23          	sd	s5,88(sp)
    800030a0:	05613823          	sd	s6,80(sp)
    800030a4:	05713423          	sd	s7,72(sp)
    800030a8:	03913c23          	sd	s9,56(sp)
    800030ac:	03a13823          	sd	s10,48(sp)
    800030b0:	03b13423          	sd	s11,40(sp)
    800030b4:	00004317          	auipc	t1,0x4
    800030b8:	c1c30313          	addi	t1,t1,-996 # 80006cd0 <pr>
    800030bc:	01832c03          	lw	s8,24(t1)
    800030c0:	00b43423          	sd	a1,8(s0)
    800030c4:	00c43823          	sd	a2,16(s0)
    800030c8:	00d43c23          	sd	a3,24(s0)
    800030cc:	02e43023          	sd	a4,32(s0)
    800030d0:	02f43423          	sd	a5,40(s0)
    800030d4:	03043823          	sd	a6,48(s0)
    800030d8:	03143c23          	sd	a7,56(s0)
    800030dc:	00050993          	mv	s3,a0
    800030e0:	4a0c1663          	bnez	s8,8000358c <__printf+0x514>
    800030e4:	60098c63          	beqz	s3,800036fc <__printf+0x684>
    800030e8:	0009c503          	lbu	a0,0(s3)
    800030ec:	00840793          	addi	a5,s0,8
    800030f0:	f6f43c23          	sd	a5,-136(s0)
    800030f4:	00000493          	li	s1,0
    800030f8:	22050063          	beqz	a0,80003318 <__printf+0x2a0>
    800030fc:	00002a37          	lui	s4,0x2
    80003100:	00018ab7          	lui	s5,0x18
    80003104:	000f4b37          	lui	s6,0xf4
    80003108:	00989bb7          	lui	s7,0x989
    8000310c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80003110:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80003114:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80003118:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000311c:	00148c9b          	addiw	s9,s1,1
    80003120:	02500793          	li	a5,37
    80003124:	01998933          	add	s2,s3,s9
    80003128:	38f51263          	bne	a0,a5,800034ac <__printf+0x434>
    8000312c:	00094783          	lbu	a5,0(s2)
    80003130:	00078c9b          	sext.w	s9,a5
    80003134:	1e078263          	beqz	a5,80003318 <__printf+0x2a0>
    80003138:	0024849b          	addiw	s1,s1,2
    8000313c:	07000713          	li	a4,112
    80003140:	00998933          	add	s2,s3,s1
    80003144:	38e78a63          	beq	a5,a4,800034d8 <__printf+0x460>
    80003148:	20f76863          	bltu	a4,a5,80003358 <__printf+0x2e0>
    8000314c:	42a78863          	beq	a5,a0,8000357c <__printf+0x504>
    80003150:	06400713          	li	a4,100
    80003154:	40e79663          	bne	a5,a4,80003560 <__printf+0x4e8>
    80003158:	f7843783          	ld	a5,-136(s0)
    8000315c:	0007a603          	lw	a2,0(a5)
    80003160:	00878793          	addi	a5,a5,8
    80003164:	f6f43c23          	sd	a5,-136(s0)
    80003168:	42064a63          	bltz	a2,8000359c <__printf+0x524>
    8000316c:	00a00713          	li	a4,10
    80003170:	02e677bb          	remuw	a5,a2,a4
    80003174:	00002d97          	auipc	s11,0x2
    80003178:	0acd8d93          	addi	s11,s11,172 # 80005220 <digits>
    8000317c:	00900593          	li	a1,9
    80003180:	0006051b          	sext.w	a0,a2
    80003184:	00000c93          	li	s9,0
    80003188:	02079793          	slli	a5,a5,0x20
    8000318c:	0207d793          	srli	a5,a5,0x20
    80003190:	00fd87b3          	add	a5,s11,a5
    80003194:	0007c783          	lbu	a5,0(a5)
    80003198:	02e656bb          	divuw	a3,a2,a4
    8000319c:	f8f40023          	sb	a5,-128(s0)
    800031a0:	14c5d863          	bge	a1,a2,800032f0 <__printf+0x278>
    800031a4:	06300593          	li	a1,99
    800031a8:	00100c93          	li	s9,1
    800031ac:	02e6f7bb          	remuw	a5,a3,a4
    800031b0:	02079793          	slli	a5,a5,0x20
    800031b4:	0207d793          	srli	a5,a5,0x20
    800031b8:	00fd87b3          	add	a5,s11,a5
    800031bc:	0007c783          	lbu	a5,0(a5)
    800031c0:	02e6d73b          	divuw	a4,a3,a4
    800031c4:	f8f400a3          	sb	a5,-127(s0)
    800031c8:	12a5f463          	bgeu	a1,a0,800032f0 <__printf+0x278>
    800031cc:	00a00693          	li	a3,10
    800031d0:	00900593          	li	a1,9
    800031d4:	02d777bb          	remuw	a5,a4,a3
    800031d8:	02079793          	slli	a5,a5,0x20
    800031dc:	0207d793          	srli	a5,a5,0x20
    800031e0:	00fd87b3          	add	a5,s11,a5
    800031e4:	0007c503          	lbu	a0,0(a5)
    800031e8:	02d757bb          	divuw	a5,a4,a3
    800031ec:	f8a40123          	sb	a0,-126(s0)
    800031f0:	48e5f263          	bgeu	a1,a4,80003674 <__printf+0x5fc>
    800031f4:	06300513          	li	a0,99
    800031f8:	02d7f5bb          	remuw	a1,a5,a3
    800031fc:	02059593          	slli	a1,a1,0x20
    80003200:	0205d593          	srli	a1,a1,0x20
    80003204:	00bd85b3          	add	a1,s11,a1
    80003208:	0005c583          	lbu	a1,0(a1)
    8000320c:	02d7d7bb          	divuw	a5,a5,a3
    80003210:	f8b401a3          	sb	a1,-125(s0)
    80003214:	48e57263          	bgeu	a0,a4,80003698 <__printf+0x620>
    80003218:	3e700513          	li	a0,999
    8000321c:	02d7f5bb          	remuw	a1,a5,a3
    80003220:	02059593          	slli	a1,a1,0x20
    80003224:	0205d593          	srli	a1,a1,0x20
    80003228:	00bd85b3          	add	a1,s11,a1
    8000322c:	0005c583          	lbu	a1,0(a1)
    80003230:	02d7d7bb          	divuw	a5,a5,a3
    80003234:	f8b40223          	sb	a1,-124(s0)
    80003238:	46e57663          	bgeu	a0,a4,800036a4 <__printf+0x62c>
    8000323c:	02d7f5bb          	remuw	a1,a5,a3
    80003240:	02059593          	slli	a1,a1,0x20
    80003244:	0205d593          	srli	a1,a1,0x20
    80003248:	00bd85b3          	add	a1,s11,a1
    8000324c:	0005c583          	lbu	a1,0(a1)
    80003250:	02d7d7bb          	divuw	a5,a5,a3
    80003254:	f8b402a3          	sb	a1,-123(s0)
    80003258:	46ea7863          	bgeu	s4,a4,800036c8 <__printf+0x650>
    8000325c:	02d7f5bb          	remuw	a1,a5,a3
    80003260:	02059593          	slli	a1,a1,0x20
    80003264:	0205d593          	srli	a1,a1,0x20
    80003268:	00bd85b3          	add	a1,s11,a1
    8000326c:	0005c583          	lbu	a1,0(a1)
    80003270:	02d7d7bb          	divuw	a5,a5,a3
    80003274:	f8b40323          	sb	a1,-122(s0)
    80003278:	3eeaf863          	bgeu	s5,a4,80003668 <__printf+0x5f0>
    8000327c:	02d7f5bb          	remuw	a1,a5,a3
    80003280:	02059593          	slli	a1,a1,0x20
    80003284:	0205d593          	srli	a1,a1,0x20
    80003288:	00bd85b3          	add	a1,s11,a1
    8000328c:	0005c583          	lbu	a1,0(a1)
    80003290:	02d7d7bb          	divuw	a5,a5,a3
    80003294:	f8b403a3          	sb	a1,-121(s0)
    80003298:	42eb7e63          	bgeu	s6,a4,800036d4 <__printf+0x65c>
    8000329c:	02d7f5bb          	remuw	a1,a5,a3
    800032a0:	02059593          	slli	a1,a1,0x20
    800032a4:	0205d593          	srli	a1,a1,0x20
    800032a8:	00bd85b3          	add	a1,s11,a1
    800032ac:	0005c583          	lbu	a1,0(a1)
    800032b0:	02d7d7bb          	divuw	a5,a5,a3
    800032b4:	f8b40423          	sb	a1,-120(s0)
    800032b8:	42ebfc63          	bgeu	s7,a4,800036f0 <__printf+0x678>
    800032bc:	02079793          	slli	a5,a5,0x20
    800032c0:	0207d793          	srli	a5,a5,0x20
    800032c4:	00fd8db3          	add	s11,s11,a5
    800032c8:	000dc703          	lbu	a4,0(s11)
    800032cc:	00a00793          	li	a5,10
    800032d0:	00900c93          	li	s9,9
    800032d4:	f8e404a3          	sb	a4,-119(s0)
    800032d8:	00065c63          	bgez	a2,800032f0 <__printf+0x278>
    800032dc:	f9040713          	addi	a4,s0,-112
    800032e0:	00f70733          	add	a4,a4,a5
    800032e4:	02d00693          	li	a3,45
    800032e8:	fed70823          	sb	a3,-16(a4)
    800032ec:	00078c93          	mv	s9,a5
    800032f0:	f8040793          	addi	a5,s0,-128
    800032f4:	01978cb3          	add	s9,a5,s9
    800032f8:	f7f40d13          	addi	s10,s0,-129
    800032fc:	000cc503          	lbu	a0,0(s9)
    80003300:	fffc8c93          	addi	s9,s9,-1
    80003304:	00000097          	auipc	ra,0x0
    80003308:	b90080e7          	jalr	-1136(ra) # 80002e94 <consputc>
    8000330c:	ffac98e3          	bne	s9,s10,800032fc <__printf+0x284>
    80003310:	00094503          	lbu	a0,0(s2)
    80003314:	e00514e3          	bnez	a0,8000311c <__printf+0xa4>
    80003318:	1a0c1663          	bnez	s8,800034c4 <__printf+0x44c>
    8000331c:	08813083          	ld	ra,136(sp)
    80003320:	08013403          	ld	s0,128(sp)
    80003324:	07813483          	ld	s1,120(sp)
    80003328:	07013903          	ld	s2,112(sp)
    8000332c:	06813983          	ld	s3,104(sp)
    80003330:	06013a03          	ld	s4,96(sp)
    80003334:	05813a83          	ld	s5,88(sp)
    80003338:	05013b03          	ld	s6,80(sp)
    8000333c:	04813b83          	ld	s7,72(sp)
    80003340:	04013c03          	ld	s8,64(sp)
    80003344:	03813c83          	ld	s9,56(sp)
    80003348:	03013d03          	ld	s10,48(sp)
    8000334c:	02813d83          	ld	s11,40(sp)
    80003350:	0d010113          	addi	sp,sp,208
    80003354:	00008067          	ret
    80003358:	07300713          	li	a4,115
    8000335c:	1ce78a63          	beq	a5,a4,80003530 <__printf+0x4b8>
    80003360:	07800713          	li	a4,120
    80003364:	1ee79e63          	bne	a5,a4,80003560 <__printf+0x4e8>
    80003368:	f7843783          	ld	a5,-136(s0)
    8000336c:	0007a703          	lw	a4,0(a5)
    80003370:	00878793          	addi	a5,a5,8
    80003374:	f6f43c23          	sd	a5,-136(s0)
    80003378:	28074263          	bltz	a4,800035fc <__printf+0x584>
    8000337c:	00002d97          	auipc	s11,0x2
    80003380:	ea4d8d93          	addi	s11,s11,-348 # 80005220 <digits>
    80003384:	00f77793          	andi	a5,a4,15
    80003388:	00fd87b3          	add	a5,s11,a5
    8000338c:	0007c683          	lbu	a3,0(a5)
    80003390:	00f00613          	li	a2,15
    80003394:	0007079b          	sext.w	a5,a4
    80003398:	f8d40023          	sb	a3,-128(s0)
    8000339c:	0047559b          	srliw	a1,a4,0x4
    800033a0:	0047569b          	srliw	a3,a4,0x4
    800033a4:	00000c93          	li	s9,0
    800033a8:	0ee65063          	bge	a2,a4,80003488 <__printf+0x410>
    800033ac:	00f6f693          	andi	a3,a3,15
    800033b0:	00dd86b3          	add	a3,s11,a3
    800033b4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800033b8:	0087d79b          	srliw	a5,a5,0x8
    800033bc:	00100c93          	li	s9,1
    800033c0:	f8d400a3          	sb	a3,-127(s0)
    800033c4:	0cb67263          	bgeu	a2,a1,80003488 <__printf+0x410>
    800033c8:	00f7f693          	andi	a3,a5,15
    800033cc:	00dd86b3          	add	a3,s11,a3
    800033d0:	0006c583          	lbu	a1,0(a3)
    800033d4:	00f00613          	li	a2,15
    800033d8:	0047d69b          	srliw	a3,a5,0x4
    800033dc:	f8b40123          	sb	a1,-126(s0)
    800033e0:	0047d593          	srli	a1,a5,0x4
    800033e4:	28f67e63          	bgeu	a2,a5,80003680 <__printf+0x608>
    800033e8:	00f6f693          	andi	a3,a3,15
    800033ec:	00dd86b3          	add	a3,s11,a3
    800033f0:	0006c503          	lbu	a0,0(a3)
    800033f4:	0087d813          	srli	a6,a5,0x8
    800033f8:	0087d69b          	srliw	a3,a5,0x8
    800033fc:	f8a401a3          	sb	a0,-125(s0)
    80003400:	28b67663          	bgeu	a2,a1,8000368c <__printf+0x614>
    80003404:	00f6f693          	andi	a3,a3,15
    80003408:	00dd86b3          	add	a3,s11,a3
    8000340c:	0006c583          	lbu	a1,0(a3)
    80003410:	00c7d513          	srli	a0,a5,0xc
    80003414:	00c7d69b          	srliw	a3,a5,0xc
    80003418:	f8b40223          	sb	a1,-124(s0)
    8000341c:	29067a63          	bgeu	a2,a6,800036b0 <__printf+0x638>
    80003420:	00f6f693          	andi	a3,a3,15
    80003424:	00dd86b3          	add	a3,s11,a3
    80003428:	0006c583          	lbu	a1,0(a3)
    8000342c:	0107d813          	srli	a6,a5,0x10
    80003430:	0107d69b          	srliw	a3,a5,0x10
    80003434:	f8b402a3          	sb	a1,-123(s0)
    80003438:	28a67263          	bgeu	a2,a0,800036bc <__printf+0x644>
    8000343c:	00f6f693          	andi	a3,a3,15
    80003440:	00dd86b3          	add	a3,s11,a3
    80003444:	0006c683          	lbu	a3,0(a3)
    80003448:	0147d79b          	srliw	a5,a5,0x14
    8000344c:	f8d40323          	sb	a3,-122(s0)
    80003450:	21067663          	bgeu	a2,a6,8000365c <__printf+0x5e4>
    80003454:	02079793          	slli	a5,a5,0x20
    80003458:	0207d793          	srli	a5,a5,0x20
    8000345c:	00fd8db3          	add	s11,s11,a5
    80003460:	000dc683          	lbu	a3,0(s11)
    80003464:	00800793          	li	a5,8
    80003468:	00700c93          	li	s9,7
    8000346c:	f8d403a3          	sb	a3,-121(s0)
    80003470:	00075c63          	bgez	a4,80003488 <__printf+0x410>
    80003474:	f9040713          	addi	a4,s0,-112
    80003478:	00f70733          	add	a4,a4,a5
    8000347c:	02d00693          	li	a3,45
    80003480:	fed70823          	sb	a3,-16(a4)
    80003484:	00078c93          	mv	s9,a5
    80003488:	f8040793          	addi	a5,s0,-128
    8000348c:	01978cb3          	add	s9,a5,s9
    80003490:	f7f40d13          	addi	s10,s0,-129
    80003494:	000cc503          	lbu	a0,0(s9)
    80003498:	fffc8c93          	addi	s9,s9,-1
    8000349c:	00000097          	auipc	ra,0x0
    800034a0:	9f8080e7          	jalr	-1544(ra) # 80002e94 <consputc>
    800034a4:	ff9d18e3          	bne	s10,s9,80003494 <__printf+0x41c>
    800034a8:	0100006f          	j	800034b8 <__printf+0x440>
    800034ac:	00000097          	auipc	ra,0x0
    800034b0:	9e8080e7          	jalr	-1560(ra) # 80002e94 <consputc>
    800034b4:	000c8493          	mv	s1,s9
    800034b8:	00094503          	lbu	a0,0(s2)
    800034bc:	c60510e3          	bnez	a0,8000311c <__printf+0xa4>
    800034c0:	e40c0ee3          	beqz	s8,8000331c <__printf+0x2a4>
    800034c4:	00004517          	auipc	a0,0x4
    800034c8:	80c50513          	addi	a0,a0,-2036 # 80006cd0 <pr>
    800034cc:	00001097          	auipc	ra,0x1
    800034d0:	94c080e7          	jalr	-1716(ra) # 80003e18 <release>
    800034d4:	e49ff06f          	j	8000331c <__printf+0x2a4>
    800034d8:	f7843783          	ld	a5,-136(s0)
    800034dc:	03000513          	li	a0,48
    800034e0:	01000d13          	li	s10,16
    800034e4:	00878713          	addi	a4,a5,8
    800034e8:	0007bc83          	ld	s9,0(a5)
    800034ec:	f6e43c23          	sd	a4,-136(s0)
    800034f0:	00000097          	auipc	ra,0x0
    800034f4:	9a4080e7          	jalr	-1628(ra) # 80002e94 <consputc>
    800034f8:	07800513          	li	a0,120
    800034fc:	00000097          	auipc	ra,0x0
    80003500:	998080e7          	jalr	-1640(ra) # 80002e94 <consputc>
    80003504:	00002d97          	auipc	s11,0x2
    80003508:	d1cd8d93          	addi	s11,s11,-740 # 80005220 <digits>
    8000350c:	03ccd793          	srli	a5,s9,0x3c
    80003510:	00fd87b3          	add	a5,s11,a5
    80003514:	0007c503          	lbu	a0,0(a5)
    80003518:	fffd0d1b          	addiw	s10,s10,-1
    8000351c:	004c9c93          	slli	s9,s9,0x4
    80003520:	00000097          	auipc	ra,0x0
    80003524:	974080e7          	jalr	-1676(ra) # 80002e94 <consputc>
    80003528:	fe0d12e3          	bnez	s10,8000350c <__printf+0x494>
    8000352c:	f8dff06f          	j	800034b8 <__printf+0x440>
    80003530:	f7843783          	ld	a5,-136(s0)
    80003534:	0007bc83          	ld	s9,0(a5)
    80003538:	00878793          	addi	a5,a5,8
    8000353c:	f6f43c23          	sd	a5,-136(s0)
    80003540:	000c9a63          	bnez	s9,80003554 <__printf+0x4dc>
    80003544:	1080006f          	j	8000364c <__printf+0x5d4>
    80003548:	001c8c93          	addi	s9,s9,1
    8000354c:	00000097          	auipc	ra,0x0
    80003550:	948080e7          	jalr	-1720(ra) # 80002e94 <consputc>
    80003554:	000cc503          	lbu	a0,0(s9)
    80003558:	fe0518e3          	bnez	a0,80003548 <__printf+0x4d0>
    8000355c:	f5dff06f          	j	800034b8 <__printf+0x440>
    80003560:	02500513          	li	a0,37
    80003564:	00000097          	auipc	ra,0x0
    80003568:	930080e7          	jalr	-1744(ra) # 80002e94 <consputc>
    8000356c:	000c8513          	mv	a0,s9
    80003570:	00000097          	auipc	ra,0x0
    80003574:	924080e7          	jalr	-1756(ra) # 80002e94 <consputc>
    80003578:	f41ff06f          	j	800034b8 <__printf+0x440>
    8000357c:	02500513          	li	a0,37
    80003580:	00000097          	auipc	ra,0x0
    80003584:	914080e7          	jalr	-1772(ra) # 80002e94 <consputc>
    80003588:	f31ff06f          	j	800034b8 <__printf+0x440>
    8000358c:	00030513          	mv	a0,t1
    80003590:	00000097          	auipc	ra,0x0
    80003594:	7bc080e7          	jalr	1980(ra) # 80003d4c <acquire>
    80003598:	b4dff06f          	j	800030e4 <__printf+0x6c>
    8000359c:	40c0053b          	negw	a0,a2
    800035a0:	00a00713          	li	a4,10
    800035a4:	02e576bb          	remuw	a3,a0,a4
    800035a8:	00002d97          	auipc	s11,0x2
    800035ac:	c78d8d93          	addi	s11,s11,-904 # 80005220 <digits>
    800035b0:	ff700593          	li	a1,-9
    800035b4:	02069693          	slli	a3,a3,0x20
    800035b8:	0206d693          	srli	a3,a3,0x20
    800035bc:	00dd86b3          	add	a3,s11,a3
    800035c0:	0006c683          	lbu	a3,0(a3)
    800035c4:	02e557bb          	divuw	a5,a0,a4
    800035c8:	f8d40023          	sb	a3,-128(s0)
    800035cc:	10b65e63          	bge	a2,a1,800036e8 <__printf+0x670>
    800035d0:	06300593          	li	a1,99
    800035d4:	02e7f6bb          	remuw	a3,a5,a4
    800035d8:	02069693          	slli	a3,a3,0x20
    800035dc:	0206d693          	srli	a3,a3,0x20
    800035e0:	00dd86b3          	add	a3,s11,a3
    800035e4:	0006c683          	lbu	a3,0(a3)
    800035e8:	02e7d73b          	divuw	a4,a5,a4
    800035ec:	00200793          	li	a5,2
    800035f0:	f8d400a3          	sb	a3,-127(s0)
    800035f4:	bca5ece3          	bltu	a1,a0,800031cc <__printf+0x154>
    800035f8:	ce5ff06f          	j	800032dc <__printf+0x264>
    800035fc:	40e007bb          	negw	a5,a4
    80003600:	00002d97          	auipc	s11,0x2
    80003604:	c20d8d93          	addi	s11,s11,-992 # 80005220 <digits>
    80003608:	00f7f693          	andi	a3,a5,15
    8000360c:	00dd86b3          	add	a3,s11,a3
    80003610:	0006c583          	lbu	a1,0(a3)
    80003614:	ff100613          	li	a2,-15
    80003618:	0047d69b          	srliw	a3,a5,0x4
    8000361c:	f8b40023          	sb	a1,-128(s0)
    80003620:	0047d59b          	srliw	a1,a5,0x4
    80003624:	0ac75e63          	bge	a4,a2,800036e0 <__printf+0x668>
    80003628:	00f6f693          	andi	a3,a3,15
    8000362c:	00dd86b3          	add	a3,s11,a3
    80003630:	0006c603          	lbu	a2,0(a3)
    80003634:	00f00693          	li	a3,15
    80003638:	0087d79b          	srliw	a5,a5,0x8
    8000363c:	f8c400a3          	sb	a2,-127(s0)
    80003640:	d8b6e4e3          	bltu	a3,a1,800033c8 <__printf+0x350>
    80003644:	00200793          	li	a5,2
    80003648:	e2dff06f          	j	80003474 <__printf+0x3fc>
    8000364c:	00002c97          	auipc	s9,0x2
    80003650:	bb4c8c93          	addi	s9,s9,-1100 # 80005200 <CONSOLE_STATUS+0x1f0>
    80003654:	02800513          	li	a0,40
    80003658:	ef1ff06f          	j	80003548 <__printf+0x4d0>
    8000365c:	00700793          	li	a5,7
    80003660:	00600c93          	li	s9,6
    80003664:	e0dff06f          	j	80003470 <__printf+0x3f8>
    80003668:	00700793          	li	a5,7
    8000366c:	00600c93          	li	s9,6
    80003670:	c69ff06f          	j	800032d8 <__printf+0x260>
    80003674:	00300793          	li	a5,3
    80003678:	00200c93          	li	s9,2
    8000367c:	c5dff06f          	j	800032d8 <__printf+0x260>
    80003680:	00300793          	li	a5,3
    80003684:	00200c93          	li	s9,2
    80003688:	de9ff06f          	j	80003470 <__printf+0x3f8>
    8000368c:	00400793          	li	a5,4
    80003690:	00300c93          	li	s9,3
    80003694:	dddff06f          	j	80003470 <__printf+0x3f8>
    80003698:	00400793          	li	a5,4
    8000369c:	00300c93          	li	s9,3
    800036a0:	c39ff06f          	j	800032d8 <__printf+0x260>
    800036a4:	00500793          	li	a5,5
    800036a8:	00400c93          	li	s9,4
    800036ac:	c2dff06f          	j	800032d8 <__printf+0x260>
    800036b0:	00500793          	li	a5,5
    800036b4:	00400c93          	li	s9,4
    800036b8:	db9ff06f          	j	80003470 <__printf+0x3f8>
    800036bc:	00600793          	li	a5,6
    800036c0:	00500c93          	li	s9,5
    800036c4:	dadff06f          	j	80003470 <__printf+0x3f8>
    800036c8:	00600793          	li	a5,6
    800036cc:	00500c93          	li	s9,5
    800036d0:	c09ff06f          	j	800032d8 <__printf+0x260>
    800036d4:	00800793          	li	a5,8
    800036d8:	00700c93          	li	s9,7
    800036dc:	bfdff06f          	j	800032d8 <__printf+0x260>
    800036e0:	00100793          	li	a5,1
    800036e4:	d91ff06f          	j	80003474 <__printf+0x3fc>
    800036e8:	00100793          	li	a5,1
    800036ec:	bf1ff06f          	j	800032dc <__printf+0x264>
    800036f0:	00900793          	li	a5,9
    800036f4:	00800c93          	li	s9,8
    800036f8:	be1ff06f          	j	800032d8 <__printf+0x260>
    800036fc:	00002517          	auipc	a0,0x2
    80003700:	b0c50513          	addi	a0,a0,-1268 # 80005208 <CONSOLE_STATUS+0x1f8>
    80003704:	00000097          	auipc	ra,0x0
    80003708:	918080e7          	jalr	-1768(ra) # 8000301c <panic>

000000008000370c <printfinit>:
    8000370c:	fe010113          	addi	sp,sp,-32
    80003710:	00813823          	sd	s0,16(sp)
    80003714:	00913423          	sd	s1,8(sp)
    80003718:	00113c23          	sd	ra,24(sp)
    8000371c:	02010413          	addi	s0,sp,32
    80003720:	00003497          	auipc	s1,0x3
    80003724:	5b048493          	addi	s1,s1,1456 # 80006cd0 <pr>
    80003728:	00048513          	mv	a0,s1
    8000372c:	00002597          	auipc	a1,0x2
    80003730:	aec58593          	addi	a1,a1,-1300 # 80005218 <CONSOLE_STATUS+0x208>
    80003734:	00000097          	auipc	ra,0x0
    80003738:	5f4080e7          	jalr	1524(ra) # 80003d28 <initlock>
    8000373c:	01813083          	ld	ra,24(sp)
    80003740:	01013403          	ld	s0,16(sp)
    80003744:	0004ac23          	sw	zero,24(s1)
    80003748:	00813483          	ld	s1,8(sp)
    8000374c:	02010113          	addi	sp,sp,32
    80003750:	00008067          	ret

0000000080003754 <uartinit>:
    80003754:	ff010113          	addi	sp,sp,-16
    80003758:	00813423          	sd	s0,8(sp)
    8000375c:	01010413          	addi	s0,sp,16
    80003760:	100007b7          	lui	a5,0x10000
    80003764:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003768:	f8000713          	li	a4,-128
    8000376c:	00e781a3          	sb	a4,3(a5)
    80003770:	00300713          	li	a4,3
    80003774:	00e78023          	sb	a4,0(a5)
    80003778:	000780a3          	sb	zero,1(a5)
    8000377c:	00e781a3          	sb	a4,3(a5)
    80003780:	00700693          	li	a3,7
    80003784:	00d78123          	sb	a3,2(a5)
    80003788:	00e780a3          	sb	a4,1(a5)
    8000378c:	00813403          	ld	s0,8(sp)
    80003790:	01010113          	addi	sp,sp,16
    80003794:	00008067          	ret

0000000080003798 <uartputc>:
    80003798:	00002797          	auipc	a5,0x2
    8000379c:	2907a783          	lw	a5,656(a5) # 80005a28 <panicked>
    800037a0:	00078463          	beqz	a5,800037a8 <uartputc+0x10>
    800037a4:	0000006f          	j	800037a4 <uartputc+0xc>
    800037a8:	fd010113          	addi	sp,sp,-48
    800037ac:	02813023          	sd	s0,32(sp)
    800037b0:	00913c23          	sd	s1,24(sp)
    800037b4:	01213823          	sd	s2,16(sp)
    800037b8:	01313423          	sd	s3,8(sp)
    800037bc:	02113423          	sd	ra,40(sp)
    800037c0:	03010413          	addi	s0,sp,48
    800037c4:	00002917          	auipc	s2,0x2
    800037c8:	26c90913          	addi	s2,s2,620 # 80005a30 <uart_tx_r>
    800037cc:	00093783          	ld	a5,0(s2)
    800037d0:	00002497          	auipc	s1,0x2
    800037d4:	26848493          	addi	s1,s1,616 # 80005a38 <uart_tx_w>
    800037d8:	0004b703          	ld	a4,0(s1)
    800037dc:	02078693          	addi	a3,a5,32
    800037e0:	00050993          	mv	s3,a0
    800037e4:	02e69c63          	bne	a3,a4,8000381c <uartputc+0x84>
    800037e8:	00001097          	auipc	ra,0x1
    800037ec:	834080e7          	jalr	-1996(ra) # 8000401c <push_on>
    800037f0:	00093783          	ld	a5,0(s2)
    800037f4:	0004b703          	ld	a4,0(s1)
    800037f8:	02078793          	addi	a5,a5,32
    800037fc:	00e79463          	bne	a5,a4,80003804 <uartputc+0x6c>
    80003800:	0000006f          	j	80003800 <uartputc+0x68>
    80003804:	00001097          	auipc	ra,0x1
    80003808:	88c080e7          	jalr	-1908(ra) # 80004090 <pop_on>
    8000380c:	00093783          	ld	a5,0(s2)
    80003810:	0004b703          	ld	a4,0(s1)
    80003814:	02078693          	addi	a3,a5,32
    80003818:	fce688e3          	beq	a3,a4,800037e8 <uartputc+0x50>
    8000381c:	01f77693          	andi	a3,a4,31
    80003820:	00003597          	auipc	a1,0x3
    80003824:	4d058593          	addi	a1,a1,1232 # 80006cf0 <uart_tx_buf>
    80003828:	00d586b3          	add	a3,a1,a3
    8000382c:	00170713          	addi	a4,a4,1
    80003830:	01368023          	sb	s3,0(a3)
    80003834:	00e4b023          	sd	a4,0(s1)
    80003838:	10000637          	lui	a2,0x10000
    8000383c:	02f71063          	bne	a4,a5,8000385c <uartputc+0xc4>
    80003840:	0340006f          	j	80003874 <uartputc+0xdc>
    80003844:	00074703          	lbu	a4,0(a4)
    80003848:	00f93023          	sd	a5,0(s2)
    8000384c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003850:	00093783          	ld	a5,0(s2)
    80003854:	0004b703          	ld	a4,0(s1)
    80003858:	00f70e63          	beq	a4,a5,80003874 <uartputc+0xdc>
    8000385c:	00564683          	lbu	a3,5(a2)
    80003860:	01f7f713          	andi	a4,a5,31
    80003864:	00e58733          	add	a4,a1,a4
    80003868:	0206f693          	andi	a3,a3,32
    8000386c:	00178793          	addi	a5,a5,1
    80003870:	fc069ae3          	bnez	a3,80003844 <uartputc+0xac>
    80003874:	02813083          	ld	ra,40(sp)
    80003878:	02013403          	ld	s0,32(sp)
    8000387c:	01813483          	ld	s1,24(sp)
    80003880:	01013903          	ld	s2,16(sp)
    80003884:	00813983          	ld	s3,8(sp)
    80003888:	03010113          	addi	sp,sp,48
    8000388c:	00008067          	ret

0000000080003890 <uartputc_sync>:
    80003890:	ff010113          	addi	sp,sp,-16
    80003894:	00813423          	sd	s0,8(sp)
    80003898:	01010413          	addi	s0,sp,16
    8000389c:	00002717          	auipc	a4,0x2
    800038a0:	18c72703          	lw	a4,396(a4) # 80005a28 <panicked>
    800038a4:	02071663          	bnez	a4,800038d0 <uartputc_sync+0x40>
    800038a8:	00050793          	mv	a5,a0
    800038ac:	100006b7          	lui	a3,0x10000
    800038b0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    800038b4:	02077713          	andi	a4,a4,32
    800038b8:	fe070ce3          	beqz	a4,800038b0 <uartputc_sync+0x20>
    800038bc:	0ff7f793          	andi	a5,a5,255
    800038c0:	00f68023          	sb	a5,0(a3)
    800038c4:	00813403          	ld	s0,8(sp)
    800038c8:	01010113          	addi	sp,sp,16
    800038cc:	00008067          	ret
    800038d0:	0000006f          	j	800038d0 <uartputc_sync+0x40>

00000000800038d4 <uartstart>:
    800038d4:	ff010113          	addi	sp,sp,-16
    800038d8:	00813423          	sd	s0,8(sp)
    800038dc:	01010413          	addi	s0,sp,16
    800038e0:	00002617          	auipc	a2,0x2
    800038e4:	15060613          	addi	a2,a2,336 # 80005a30 <uart_tx_r>
    800038e8:	00002517          	auipc	a0,0x2
    800038ec:	15050513          	addi	a0,a0,336 # 80005a38 <uart_tx_w>
    800038f0:	00063783          	ld	a5,0(a2)
    800038f4:	00053703          	ld	a4,0(a0)
    800038f8:	04f70263          	beq	a4,a5,8000393c <uartstart+0x68>
    800038fc:	100005b7          	lui	a1,0x10000
    80003900:	00003817          	auipc	a6,0x3
    80003904:	3f080813          	addi	a6,a6,1008 # 80006cf0 <uart_tx_buf>
    80003908:	01c0006f          	j	80003924 <uartstart+0x50>
    8000390c:	0006c703          	lbu	a4,0(a3)
    80003910:	00f63023          	sd	a5,0(a2)
    80003914:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003918:	00063783          	ld	a5,0(a2)
    8000391c:	00053703          	ld	a4,0(a0)
    80003920:	00f70e63          	beq	a4,a5,8000393c <uartstart+0x68>
    80003924:	01f7f713          	andi	a4,a5,31
    80003928:	00e806b3          	add	a3,a6,a4
    8000392c:	0055c703          	lbu	a4,5(a1)
    80003930:	00178793          	addi	a5,a5,1
    80003934:	02077713          	andi	a4,a4,32
    80003938:	fc071ae3          	bnez	a4,8000390c <uartstart+0x38>
    8000393c:	00813403          	ld	s0,8(sp)
    80003940:	01010113          	addi	sp,sp,16
    80003944:	00008067          	ret

0000000080003948 <uartgetc>:
    80003948:	ff010113          	addi	sp,sp,-16
    8000394c:	00813423          	sd	s0,8(sp)
    80003950:	01010413          	addi	s0,sp,16
    80003954:	10000737          	lui	a4,0x10000
    80003958:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000395c:	0017f793          	andi	a5,a5,1
    80003960:	00078c63          	beqz	a5,80003978 <uartgetc+0x30>
    80003964:	00074503          	lbu	a0,0(a4)
    80003968:	0ff57513          	andi	a0,a0,255
    8000396c:	00813403          	ld	s0,8(sp)
    80003970:	01010113          	addi	sp,sp,16
    80003974:	00008067          	ret
    80003978:	fff00513          	li	a0,-1
    8000397c:	ff1ff06f          	j	8000396c <uartgetc+0x24>

0000000080003980 <uartintr>:
    80003980:	100007b7          	lui	a5,0x10000
    80003984:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003988:	0017f793          	andi	a5,a5,1
    8000398c:	0a078463          	beqz	a5,80003a34 <uartintr+0xb4>
    80003990:	fe010113          	addi	sp,sp,-32
    80003994:	00813823          	sd	s0,16(sp)
    80003998:	00913423          	sd	s1,8(sp)
    8000399c:	00113c23          	sd	ra,24(sp)
    800039a0:	02010413          	addi	s0,sp,32
    800039a4:	100004b7          	lui	s1,0x10000
    800039a8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    800039ac:	0ff57513          	andi	a0,a0,255
    800039b0:	fffff097          	auipc	ra,0xfffff
    800039b4:	534080e7          	jalr	1332(ra) # 80002ee4 <consoleintr>
    800039b8:	0054c783          	lbu	a5,5(s1)
    800039bc:	0017f793          	andi	a5,a5,1
    800039c0:	fe0794e3          	bnez	a5,800039a8 <uartintr+0x28>
    800039c4:	00002617          	auipc	a2,0x2
    800039c8:	06c60613          	addi	a2,a2,108 # 80005a30 <uart_tx_r>
    800039cc:	00002517          	auipc	a0,0x2
    800039d0:	06c50513          	addi	a0,a0,108 # 80005a38 <uart_tx_w>
    800039d4:	00063783          	ld	a5,0(a2)
    800039d8:	00053703          	ld	a4,0(a0)
    800039dc:	04f70263          	beq	a4,a5,80003a20 <uartintr+0xa0>
    800039e0:	100005b7          	lui	a1,0x10000
    800039e4:	00003817          	auipc	a6,0x3
    800039e8:	30c80813          	addi	a6,a6,780 # 80006cf0 <uart_tx_buf>
    800039ec:	01c0006f          	j	80003a08 <uartintr+0x88>
    800039f0:	0006c703          	lbu	a4,0(a3)
    800039f4:	00f63023          	sd	a5,0(a2)
    800039f8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800039fc:	00063783          	ld	a5,0(a2)
    80003a00:	00053703          	ld	a4,0(a0)
    80003a04:	00f70e63          	beq	a4,a5,80003a20 <uartintr+0xa0>
    80003a08:	01f7f713          	andi	a4,a5,31
    80003a0c:	00e806b3          	add	a3,a6,a4
    80003a10:	0055c703          	lbu	a4,5(a1)
    80003a14:	00178793          	addi	a5,a5,1
    80003a18:	02077713          	andi	a4,a4,32
    80003a1c:	fc071ae3          	bnez	a4,800039f0 <uartintr+0x70>
    80003a20:	01813083          	ld	ra,24(sp)
    80003a24:	01013403          	ld	s0,16(sp)
    80003a28:	00813483          	ld	s1,8(sp)
    80003a2c:	02010113          	addi	sp,sp,32
    80003a30:	00008067          	ret
    80003a34:	00002617          	auipc	a2,0x2
    80003a38:	ffc60613          	addi	a2,a2,-4 # 80005a30 <uart_tx_r>
    80003a3c:	00002517          	auipc	a0,0x2
    80003a40:	ffc50513          	addi	a0,a0,-4 # 80005a38 <uart_tx_w>
    80003a44:	00063783          	ld	a5,0(a2)
    80003a48:	00053703          	ld	a4,0(a0)
    80003a4c:	04f70263          	beq	a4,a5,80003a90 <uartintr+0x110>
    80003a50:	100005b7          	lui	a1,0x10000
    80003a54:	00003817          	auipc	a6,0x3
    80003a58:	29c80813          	addi	a6,a6,668 # 80006cf0 <uart_tx_buf>
    80003a5c:	01c0006f          	j	80003a78 <uartintr+0xf8>
    80003a60:	0006c703          	lbu	a4,0(a3)
    80003a64:	00f63023          	sd	a5,0(a2)
    80003a68:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003a6c:	00063783          	ld	a5,0(a2)
    80003a70:	00053703          	ld	a4,0(a0)
    80003a74:	02f70063          	beq	a4,a5,80003a94 <uartintr+0x114>
    80003a78:	01f7f713          	andi	a4,a5,31
    80003a7c:	00e806b3          	add	a3,a6,a4
    80003a80:	0055c703          	lbu	a4,5(a1)
    80003a84:	00178793          	addi	a5,a5,1
    80003a88:	02077713          	andi	a4,a4,32
    80003a8c:	fc071ae3          	bnez	a4,80003a60 <uartintr+0xe0>
    80003a90:	00008067          	ret
    80003a94:	00008067          	ret

0000000080003a98 <kinit>:
    80003a98:	fc010113          	addi	sp,sp,-64
    80003a9c:	02913423          	sd	s1,40(sp)
    80003aa0:	fffff7b7          	lui	a5,0xfffff
    80003aa4:	00004497          	auipc	s1,0x4
    80003aa8:	26b48493          	addi	s1,s1,619 # 80007d0f <end+0xfff>
    80003aac:	02813823          	sd	s0,48(sp)
    80003ab0:	01313c23          	sd	s3,24(sp)
    80003ab4:	00f4f4b3          	and	s1,s1,a5
    80003ab8:	02113c23          	sd	ra,56(sp)
    80003abc:	03213023          	sd	s2,32(sp)
    80003ac0:	01413823          	sd	s4,16(sp)
    80003ac4:	01513423          	sd	s5,8(sp)
    80003ac8:	04010413          	addi	s0,sp,64
    80003acc:	000017b7          	lui	a5,0x1
    80003ad0:	01100993          	li	s3,17
    80003ad4:	00f487b3          	add	a5,s1,a5
    80003ad8:	01b99993          	slli	s3,s3,0x1b
    80003adc:	06f9e063          	bltu	s3,a5,80003b3c <kinit+0xa4>
    80003ae0:	00003a97          	auipc	s5,0x3
    80003ae4:	230a8a93          	addi	s5,s5,560 # 80006d10 <end>
    80003ae8:	0754ec63          	bltu	s1,s5,80003b60 <kinit+0xc8>
    80003aec:	0734fa63          	bgeu	s1,s3,80003b60 <kinit+0xc8>
    80003af0:	00088a37          	lui	s4,0x88
    80003af4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80003af8:	00002917          	auipc	s2,0x2
    80003afc:	f4890913          	addi	s2,s2,-184 # 80005a40 <kmem>
    80003b00:	00ca1a13          	slli	s4,s4,0xc
    80003b04:	0140006f          	j	80003b18 <kinit+0x80>
    80003b08:	000017b7          	lui	a5,0x1
    80003b0c:	00f484b3          	add	s1,s1,a5
    80003b10:	0554e863          	bltu	s1,s5,80003b60 <kinit+0xc8>
    80003b14:	0534f663          	bgeu	s1,s3,80003b60 <kinit+0xc8>
    80003b18:	00001637          	lui	a2,0x1
    80003b1c:	00100593          	li	a1,1
    80003b20:	00048513          	mv	a0,s1
    80003b24:	00000097          	auipc	ra,0x0
    80003b28:	5e4080e7          	jalr	1508(ra) # 80004108 <__memset>
    80003b2c:	00093783          	ld	a5,0(s2)
    80003b30:	00f4b023          	sd	a5,0(s1)
    80003b34:	00993023          	sd	s1,0(s2)
    80003b38:	fd4498e3          	bne	s1,s4,80003b08 <kinit+0x70>
    80003b3c:	03813083          	ld	ra,56(sp)
    80003b40:	03013403          	ld	s0,48(sp)
    80003b44:	02813483          	ld	s1,40(sp)
    80003b48:	02013903          	ld	s2,32(sp)
    80003b4c:	01813983          	ld	s3,24(sp)
    80003b50:	01013a03          	ld	s4,16(sp)
    80003b54:	00813a83          	ld	s5,8(sp)
    80003b58:	04010113          	addi	sp,sp,64
    80003b5c:	00008067          	ret
    80003b60:	00001517          	auipc	a0,0x1
    80003b64:	6d850513          	addi	a0,a0,1752 # 80005238 <digits+0x18>
    80003b68:	fffff097          	auipc	ra,0xfffff
    80003b6c:	4b4080e7          	jalr	1204(ra) # 8000301c <panic>

0000000080003b70 <freerange>:
    80003b70:	fc010113          	addi	sp,sp,-64
    80003b74:	000017b7          	lui	a5,0x1
    80003b78:	02913423          	sd	s1,40(sp)
    80003b7c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003b80:	009504b3          	add	s1,a0,s1
    80003b84:	fffff537          	lui	a0,0xfffff
    80003b88:	02813823          	sd	s0,48(sp)
    80003b8c:	02113c23          	sd	ra,56(sp)
    80003b90:	03213023          	sd	s2,32(sp)
    80003b94:	01313c23          	sd	s3,24(sp)
    80003b98:	01413823          	sd	s4,16(sp)
    80003b9c:	01513423          	sd	s5,8(sp)
    80003ba0:	01613023          	sd	s6,0(sp)
    80003ba4:	04010413          	addi	s0,sp,64
    80003ba8:	00a4f4b3          	and	s1,s1,a0
    80003bac:	00f487b3          	add	a5,s1,a5
    80003bb0:	06f5e463          	bltu	a1,a5,80003c18 <freerange+0xa8>
    80003bb4:	00003a97          	auipc	s5,0x3
    80003bb8:	15ca8a93          	addi	s5,s5,348 # 80006d10 <end>
    80003bbc:	0954e263          	bltu	s1,s5,80003c40 <freerange+0xd0>
    80003bc0:	01100993          	li	s3,17
    80003bc4:	01b99993          	slli	s3,s3,0x1b
    80003bc8:	0734fc63          	bgeu	s1,s3,80003c40 <freerange+0xd0>
    80003bcc:	00058a13          	mv	s4,a1
    80003bd0:	00002917          	auipc	s2,0x2
    80003bd4:	e7090913          	addi	s2,s2,-400 # 80005a40 <kmem>
    80003bd8:	00002b37          	lui	s6,0x2
    80003bdc:	0140006f          	j	80003bf0 <freerange+0x80>
    80003be0:	000017b7          	lui	a5,0x1
    80003be4:	00f484b3          	add	s1,s1,a5
    80003be8:	0554ec63          	bltu	s1,s5,80003c40 <freerange+0xd0>
    80003bec:	0534fa63          	bgeu	s1,s3,80003c40 <freerange+0xd0>
    80003bf0:	00001637          	lui	a2,0x1
    80003bf4:	00100593          	li	a1,1
    80003bf8:	00048513          	mv	a0,s1
    80003bfc:	00000097          	auipc	ra,0x0
    80003c00:	50c080e7          	jalr	1292(ra) # 80004108 <__memset>
    80003c04:	00093703          	ld	a4,0(s2)
    80003c08:	016487b3          	add	a5,s1,s6
    80003c0c:	00e4b023          	sd	a4,0(s1)
    80003c10:	00993023          	sd	s1,0(s2)
    80003c14:	fcfa76e3          	bgeu	s4,a5,80003be0 <freerange+0x70>
    80003c18:	03813083          	ld	ra,56(sp)
    80003c1c:	03013403          	ld	s0,48(sp)
    80003c20:	02813483          	ld	s1,40(sp)
    80003c24:	02013903          	ld	s2,32(sp)
    80003c28:	01813983          	ld	s3,24(sp)
    80003c2c:	01013a03          	ld	s4,16(sp)
    80003c30:	00813a83          	ld	s5,8(sp)
    80003c34:	00013b03          	ld	s6,0(sp)
    80003c38:	04010113          	addi	sp,sp,64
    80003c3c:	00008067          	ret
    80003c40:	00001517          	auipc	a0,0x1
    80003c44:	5f850513          	addi	a0,a0,1528 # 80005238 <digits+0x18>
    80003c48:	fffff097          	auipc	ra,0xfffff
    80003c4c:	3d4080e7          	jalr	980(ra) # 8000301c <panic>

0000000080003c50 <kfree>:
    80003c50:	fe010113          	addi	sp,sp,-32
    80003c54:	00813823          	sd	s0,16(sp)
    80003c58:	00113c23          	sd	ra,24(sp)
    80003c5c:	00913423          	sd	s1,8(sp)
    80003c60:	02010413          	addi	s0,sp,32
    80003c64:	03451793          	slli	a5,a0,0x34
    80003c68:	04079c63          	bnez	a5,80003cc0 <kfree+0x70>
    80003c6c:	00003797          	auipc	a5,0x3
    80003c70:	0a478793          	addi	a5,a5,164 # 80006d10 <end>
    80003c74:	00050493          	mv	s1,a0
    80003c78:	04f56463          	bltu	a0,a5,80003cc0 <kfree+0x70>
    80003c7c:	01100793          	li	a5,17
    80003c80:	01b79793          	slli	a5,a5,0x1b
    80003c84:	02f57e63          	bgeu	a0,a5,80003cc0 <kfree+0x70>
    80003c88:	00001637          	lui	a2,0x1
    80003c8c:	00100593          	li	a1,1
    80003c90:	00000097          	auipc	ra,0x0
    80003c94:	478080e7          	jalr	1144(ra) # 80004108 <__memset>
    80003c98:	00002797          	auipc	a5,0x2
    80003c9c:	da878793          	addi	a5,a5,-600 # 80005a40 <kmem>
    80003ca0:	0007b703          	ld	a4,0(a5)
    80003ca4:	01813083          	ld	ra,24(sp)
    80003ca8:	01013403          	ld	s0,16(sp)
    80003cac:	00e4b023          	sd	a4,0(s1)
    80003cb0:	0097b023          	sd	s1,0(a5)
    80003cb4:	00813483          	ld	s1,8(sp)
    80003cb8:	02010113          	addi	sp,sp,32
    80003cbc:	00008067          	ret
    80003cc0:	00001517          	auipc	a0,0x1
    80003cc4:	57850513          	addi	a0,a0,1400 # 80005238 <digits+0x18>
    80003cc8:	fffff097          	auipc	ra,0xfffff
    80003ccc:	354080e7          	jalr	852(ra) # 8000301c <panic>

0000000080003cd0 <kalloc>:
    80003cd0:	fe010113          	addi	sp,sp,-32
    80003cd4:	00813823          	sd	s0,16(sp)
    80003cd8:	00913423          	sd	s1,8(sp)
    80003cdc:	00113c23          	sd	ra,24(sp)
    80003ce0:	02010413          	addi	s0,sp,32
    80003ce4:	00002797          	auipc	a5,0x2
    80003ce8:	d5c78793          	addi	a5,a5,-676 # 80005a40 <kmem>
    80003cec:	0007b483          	ld	s1,0(a5)
    80003cf0:	02048063          	beqz	s1,80003d10 <kalloc+0x40>
    80003cf4:	0004b703          	ld	a4,0(s1)
    80003cf8:	00001637          	lui	a2,0x1
    80003cfc:	00500593          	li	a1,5
    80003d00:	00048513          	mv	a0,s1
    80003d04:	00e7b023          	sd	a4,0(a5)
    80003d08:	00000097          	auipc	ra,0x0
    80003d0c:	400080e7          	jalr	1024(ra) # 80004108 <__memset>
    80003d10:	01813083          	ld	ra,24(sp)
    80003d14:	01013403          	ld	s0,16(sp)
    80003d18:	00048513          	mv	a0,s1
    80003d1c:	00813483          	ld	s1,8(sp)
    80003d20:	02010113          	addi	sp,sp,32
    80003d24:	00008067          	ret

0000000080003d28 <initlock>:
    80003d28:	ff010113          	addi	sp,sp,-16
    80003d2c:	00813423          	sd	s0,8(sp)
    80003d30:	01010413          	addi	s0,sp,16
    80003d34:	00813403          	ld	s0,8(sp)
    80003d38:	00b53423          	sd	a1,8(a0)
    80003d3c:	00052023          	sw	zero,0(a0)
    80003d40:	00053823          	sd	zero,16(a0)
    80003d44:	01010113          	addi	sp,sp,16
    80003d48:	00008067          	ret

0000000080003d4c <acquire>:
    80003d4c:	fe010113          	addi	sp,sp,-32
    80003d50:	00813823          	sd	s0,16(sp)
    80003d54:	00913423          	sd	s1,8(sp)
    80003d58:	00113c23          	sd	ra,24(sp)
    80003d5c:	01213023          	sd	s2,0(sp)
    80003d60:	02010413          	addi	s0,sp,32
    80003d64:	00050493          	mv	s1,a0
    80003d68:	10002973          	csrr	s2,sstatus
    80003d6c:	100027f3          	csrr	a5,sstatus
    80003d70:	ffd7f793          	andi	a5,a5,-3
    80003d74:	10079073          	csrw	sstatus,a5
    80003d78:	fffff097          	auipc	ra,0xfffff
    80003d7c:	8e4080e7          	jalr	-1820(ra) # 8000265c <mycpu>
    80003d80:	07852783          	lw	a5,120(a0)
    80003d84:	06078e63          	beqz	a5,80003e00 <acquire+0xb4>
    80003d88:	fffff097          	auipc	ra,0xfffff
    80003d8c:	8d4080e7          	jalr	-1836(ra) # 8000265c <mycpu>
    80003d90:	07852783          	lw	a5,120(a0)
    80003d94:	0004a703          	lw	a4,0(s1)
    80003d98:	0017879b          	addiw	a5,a5,1
    80003d9c:	06f52c23          	sw	a5,120(a0)
    80003da0:	04071063          	bnez	a4,80003de0 <acquire+0x94>
    80003da4:	00100713          	li	a4,1
    80003da8:	00070793          	mv	a5,a4
    80003dac:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003db0:	0007879b          	sext.w	a5,a5
    80003db4:	fe079ae3          	bnez	a5,80003da8 <acquire+0x5c>
    80003db8:	0ff0000f          	fence
    80003dbc:	fffff097          	auipc	ra,0xfffff
    80003dc0:	8a0080e7          	jalr	-1888(ra) # 8000265c <mycpu>
    80003dc4:	01813083          	ld	ra,24(sp)
    80003dc8:	01013403          	ld	s0,16(sp)
    80003dcc:	00a4b823          	sd	a0,16(s1)
    80003dd0:	00013903          	ld	s2,0(sp)
    80003dd4:	00813483          	ld	s1,8(sp)
    80003dd8:	02010113          	addi	sp,sp,32
    80003ddc:	00008067          	ret
    80003de0:	0104b903          	ld	s2,16(s1)
    80003de4:	fffff097          	auipc	ra,0xfffff
    80003de8:	878080e7          	jalr	-1928(ra) # 8000265c <mycpu>
    80003dec:	faa91ce3          	bne	s2,a0,80003da4 <acquire+0x58>
    80003df0:	00001517          	auipc	a0,0x1
    80003df4:	45050513          	addi	a0,a0,1104 # 80005240 <digits+0x20>
    80003df8:	fffff097          	auipc	ra,0xfffff
    80003dfc:	224080e7          	jalr	548(ra) # 8000301c <panic>
    80003e00:	00195913          	srli	s2,s2,0x1
    80003e04:	fffff097          	auipc	ra,0xfffff
    80003e08:	858080e7          	jalr	-1960(ra) # 8000265c <mycpu>
    80003e0c:	00197913          	andi	s2,s2,1
    80003e10:	07252e23          	sw	s2,124(a0)
    80003e14:	f75ff06f          	j	80003d88 <acquire+0x3c>

0000000080003e18 <release>:
    80003e18:	fe010113          	addi	sp,sp,-32
    80003e1c:	00813823          	sd	s0,16(sp)
    80003e20:	00113c23          	sd	ra,24(sp)
    80003e24:	00913423          	sd	s1,8(sp)
    80003e28:	01213023          	sd	s2,0(sp)
    80003e2c:	02010413          	addi	s0,sp,32
    80003e30:	00052783          	lw	a5,0(a0)
    80003e34:	00079a63          	bnez	a5,80003e48 <release+0x30>
    80003e38:	00001517          	auipc	a0,0x1
    80003e3c:	41050513          	addi	a0,a0,1040 # 80005248 <digits+0x28>
    80003e40:	fffff097          	auipc	ra,0xfffff
    80003e44:	1dc080e7          	jalr	476(ra) # 8000301c <panic>
    80003e48:	01053903          	ld	s2,16(a0)
    80003e4c:	00050493          	mv	s1,a0
    80003e50:	fffff097          	auipc	ra,0xfffff
    80003e54:	80c080e7          	jalr	-2036(ra) # 8000265c <mycpu>
    80003e58:	fea910e3          	bne	s2,a0,80003e38 <release+0x20>
    80003e5c:	0004b823          	sd	zero,16(s1)
    80003e60:	0ff0000f          	fence
    80003e64:	0f50000f          	fence	iorw,ow
    80003e68:	0804a02f          	amoswap.w	zero,zero,(s1)
    80003e6c:	ffffe097          	auipc	ra,0xffffe
    80003e70:	7f0080e7          	jalr	2032(ra) # 8000265c <mycpu>
    80003e74:	100027f3          	csrr	a5,sstatus
    80003e78:	0027f793          	andi	a5,a5,2
    80003e7c:	04079a63          	bnez	a5,80003ed0 <release+0xb8>
    80003e80:	07852783          	lw	a5,120(a0)
    80003e84:	02f05e63          	blez	a5,80003ec0 <release+0xa8>
    80003e88:	fff7871b          	addiw	a4,a5,-1
    80003e8c:	06e52c23          	sw	a4,120(a0)
    80003e90:	00071c63          	bnez	a4,80003ea8 <release+0x90>
    80003e94:	07c52783          	lw	a5,124(a0)
    80003e98:	00078863          	beqz	a5,80003ea8 <release+0x90>
    80003e9c:	100027f3          	csrr	a5,sstatus
    80003ea0:	0027e793          	ori	a5,a5,2
    80003ea4:	10079073          	csrw	sstatus,a5
    80003ea8:	01813083          	ld	ra,24(sp)
    80003eac:	01013403          	ld	s0,16(sp)
    80003eb0:	00813483          	ld	s1,8(sp)
    80003eb4:	00013903          	ld	s2,0(sp)
    80003eb8:	02010113          	addi	sp,sp,32
    80003ebc:	00008067          	ret
    80003ec0:	00001517          	auipc	a0,0x1
    80003ec4:	3a850513          	addi	a0,a0,936 # 80005268 <digits+0x48>
    80003ec8:	fffff097          	auipc	ra,0xfffff
    80003ecc:	154080e7          	jalr	340(ra) # 8000301c <panic>
    80003ed0:	00001517          	auipc	a0,0x1
    80003ed4:	38050513          	addi	a0,a0,896 # 80005250 <digits+0x30>
    80003ed8:	fffff097          	auipc	ra,0xfffff
    80003edc:	144080e7          	jalr	324(ra) # 8000301c <panic>

0000000080003ee0 <holding>:
    80003ee0:	00052783          	lw	a5,0(a0)
    80003ee4:	00079663          	bnez	a5,80003ef0 <holding+0x10>
    80003ee8:	00000513          	li	a0,0
    80003eec:	00008067          	ret
    80003ef0:	fe010113          	addi	sp,sp,-32
    80003ef4:	00813823          	sd	s0,16(sp)
    80003ef8:	00913423          	sd	s1,8(sp)
    80003efc:	00113c23          	sd	ra,24(sp)
    80003f00:	02010413          	addi	s0,sp,32
    80003f04:	01053483          	ld	s1,16(a0)
    80003f08:	ffffe097          	auipc	ra,0xffffe
    80003f0c:	754080e7          	jalr	1876(ra) # 8000265c <mycpu>
    80003f10:	01813083          	ld	ra,24(sp)
    80003f14:	01013403          	ld	s0,16(sp)
    80003f18:	40a48533          	sub	a0,s1,a0
    80003f1c:	00153513          	seqz	a0,a0
    80003f20:	00813483          	ld	s1,8(sp)
    80003f24:	02010113          	addi	sp,sp,32
    80003f28:	00008067          	ret

0000000080003f2c <push_off>:
    80003f2c:	fe010113          	addi	sp,sp,-32
    80003f30:	00813823          	sd	s0,16(sp)
    80003f34:	00113c23          	sd	ra,24(sp)
    80003f38:	00913423          	sd	s1,8(sp)
    80003f3c:	02010413          	addi	s0,sp,32
    80003f40:	100024f3          	csrr	s1,sstatus
    80003f44:	100027f3          	csrr	a5,sstatus
    80003f48:	ffd7f793          	andi	a5,a5,-3
    80003f4c:	10079073          	csrw	sstatus,a5
    80003f50:	ffffe097          	auipc	ra,0xffffe
    80003f54:	70c080e7          	jalr	1804(ra) # 8000265c <mycpu>
    80003f58:	07852783          	lw	a5,120(a0)
    80003f5c:	02078663          	beqz	a5,80003f88 <push_off+0x5c>
    80003f60:	ffffe097          	auipc	ra,0xffffe
    80003f64:	6fc080e7          	jalr	1788(ra) # 8000265c <mycpu>
    80003f68:	07852783          	lw	a5,120(a0)
    80003f6c:	01813083          	ld	ra,24(sp)
    80003f70:	01013403          	ld	s0,16(sp)
    80003f74:	0017879b          	addiw	a5,a5,1
    80003f78:	06f52c23          	sw	a5,120(a0)
    80003f7c:	00813483          	ld	s1,8(sp)
    80003f80:	02010113          	addi	sp,sp,32
    80003f84:	00008067          	ret
    80003f88:	0014d493          	srli	s1,s1,0x1
    80003f8c:	ffffe097          	auipc	ra,0xffffe
    80003f90:	6d0080e7          	jalr	1744(ra) # 8000265c <mycpu>
    80003f94:	0014f493          	andi	s1,s1,1
    80003f98:	06952e23          	sw	s1,124(a0)
    80003f9c:	fc5ff06f          	j	80003f60 <push_off+0x34>

0000000080003fa0 <pop_off>:
    80003fa0:	ff010113          	addi	sp,sp,-16
    80003fa4:	00813023          	sd	s0,0(sp)
    80003fa8:	00113423          	sd	ra,8(sp)
    80003fac:	01010413          	addi	s0,sp,16
    80003fb0:	ffffe097          	auipc	ra,0xffffe
    80003fb4:	6ac080e7          	jalr	1708(ra) # 8000265c <mycpu>
    80003fb8:	100027f3          	csrr	a5,sstatus
    80003fbc:	0027f793          	andi	a5,a5,2
    80003fc0:	04079663          	bnez	a5,8000400c <pop_off+0x6c>
    80003fc4:	07852783          	lw	a5,120(a0)
    80003fc8:	02f05a63          	blez	a5,80003ffc <pop_off+0x5c>
    80003fcc:	fff7871b          	addiw	a4,a5,-1
    80003fd0:	06e52c23          	sw	a4,120(a0)
    80003fd4:	00071c63          	bnez	a4,80003fec <pop_off+0x4c>
    80003fd8:	07c52783          	lw	a5,124(a0)
    80003fdc:	00078863          	beqz	a5,80003fec <pop_off+0x4c>
    80003fe0:	100027f3          	csrr	a5,sstatus
    80003fe4:	0027e793          	ori	a5,a5,2
    80003fe8:	10079073          	csrw	sstatus,a5
    80003fec:	00813083          	ld	ra,8(sp)
    80003ff0:	00013403          	ld	s0,0(sp)
    80003ff4:	01010113          	addi	sp,sp,16
    80003ff8:	00008067          	ret
    80003ffc:	00001517          	auipc	a0,0x1
    80004000:	26c50513          	addi	a0,a0,620 # 80005268 <digits+0x48>
    80004004:	fffff097          	auipc	ra,0xfffff
    80004008:	018080e7          	jalr	24(ra) # 8000301c <panic>
    8000400c:	00001517          	auipc	a0,0x1
    80004010:	24450513          	addi	a0,a0,580 # 80005250 <digits+0x30>
    80004014:	fffff097          	auipc	ra,0xfffff
    80004018:	008080e7          	jalr	8(ra) # 8000301c <panic>

000000008000401c <push_on>:
    8000401c:	fe010113          	addi	sp,sp,-32
    80004020:	00813823          	sd	s0,16(sp)
    80004024:	00113c23          	sd	ra,24(sp)
    80004028:	00913423          	sd	s1,8(sp)
    8000402c:	02010413          	addi	s0,sp,32
    80004030:	100024f3          	csrr	s1,sstatus
    80004034:	100027f3          	csrr	a5,sstatus
    80004038:	0027e793          	ori	a5,a5,2
    8000403c:	10079073          	csrw	sstatus,a5
    80004040:	ffffe097          	auipc	ra,0xffffe
    80004044:	61c080e7          	jalr	1564(ra) # 8000265c <mycpu>
    80004048:	07852783          	lw	a5,120(a0)
    8000404c:	02078663          	beqz	a5,80004078 <push_on+0x5c>
    80004050:	ffffe097          	auipc	ra,0xffffe
    80004054:	60c080e7          	jalr	1548(ra) # 8000265c <mycpu>
    80004058:	07852783          	lw	a5,120(a0)
    8000405c:	01813083          	ld	ra,24(sp)
    80004060:	01013403          	ld	s0,16(sp)
    80004064:	0017879b          	addiw	a5,a5,1
    80004068:	06f52c23          	sw	a5,120(a0)
    8000406c:	00813483          	ld	s1,8(sp)
    80004070:	02010113          	addi	sp,sp,32
    80004074:	00008067          	ret
    80004078:	0014d493          	srli	s1,s1,0x1
    8000407c:	ffffe097          	auipc	ra,0xffffe
    80004080:	5e0080e7          	jalr	1504(ra) # 8000265c <mycpu>
    80004084:	0014f493          	andi	s1,s1,1
    80004088:	06952e23          	sw	s1,124(a0)
    8000408c:	fc5ff06f          	j	80004050 <push_on+0x34>

0000000080004090 <pop_on>:
    80004090:	ff010113          	addi	sp,sp,-16
    80004094:	00813023          	sd	s0,0(sp)
    80004098:	00113423          	sd	ra,8(sp)
    8000409c:	01010413          	addi	s0,sp,16
    800040a0:	ffffe097          	auipc	ra,0xffffe
    800040a4:	5bc080e7          	jalr	1468(ra) # 8000265c <mycpu>
    800040a8:	100027f3          	csrr	a5,sstatus
    800040ac:	0027f793          	andi	a5,a5,2
    800040b0:	04078463          	beqz	a5,800040f8 <pop_on+0x68>
    800040b4:	07852783          	lw	a5,120(a0)
    800040b8:	02f05863          	blez	a5,800040e8 <pop_on+0x58>
    800040bc:	fff7879b          	addiw	a5,a5,-1
    800040c0:	06f52c23          	sw	a5,120(a0)
    800040c4:	07853783          	ld	a5,120(a0)
    800040c8:	00079863          	bnez	a5,800040d8 <pop_on+0x48>
    800040cc:	100027f3          	csrr	a5,sstatus
    800040d0:	ffd7f793          	andi	a5,a5,-3
    800040d4:	10079073          	csrw	sstatus,a5
    800040d8:	00813083          	ld	ra,8(sp)
    800040dc:	00013403          	ld	s0,0(sp)
    800040e0:	01010113          	addi	sp,sp,16
    800040e4:	00008067          	ret
    800040e8:	00001517          	auipc	a0,0x1
    800040ec:	1a850513          	addi	a0,a0,424 # 80005290 <digits+0x70>
    800040f0:	fffff097          	auipc	ra,0xfffff
    800040f4:	f2c080e7          	jalr	-212(ra) # 8000301c <panic>
    800040f8:	00001517          	auipc	a0,0x1
    800040fc:	17850513          	addi	a0,a0,376 # 80005270 <digits+0x50>
    80004100:	fffff097          	auipc	ra,0xfffff
    80004104:	f1c080e7          	jalr	-228(ra) # 8000301c <panic>

0000000080004108 <__memset>:
    80004108:	ff010113          	addi	sp,sp,-16
    8000410c:	00813423          	sd	s0,8(sp)
    80004110:	01010413          	addi	s0,sp,16
    80004114:	1a060e63          	beqz	a2,800042d0 <__memset+0x1c8>
    80004118:	40a007b3          	neg	a5,a0
    8000411c:	0077f793          	andi	a5,a5,7
    80004120:	00778693          	addi	a3,a5,7
    80004124:	00b00813          	li	a6,11
    80004128:	0ff5f593          	andi	a1,a1,255
    8000412c:	fff6071b          	addiw	a4,a2,-1
    80004130:	1b06e663          	bltu	a3,a6,800042dc <__memset+0x1d4>
    80004134:	1cd76463          	bltu	a4,a3,800042fc <__memset+0x1f4>
    80004138:	1a078e63          	beqz	a5,800042f4 <__memset+0x1ec>
    8000413c:	00b50023          	sb	a1,0(a0)
    80004140:	00100713          	li	a4,1
    80004144:	1ae78463          	beq	a5,a4,800042ec <__memset+0x1e4>
    80004148:	00b500a3          	sb	a1,1(a0)
    8000414c:	00200713          	li	a4,2
    80004150:	1ae78a63          	beq	a5,a4,80004304 <__memset+0x1fc>
    80004154:	00b50123          	sb	a1,2(a0)
    80004158:	00300713          	li	a4,3
    8000415c:	18e78463          	beq	a5,a4,800042e4 <__memset+0x1dc>
    80004160:	00b501a3          	sb	a1,3(a0)
    80004164:	00400713          	li	a4,4
    80004168:	1ae78263          	beq	a5,a4,8000430c <__memset+0x204>
    8000416c:	00b50223          	sb	a1,4(a0)
    80004170:	00500713          	li	a4,5
    80004174:	1ae78063          	beq	a5,a4,80004314 <__memset+0x20c>
    80004178:	00b502a3          	sb	a1,5(a0)
    8000417c:	00700713          	li	a4,7
    80004180:	18e79e63          	bne	a5,a4,8000431c <__memset+0x214>
    80004184:	00b50323          	sb	a1,6(a0)
    80004188:	00700e93          	li	t4,7
    8000418c:	00859713          	slli	a4,a1,0x8
    80004190:	00e5e733          	or	a4,a1,a4
    80004194:	01059e13          	slli	t3,a1,0x10
    80004198:	01c76e33          	or	t3,a4,t3
    8000419c:	01859313          	slli	t1,a1,0x18
    800041a0:	006e6333          	or	t1,t3,t1
    800041a4:	02059893          	slli	a7,a1,0x20
    800041a8:	40f60e3b          	subw	t3,a2,a5
    800041ac:	011368b3          	or	a7,t1,a7
    800041b0:	02859813          	slli	a6,a1,0x28
    800041b4:	0108e833          	or	a6,a7,a6
    800041b8:	03059693          	slli	a3,a1,0x30
    800041bc:	003e589b          	srliw	a7,t3,0x3
    800041c0:	00d866b3          	or	a3,a6,a3
    800041c4:	03859713          	slli	a4,a1,0x38
    800041c8:	00389813          	slli	a6,a7,0x3
    800041cc:	00f507b3          	add	a5,a0,a5
    800041d0:	00e6e733          	or	a4,a3,a4
    800041d4:	000e089b          	sext.w	a7,t3
    800041d8:	00f806b3          	add	a3,a6,a5
    800041dc:	00e7b023          	sd	a4,0(a5)
    800041e0:	00878793          	addi	a5,a5,8
    800041e4:	fed79ce3          	bne	a5,a3,800041dc <__memset+0xd4>
    800041e8:	ff8e7793          	andi	a5,t3,-8
    800041ec:	0007871b          	sext.w	a4,a5
    800041f0:	01d787bb          	addw	a5,a5,t4
    800041f4:	0ce88e63          	beq	a7,a4,800042d0 <__memset+0x1c8>
    800041f8:	00f50733          	add	a4,a0,a5
    800041fc:	00b70023          	sb	a1,0(a4)
    80004200:	0017871b          	addiw	a4,a5,1
    80004204:	0cc77663          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004208:	00e50733          	add	a4,a0,a4
    8000420c:	00b70023          	sb	a1,0(a4)
    80004210:	0027871b          	addiw	a4,a5,2
    80004214:	0ac77e63          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004218:	00e50733          	add	a4,a0,a4
    8000421c:	00b70023          	sb	a1,0(a4)
    80004220:	0037871b          	addiw	a4,a5,3
    80004224:	0ac77663          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004228:	00e50733          	add	a4,a0,a4
    8000422c:	00b70023          	sb	a1,0(a4)
    80004230:	0047871b          	addiw	a4,a5,4
    80004234:	08c77e63          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004238:	00e50733          	add	a4,a0,a4
    8000423c:	00b70023          	sb	a1,0(a4)
    80004240:	0057871b          	addiw	a4,a5,5
    80004244:	08c77663          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004248:	00e50733          	add	a4,a0,a4
    8000424c:	00b70023          	sb	a1,0(a4)
    80004250:	0067871b          	addiw	a4,a5,6
    80004254:	06c77e63          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004258:	00e50733          	add	a4,a0,a4
    8000425c:	00b70023          	sb	a1,0(a4)
    80004260:	0077871b          	addiw	a4,a5,7
    80004264:	06c77663          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004268:	00e50733          	add	a4,a0,a4
    8000426c:	00b70023          	sb	a1,0(a4)
    80004270:	0087871b          	addiw	a4,a5,8
    80004274:	04c77e63          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004278:	00e50733          	add	a4,a0,a4
    8000427c:	00b70023          	sb	a1,0(a4)
    80004280:	0097871b          	addiw	a4,a5,9
    80004284:	04c77663          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004288:	00e50733          	add	a4,a0,a4
    8000428c:	00b70023          	sb	a1,0(a4)
    80004290:	00a7871b          	addiw	a4,a5,10
    80004294:	02c77e63          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    80004298:	00e50733          	add	a4,a0,a4
    8000429c:	00b70023          	sb	a1,0(a4)
    800042a0:	00b7871b          	addiw	a4,a5,11
    800042a4:	02c77663          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    800042a8:	00e50733          	add	a4,a0,a4
    800042ac:	00b70023          	sb	a1,0(a4)
    800042b0:	00c7871b          	addiw	a4,a5,12
    800042b4:	00c77e63          	bgeu	a4,a2,800042d0 <__memset+0x1c8>
    800042b8:	00e50733          	add	a4,a0,a4
    800042bc:	00b70023          	sb	a1,0(a4)
    800042c0:	00d7879b          	addiw	a5,a5,13
    800042c4:	00c7f663          	bgeu	a5,a2,800042d0 <__memset+0x1c8>
    800042c8:	00f507b3          	add	a5,a0,a5
    800042cc:	00b78023          	sb	a1,0(a5)
    800042d0:	00813403          	ld	s0,8(sp)
    800042d4:	01010113          	addi	sp,sp,16
    800042d8:	00008067          	ret
    800042dc:	00b00693          	li	a3,11
    800042e0:	e55ff06f          	j	80004134 <__memset+0x2c>
    800042e4:	00300e93          	li	t4,3
    800042e8:	ea5ff06f          	j	8000418c <__memset+0x84>
    800042ec:	00100e93          	li	t4,1
    800042f0:	e9dff06f          	j	8000418c <__memset+0x84>
    800042f4:	00000e93          	li	t4,0
    800042f8:	e95ff06f          	j	8000418c <__memset+0x84>
    800042fc:	00000793          	li	a5,0
    80004300:	ef9ff06f          	j	800041f8 <__memset+0xf0>
    80004304:	00200e93          	li	t4,2
    80004308:	e85ff06f          	j	8000418c <__memset+0x84>
    8000430c:	00400e93          	li	t4,4
    80004310:	e7dff06f          	j	8000418c <__memset+0x84>
    80004314:	00500e93          	li	t4,5
    80004318:	e75ff06f          	j	8000418c <__memset+0x84>
    8000431c:	00600e93          	li	t4,6
    80004320:	e6dff06f          	j	8000418c <__memset+0x84>

0000000080004324 <__memmove>:
    80004324:	ff010113          	addi	sp,sp,-16
    80004328:	00813423          	sd	s0,8(sp)
    8000432c:	01010413          	addi	s0,sp,16
    80004330:	0e060863          	beqz	a2,80004420 <__memmove+0xfc>
    80004334:	fff6069b          	addiw	a3,a2,-1
    80004338:	0006881b          	sext.w	a6,a3
    8000433c:	0ea5e863          	bltu	a1,a0,8000442c <__memmove+0x108>
    80004340:	00758713          	addi	a4,a1,7
    80004344:	00a5e7b3          	or	a5,a1,a0
    80004348:	40a70733          	sub	a4,a4,a0
    8000434c:	0077f793          	andi	a5,a5,7
    80004350:	00f73713          	sltiu	a4,a4,15
    80004354:	00174713          	xori	a4,a4,1
    80004358:	0017b793          	seqz	a5,a5
    8000435c:	00e7f7b3          	and	a5,a5,a4
    80004360:	10078863          	beqz	a5,80004470 <__memmove+0x14c>
    80004364:	00900793          	li	a5,9
    80004368:	1107f463          	bgeu	a5,a6,80004470 <__memmove+0x14c>
    8000436c:	0036581b          	srliw	a6,a2,0x3
    80004370:	fff8081b          	addiw	a6,a6,-1
    80004374:	02081813          	slli	a6,a6,0x20
    80004378:	01d85893          	srli	a7,a6,0x1d
    8000437c:	00858813          	addi	a6,a1,8
    80004380:	00058793          	mv	a5,a1
    80004384:	00050713          	mv	a4,a0
    80004388:	01088833          	add	a6,a7,a6
    8000438c:	0007b883          	ld	a7,0(a5)
    80004390:	00878793          	addi	a5,a5,8
    80004394:	00870713          	addi	a4,a4,8
    80004398:	ff173c23          	sd	a7,-8(a4)
    8000439c:	ff0798e3          	bne	a5,a6,8000438c <__memmove+0x68>
    800043a0:	ff867713          	andi	a4,a2,-8
    800043a4:	02071793          	slli	a5,a4,0x20
    800043a8:	0207d793          	srli	a5,a5,0x20
    800043ac:	00f585b3          	add	a1,a1,a5
    800043b0:	40e686bb          	subw	a3,a3,a4
    800043b4:	00f507b3          	add	a5,a0,a5
    800043b8:	06e60463          	beq	a2,a4,80004420 <__memmove+0xfc>
    800043bc:	0005c703          	lbu	a4,0(a1)
    800043c0:	00e78023          	sb	a4,0(a5)
    800043c4:	04068e63          	beqz	a3,80004420 <__memmove+0xfc>
    800043c8:	0015c603          	lbu	a2,1(a1)
    800043cc:	00100713          	li	a4,1
    800043d0:	00c780a3          	sb	a2,1(a5)
    800043d4:	04e68663          	beq	a3,a4,80004420 <__memmove+0xfc>
    800043d8:	0025c603          	lbu	a2,2(a1)
    800043dc:	00200713          	li	a4,2
    800043e0:	00c78123          	sb	a2,2(a5)
    800043e4:	02e68e63          	beq	a3,a4,80004420 <__memmove+0xfc>
    800043e8:	0035c603          	lbu	a2,3(a1)
    800043ec:	00300713          	li	a4,3
    800043f0:	00c781a3          	sb	a2,3(a5)
    800043f4:	02e68663          	beq	a3,a4,80004420 <__memmove+0xfc>
    800043f8:	0045c603          	lbu	a2,4(a1)
    800043fc:	00400713          	li	a4,4
    80004400:	00c78223          	sb	a2,4(a5)
    80004404:	00e68e63          	beq	a3,a4,80004420 <__memmove+0xfc>
    80004408:	0055c603          	lbu	a2,5(a1)
    8000440c:	00500713          	li	a4,5
    80004410:	00c782a3          	sb	a2,5(a5)
    80004414:	00e68663          	beq	a3,a4,80004420 <__memmove+0xfc>
    80004418:	0065c703          	lbu	a4,6(a1)
    8000441c:	00e78323          	sb	a4,6(a5)
    80004420:	00813403          	ld	s0,8(sp)
    80004424:	01010113          	addi	sp,sp,16
    80004428:	00008067          	ret
    8000442c:	02061713          	slli	a4,a2,0x20
    80004430:	02075713          	srli	a4,a4,0x20
    80004434:	00e587b3          	add	a5,a1,a4
    80004438:	f0f574e3          	bgeu	a0,a5,80004340 <__memmove+0x1c>
    8000443c:	02069613          	slli	a2,a3,0x20
    80004440:	02065613          	srli	a2,a2,0x20
    80004444:	fff64613          	not	a2,a2
    80004448:	00e50733          	add	a4,a0,a4
    8000444c:	00c78633          	add	a2,a5,a2
    80004450:	fff7c683          	lbu	a3,-1(a5)
    80004454:	fff78793          	addi	a5,a5,-1
    80004458:	fff70713          	addi	a4,a4,-1
    8000445c:	00d70023          	sb	a3,0(a4)
    80004460:	fec798e3          	bne	a5,a2,80004450 <__memmove+0x12c>
    80004464:	00813403          	ld	s0,8(sp)
    80004468:	01010113          	addi	sp,sp,16
    8000446c:	00008067          	ret
    80004470:	02069713          	slli	a4,a3,0x20
    80004474:	02075713          	srli	a4,a4,0x20
    80004478:	00170713          	addi	a4,a4,1
    8000447c:	00e50733          	add	a4,a0,a4
    80004480:	00050793          	mv	a5,a0
    80004484:	0005c683          	lbu	a3,0(a1)
    80004488:	00178793          	addi	a5,a5,1
    8000448c:	00158593          	addi	a1,a1,1
    80004490:	fed78fa3          	sb	a3,-1(a5)
    80004494:	fee798e3          	bne	a5,a4,80004484 <__memmove+0x160>
    80004498:	f89ff06f          	j	80004420 <__memmove+0xfc>

000000008000449c <__putc>:
    8000449c:	fe010113          	addi	sp,sp,-32
    800044a0:	00813823          	sd	s0,16(sp)
    800044a4:	00113c23          	sd	ra,24(sp)
    800044a8:	02010413          	addi	s0,sp,32
    800044ac:	00050793          	mv	a5,a0
    800044b0:	fef40593          	addi	a1,s0,-17
    800044b4:	00100613          	li	a2,1
    800044b8:	00000513          	li	a0,0
    800044bc:	fef407a3          	sb	a5,-17(s0)
    800044c0:	fffff097          	auipc	ra,0xfffff
    800044c4:	b3c080e7          	jalr	-1220(ra) # 80002ffc <console_write>
    800044c8:	01813083          	ld	ra,24(sp)
    800044cc:	01013403          	ld	s0,16(sp)
    800044d0:	02010113          	addi	sp,sp,32
    800044d4:	00008067          	ret

00000000800044d8 <__getc>:
    800044d8:	fe010113          	addi	sp,sp,-32
    800044dc:	00813823          	sd	s0,16(sp)
    800044e0:	00113c23          	sd	ra,24(sp)
    800044e4:	02010413          	addi	s0,sp,32
    800044e8:	fe840593          	addi	a1,s0,-24
    800044ec:	00100613          	li	a2,1
    800044f0:	00000513          	li	a0,0
    800044f4:	fffff097          	auipc	ra,0xfffff
    800044f8:	ae8080e7          	jalr	-1304(ra) # 80002fdc <console_read>
    800044fc:	fe844503          	lbu	a0,-24(s0)
    80004500:	01813083          	ld	ra,24(sp)
    80004504:	01013403          	ld	s0,16(sp)
    80004508:	02010113          	addi	sp,sp,32
    8000450c:	00008067          	ret

0000000080004510 <console_handler>:
    80004510:	fe010113          	addi	sp,sp,-32
    80004514:	00813823          	sd	s0,16(sp)
    80004518:	00113c23          	sd	ra,24(sp)
    8000451c:	00913423          	sd	s1,8(sp)
    80004520:	02010413          	addi	s0,sp,32
    80004524:	14202773          	csrr	a4,scause
    80004528:	100027f3          	csrr	a5,sstatus
    8000452c:	0027f793          	andi	a5,a5,2
    80004530:	06079e63          	bnez	a5,800045ac <console_handler+0x9c>
    80004534:	00074c63          	bltz	a4,8000454c <console_handler+0x3c>
    80004538:	01813083          	ld	ra,24(sp)
    8000453c:	01013403          	ld	s0,16(sp)
    80004540:	00813483          	ld	s1,8(sp)
    80004544:	02010113          	addi	sp,sp,32
    80004548:	00008067          	ret
    8000454c:	0ff77713          	andi	a4,a4,255
    80004550:	00900793          	li	a5,9
    80004554:	fef712e3          	bne	a4,a5,80004538 <console_handler+0x28>
    80004558:	ffffe097          	auipc	ra,0xffffe
    8000455c:	6dc080e7          	jalr	1756(ra) # 80002c34 <plic_claim>
    80004560:	00a00793          	li	a5,10
    80004564:	00050493          	mv	s1,a0
    80004568:	02f50c63          	beq	a0,a5,800045a0 <console_handler+0x90>
    8000456c:	fc0506e3          	beqz	a0,80004538 <console_handler+0x28>
    80004570:	00050593          	mv	a1,a0
    80004574:	00001517          	auipc	a0,0x1
    80004578:	c2450513          	addi	a0,a0,-988 # 80005198 <CONSOLE_STATUS+0x188>
    8000457c:	fffff097          	auipc	ra,0xfffff
    80004580:	afc080e7          	jalr	-1284(ra) # 80003078 <__printf>
    80004584:	01013403          	ld	s0,16(sp)
    80004588:	01813083          	ld	ra,24(sp)
    8000458c:	00048513          	mv	a0,s1
    80004590:	00813483          	ld	s1,8(sp)
    80004594:	02010113          	addi	sp,sp,32
    80004598:	ffffe317          	auipc	t1,0xffffe
    8000459c:	6d430067          	jr	1748(t1) # 80002c6c <plic_complete>
    800045a0:	fffff097          	auipc	ra,0xfffff
    800045a4:	3e0080e7          	jalr	992(ra) # 80003980 <uartintr>
    800045a8:	fddff06f          	j	80004584 <console_handler+0x74>
    800045ac:	00001517          	auipc	a0,0x1
    800045b0:	cec50513          	addi	a0,a0,-788 # 80005298 <digits+0x78>
    800045b4:	fffff097          	auipc	ra,0xfffff
    800045b8:	a68080e7          	jalr	-1432(ra) # 8000301c <panic>
	...
