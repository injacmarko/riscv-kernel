
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	a8813103          	ld	sp,-1400(sp) # 80005a88 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	54c020ef          	jal	ra,80002568 <start>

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
    80001094:	1bc010ef          	jal	ra,80002250 <set_sp>

    call trap_dispatch
    80001098:	1f4010ef          	jal	ra,8000228c <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	178010ef          	jal	ra,80002214 <get_sp>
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
    return (void*)syscall(0x1, MemoryAllocator::blockify(size));
    80001158:	00000097          	auipc	ra,0x0
    8000115c:	72c080e7          	jalr	1836(ra) # 80001884 <_ZN15MemoryAllocator8blockifyEm>
    80001160:	00050593          	mv	a1,a0
    80001164:	00000893          	li	a7,0
    80001168:	00000813          	li	a6,0
    8000116c:	00000793          	li	a5,0
    80001170:	00000713          	li	a4,0
    80001174:	00000693          	li	a3,0
    80001178:	00000613          	li	a2,0
    8000117c:	00100513          	li	a0,1
    80001180:	00000097          	auipc	ra,0x0
    80001184:	fac080e7          	jalr	-84(ra) # 8000112c <syscall>
}
    80001188:	00813083          	ld	ra,8(sp)
    8000118c:	00013403          	ld	s0,0(sp)
    80001190:	01010113          	addi	sp,sp,16
    80001194:	00008067          	ret

0000000080001198 <mem_free>:

int mem_free(void* start) {
    80001198:	ff010113          	addi	sp,sp,-16
    8000119c:	00113423          	sd	ra,8(sp)
    800011a0:	00813023          	sd	s0,0(sp)
    800011a4:	01010413          	addi	s0,sp,16
    800011a8:	00050593          	mv	a1,a0
    return (int)syscall(0x2, (uint64)start);
    800011ac:	00000893          	li	a7,0
    800011b0:	00000813          	li	a6,0
    800011b4:	00000793          	li	a5,0
    800011b8:	00000713          	li	a4,0
    800011bc:	00000693          	li	a3,0
    800011c0:	00000613          	li	a2,0
    800011c4:	00200513          	li	a0,2
    800011c8:	00000097          	auipc	ra,0x0
    800011cc:	f64080e7          	jalr	-156(ra) # 8000112c <syscall>
}
    800011d0:	0005051b          	sext.w	a0,a0
    800011d4:	00813083          	ld	ra,8(sp)
    800011d8:	00013403          	ld	s0,0(sp)
    800011dc:	01010113          	addi	sp,sp,16
    800011e0:	00008067          	ret

00000000800011e4 <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    800011e4:	ff010113          	addi	sp,sp,-16
    800011e8:	00113423          	sd	ra,8(sp)
    800011ec:	00813023          	sd	s0,0(sp)
    800011f0:	01010413          	addi	s0,sp,16
    800011f4:	00060693          	mv	a3,a2
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg);
    800011f8:	00000893          	li	a7,0
    800011fc:	00000813          	li	a6,0
    80001200:	00000793          	li	a5,0
    80001204:	00000713          	li	a4,0
    80001208:	00058613          	mv	a2,a1
    8000120c:	00050593          	mv	a1,a0
    80001210:	01100513          	li	a0,17
    80001214:	00000097          	auipc	ra,0x0
    80001218:	f18080e7          	jalr	-232(ra) # 8000112c <syscall>
}
    8000121c:	0005051b          	sext.w	a0,a0
    80001220:	00813083          	ld	ra,8(sp)
    80001224:	00013403          	ld	s0,0(sp)
    80001228:	01010113          	addi	sp,sp,16
    8000122c:	00008067          	ret

0000000080001230 <thread_exit>:

int thread_exit() {
    80001230:	ff010113          	addi	sp,sp,-16
    80001234:	00113423          	sd	ra,8(sp)
    80001238:	00813023          	sd	s0,0(sp)
    8000123c:	01010413          	addi	s0,sp,16
    return (int)syscall(0x12);
    80001240:	00000893          	li	a7,0
    80001244:	00000813          	li	a6,0
    80001248:	00000793          	li	a5,0
    8000124c:	00000713          	li	a4,0
    80001250:	00000693          	li	a3,0
    80001254:	00000613          	li	a2,0
    80001258:	00000593          	li	a1,0
    8000125c:	01200513          	li	a0,18
    80001260:	00000097          	auipc	ra,0x0
    80001264:	ecc080e7          	jalr	-308(ra) # 8000112c <syscall>
}
    80001268:	0005051b          	sext.w	a0,a0
    8000126c:	00813083          	ld	ra,8(sp)
    80001270:	00013403          	ld	s0,0(sp)
    80001274:	01010113          	addi	sp,sp,16
    80001278:	00008067          	ret

000000008000127c <thread_dispatch>:

void thread_dispatch() {
    8000127c:	ff010113          	addi	sp,sp,-16
    80001280:	00113423          	sd	ra,8(sp)
    80001284:	00813023          	sd	s0,0(sp)
    80001288:	01010413          	addi	s0,sp,16
    syscall(0x13);
    8000128c:	00000893          	li	a7,0
    80001290:	00000813          	li	a6,0
    80001294:	00000793          	li	a5,0
    80001298:	00000713          	li	a4,0
    8000129c:	00000693          	li	a3,0
    800012a0:	00000613          	li	a2,0
    800012a4:	00000593          	li	a1,0
    800012a8:	01300513          	li	a0,19
    800012ac:	00000097          	auipc	ra,0x0
    800012b0:	e80080e7          	jalr	-384(ra) # 8000112c <syscall>
}
    800012b4:	00813083          	ld	ra,8(sp)
    800012b8:	00013403          	ld	s0,0(sp)
    800012bc:	01010113          	addi	sp,sp,16
    800012c0:	00008067          	ret

00000000800012c4 <sem_open>:

int sem_open(sem_t *handle, unsigned init) {
    800012c4:	ff010113          	addi	sp,sp,-16
    800012c8:	00113423          	sd	ra,8(sp)
    800012cc:	00813023          	sd	s0,0(sp)
    800012d0:	01010413          	addi	s0,sp,16
    return (int)syscall(0x21, (uint64)handle, (uint64)init);
    800012d4:	00000893          	li	a7,0
    800012d8:	00000813          	li	a6,0
    800012dc:	00000793          	li	a5,0
    800012e0:	00000713          	li	a4,0
    800012e4:	00000693          	li	a3,0
    800012e8:	02059613          	slli	a2,a1,0x20
    800012ec:	02065613          	srli	a2,a2,0x20
    800012f0:	00050593          	mv	a1,a0
    800012f4:	02100513          	li	a0,33
    800012f8:	00000097          	auipc	ra,0x0
    800012fc:	e34080e7          	jalr	-460(ra) # 8000112c <syscall>
}
    80001300:	0005051b          	sext.w	a0,a0
    80001304:	00813083          	ld	ra,8(sp)
    80001308:	00013403          	ld	s0,0(sp)
    8000130c:	01010113          	addi	sp,sp,16
    80001310:	00008067          	ret

0000000080001314 <sem_close>:

int sem_close(sem_t handle) {
    80001314:	ff010113          	addi	sp,sp,-16
    80001318:	00113423          	sd	ra,8(sp)
    8000131c:	00813023          	sd	s0,0(sp)
    80001320:	01010413          	addi	s0,sp,16
    80001324:	00050593          	mv	a1,a0
    return (int)syscall(0x22, (uint64)handle);
    80001328:	00000893          	li	a7,0
    8000132c:	00000813          	li	a6,0
    80001330:	00000793          	li	a5,0
    80001334:	00000713          	li	a4,0
    80001338:	00000693          	li	a3,0
    8000133c:	00000613          	li	a2,0
    80001340:	02200513          	li	a0,34
    80001344:	00000097          	auipc	ra,0x0
    80001348:	de8080e7          	jalr	-536(ra) # 8000112c <syscall>
}
    8000134c:	0005051b          	sext.w	a0,a0
    80001350:	00813083          	ld	ra,8(sp)
    80001354:	00013403          	ld	s0,0(sp)
    80001358:	01010113          	addi	sp,sp,16
    8000135c:	00008067          	ret

0000000080001360 <sem_wait>:

int sem_wait(sem_t id) {
    80001360:	ff010113          	addi	sp,sp,-16
    80001364:	00113423          	sd	ra,8(sp)
    80001368:	00813023          	sd	s0,0(sp)
    8000136c:	01010413          	addi	s0,sp,16
    80001370:	00050593          	mv	a1,a0
    return (int)syscall(0x23, (uint64)id);
    80001374:	00000893          	li	a7,0
    80001378:	00000813          	li	a6,0
    8000137c:	00000793          	li	a5,0
    80001380:	00000713          	li	a4,0
    80001384:	00000693          	li	a3,0
    80001388:	00000613          	li	a2,0
    8000138c:	02300513          	li	a0,35
    80001390:	00000097          	auipc	ra,0x0
    80001394:	d9c080e7          	jalr	-612(ra) # 8000112c <syscall>
}
    80001398:	0005051b          	sext.w	a0,a0
    8000139c:	00813083          	ld	ra,8(sp)
    800013a0:	00013403          	ld	s0,0(sp)
    800013a4:	01010113          	addi	sp,sp,16
    800013a8:	00008067          	ret

00000000800013ac <sem_signal>:

int sem_signal(sem_t id) {
    800013ac:	ff010113          	addi	sp,sp,-16
    800013b0:	00113423          	sd	ra,8(sp)
    800013b4:	00813023          	sd	s0,0(sp)
    800013b8:	01010413          	addi	s0,sp,16
    800013bc:	00050593          	mv	a1,a0
    return (int)syscall(0x24, (uint64)id);
    800013c0:	00000893          	li	a7,0
    800013c4:	00000813          	li	a6,0
    800013c8:	00000793          	li	a5,0
    800013cc:	00000713          	li	a4,0
    800013d0:	00000693          	li	a3,0
    800013d4:	00000613          	li	a2,0
    800013d8:	02400513          	li	a0,36
    800013dc:	00000097          	auipc	ra,0x0
    800013e0:	d50080e7          	jalr	-688(ra) # 8000112c <syscall>
}
    800013e4:	0005051b          	sext.w	a0,a0
    800013e8:	00813083          	ld	ra,8(sp)
    800013ec:	00013403          	ld	s0,0(sp)
    800013f0:	01010113          	addi	sp,sp,16
    800013f4:	00008067          	ret

00000000800013f8 <sem_wait_n>:

int sem_wait_n(sem_t id, unsigned n) {
    800013f8:	ff010113          	addi	sp,sp,-16
    800013fc:	00113423          	sd	ra,8(sp)
    80001400:	00813023          	sd	s0,0(sp)
    80001404:	01010413          	addi	s0,sp,16
    return (int)syscall(0x25, (uint64)id, (uint64)n);
    80001408:	00000893          	li	a7,0
    8000140c:	00000813          	li	a6,0
    80001410:	00000793          	li	a5,0
    80001414:	00000713          	li	a4,0
    80001418:	00000693          	li	a3,0
    8000141c:	02059613          	slli	a2,a1,0x20
    80001420:	02065613          	srli	a2,a2,0x20
    80001424:	00050593          	mv	a1,a0
    80001428:	02500513          	li	a0,37
    8000142c:	00000097          	auipc	ra,0x0
    80001430:	d00080e7          	jalr	-768(ra) # 8000112c <syscall>
}
    80001434:	0005051b          	sext.w	a0,a0
    80001438:	00813083          	ld	ra,8(sp)
    8000143c:	00013403          	ld	s0,0(sp)
    80001440:	01010113          	addi	sp,sp,16
    80001444:	00008067          	ret

0000000080001448 <sem_signal_n>:

int sem_signal_n(sem_t id, unsigned n) {
    80001448:	ff010113          	addi	sp,sp,-16
    8000144c:	00113423          	sd	ra,8(sp)
    80001450:	00813023          	sd	s0,0(sp)
    80001454:	01010413          	addi	s0,sp,16
    return (int)syscall(0x26, (uint64)id, (uint64)n);
    80001458:	00000893          	li	a7,0
    8000145c:	00000813          	li	a6,0
    80001460:	00000793          	li	a5,0
    80001464:	00000713          	li	a4,0
    80001468:	00000693          	li	a3,0
    8000146c:	02059613          	slli	a2,a1,0x20
    80001470:	02065613          	srli	a2,a2,0x20
    80001474:	00050593          	mv	a1,a0
    80001478:	02600513          	li	a0,38
    8000147c:	00000097          	auipc	ra,0x0
    80001480:	cb0080e7          	jalr	-848(ra) # 8000112c <syscall>
}
    80001484:	0005051b          	sext.w	a0,a0
    80001488:	00813083          	ld	ra,8(sp)
    8000148c:	00013403          	ld	s0,0(sp)
    80001490:	01010113          	addi	sp,sp,16
    80001494:	00008067          	ret

0000000080001498 <time_sleep>:

int time_sleep(time_t time) {
    80001498:	ff010113          	addi	sp,sp,-16
    8000149c:	00113423          	sd	ra,8(sp)
    800014a0:	00813023          	sd	s0,0(sp)
    800014a4:	01010413          	addi	s0,sp,16
    800014a8:	00050593          	mv	a1,a0
    return (int)syscall(0x31, time);
    800014ac:	00000893          	li	a7,0
    800014b0:	00000813          	li	a6,0
    800014b4:	00000793          	li	a5,0
    800014b8:	00000713          	li	a4,0
    800014bc:	00000693          	li	a3,0
    800014c0:	00000613          	li	a2,0
    800014c4:	03100513          	li	a0,49
    800014c8:	00000097          	auipc	ra,0x0
    800014cc:	c64080e7          	jalr	-924(ra) # 8000112c <syscall>
}
    800014d0:	0005051b          	sext.w	a0,a0
    800014d4:	00813083          	ld	ra,8(sp)
    800014d8:	00013403          	ld	s0,0(sp)
    800014dc:	01010113          	addi	sp,sp,16
    800014e0:	00008067          	ret

00000000800014e4 <_ZN7KThread7wrapperEPS_>:

        Scheduler::put(sleepingHead);
    }
}

void KThread::wrapper(KThread* t) {
    800014e4:	ff010113          	addi	sp,sp,-16
    800014e8:	00113423          	sd	ra,8(sp)
    800014ec:	00813023          	sd	s0,0(sp)
    800014f0:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    800014f4:	01053783          	ld	a5,16(a0) # 1010 <_entry-0x7fffeff0>
    800014f8:	01853503          	ld	a0,24(a0)
    800014fc:	000780e7          	jalr	a5
    thread_exit();
    80001500:	00000097          	auipc	ra,0x0
    80001504:	d30080e7          	jalr	-720(ra) # 80001230 <thread_exit>
}
    80001508:	00813083          	ld	ra,8(sp)
    8000150c:	00013403          	ld	s0,0(sp)
    80001510:	01010113          	addi	sp,sp,16
    80001514:	00008067          	ret

0000000080001518 <_ZN7KThread5sleepEm>:
    if (time == 0) return -1;
    80001518:	0a050463          	beqz	a0,800015c0 <_ZN7KThread5sleepEm+0xa8>
int KThread::sleep(time_t time) {
    8000151c:	ff010113          	addi	sp,sp,-16
    80001520:	00113423          	sd	ra,8(sp)
    80001524:	00813023          	sd	s0,0(sp)
    80001528:	01010413          	addi	s0,sp,16
    KThread* tek = sleepingHead;
    8000152c:	00004797          	auipc	a5,0x4
    80001530:	5c47b783          	ld	a5,1476(a5) # 80005af0 <_ZN7KThread12sleepingHeadE>
    KThread* ptek = nullptr;
    80001534:	00000693          	li	a3,0
    while (tek && tek->sleepTime < time) {
    80001538:	00078e63          	beqz	a5,80001554 <_ZN7KThread5sleepEm+0x3c>
    8000153c:	0387e703          	lwu	a4,56(a5)
    80001540:	00a77a63          	bgeu	a4,a0,80001554 <_ZN7KThread5sleepEm+0x3c>
        time -= tek->sleepTime;
    80001544:	40e50533          	sub	a0,a0,a4
        ptek = tek;
    80001548:	00078693          	mv	a3,a5
        tek = tek->nextSleeping;
    8000154c:	0307b783          	ld	a5,48(a5)
    while (tek && tek->sleepTime < time) {
    80001550:	fe9ff06f          	j	80001538 <_ZN7KThread5sleepEm+0x20>
    if (!ptek) sleepingHead = running;
    80001554:	04068c63          	beqz	a3,800015ac <_ZN7KThread5sleepEm+0x94>
    else ptek->nextSleeping = running;
    80001558:	00004717          	auipc	a4,0x4
    8000155c:	5a073703          	ld	a4,1440(a4) # 80005af8 <_ZN7KThread7runningE>
    80001560:	02e6b823          	sd	a4,48(a3)
    running->nextSleeping = tek;
    80001564:	00004717          	auipc	a4,0x4
    80001568:	59473703          	ld	a4,1428(a4) # 80005af8 <_ZN7KThread7runningE>
    8000156c:	02f73823          	sd	a5,48(a4)
    running->sleepTime = time;
    80001570:	0005051b          	sext.w	a0,a0
    80001574:	02a72c23          	sw	a0,56(a4)
    if (tek) tek->sleepTime -= time;
    80001578:	00078863          	beqz	a5,80001588 <_ZN7KThread5sleepEm+0x70>
    8000157c:	0387a703          	lw	a4,56(a5)
    80001580:	40a7053b          	subw	a0,a4,a0
    80001584:	02a7ac23          	sw	a0,56(a5)
    running = nullptr;
    80001588:	00004797          	auipc	a5,0x4
    8000158c:	5607b823          	sd	zero,1392(a5) # 80005af8 <_ZN7KThread7runningE>
    Scheduler::yield();
    80001590:	00000097          	auipc	ra,0x0
    80001594:	29c080e7          	jalr	668(ra) # 8000182c <_ZN9Scheduler5yieldEv>
    return 0;
    80001598:	00000513          	li	a0,0
}
    8000159c:	00813083          	ld	ra,8(sp)
    800015a0:	00013403          	ld	s0,0(sp)
    800015a4:	01010113          	addi	sp,sp,16
    800015a8:	00008067          	ret
    if (!ptek) sleepingHead = running;
    800015ac:	00004717          	auipc	a4,0x4
    800015b0:	54470713          	addi	a4,a4,1348 # 80005af0 <_ZN7KThread12sleepingHeadE>
    800015b4:	00873683          	ld	a3,8(a4)
    800015b8:	00d73023          	sd	a3,0(a4)
    800015bc:	fa9ff06f          	j	80001564 <_ZN7KThread5sleepEm+0x4c>
    if (time == 0) return -1;
    800015c0:	fff00513          	li	a0,-1
}
    800015c4:	00008067          	ret

00000000800015c8 <_ZN7KThread7tryWakeEv>:
    if (!sleepingHead) return;
    800015c8:	00004797          	auipc	a5,0x4
    800015cc:	5287b783          	ld	a5,1320(a5) # 80005af0 <_ZN7KThread12sleepingHeadE>
    800015d0:	06078a63          	beqz	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    sleepingHead->sleepTime--;
    800015d4:	0387a703          	lw	a4,56(a5)
    800015d8:	fff7071b          	addiw	a4,a4,-1
    800015dc:	02e7ac23          	sw	a4,56(a5)
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    800015e0:	00004797          	auipc	a5,0x4
    800015e4:	5107b783          	ld	a5,1296(a5) # 80005af0 <_ZN7KThread12sleepingHeadE>
    800015e8:	04078e63          	beqz	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    800015ec:	0387a703          	lw	a4,56(a5)
    800015f0:	04071a63          	bnez	a4,80001644 <_ZN7KThread7tryWakeEv+0x7c>
void KThread::tryWake() {
    800015f4:	ff010113          	addi	sp,sp,-16
    800015f8:	00113423          	sd	ra,8(sp)
    800015fc:	00813023          	sd	s0,0(sp)
    80001600:	01010413          	addi	s0,sp,16
    80001604:	00c0006f          	j	80001610 <_ZN7KThread7tryWakeEv+0x48>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001608:	0387a703          	lw	a4,56(a5)
    8000160c:	02071463          	bnez	a4,80001634 <_ZN7KThread7tryWakeEv+0x6c>
        sleepingHead = sleepingHead->nextSleeping;
    80001610:	0307b503          	ld	a0,48(a5)
    80001614:	00004717          	auipc	a4,0x4
    80001618:	4ca73e23          	sd	a0,1244(a4) # 80005af0 <_ZN7KThread12sleepingHeadE>
        t->nextSleeping = nullptr;
    8000161c:	0207b823          	sd	zero,48(a5)
        Scheduler::put(sleepingHead);
    80001620:	00000097          	auipc	ra,0x0
    80001624:	188080e7          	jalr	392(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001628:	00004797          	auipc	a5,0x4
    8000162c:	4c87b783          	ld	a5,1224(a5) # 80005af0 <_ZN7KThread12sleepingHeadE>
    80001630:	fc079ce3          	bnez	a5,80001608 <_ZN7KThread7tryWakeEv+0x40>
}
    80001634:	00813083          	ld	ra,8(sp)
    80001638:	00013403          	ld	s0,0(sp)
    8000163c:	01010113          	addi	sp,sp,16
    80001640:	00008067          	ret
    80001644:	00008067          	ret

0000000080001648 <_ZN7KThread10threadExitEv>:

int KThread::threadExit() {
    80001648:	fe010113          	addi	sp,sp,-32
    8000164c:	00113c23          	sd	ra,24(sp)
    80001650:	00813823          	sd	s0,16(sp)
    80001654:	00913423          	sd	s1,8(sp)
    80001658:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    8000165c:	00004797          	auipc	a5,0x4
    80001660:	49c7b783          	ld	a5,1180(a5) # 80005af8 <_ZN7KThread7runningE>
    80001664:	0087b503          	ld	a0,8(a5)
    80001668:	00000097          	auipc	ra,0x0
    8000166c:	434080e7          	jalr	1076(ra) # 80001a9c <_ZN15MemoryAllocator7memFreeEPv>
    80001670:	04051263          	bnez	a0,800016b4 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001674:	00004517          	auipc	a0,0x4
    80001678:	48453503          	ld	a0,1156(a0) # 80005af8 <_ZN7KThread7runningE>
    8000167c:	00000097          	auipc	ra,0x0
    80001680:	420080e7          	jalr	1056(ra) # 80001a9c <_ZN15MemoryAllocator7memFreeEPv>
    80001684:	00050493          	mv	s1,a0
    80001688:	02051a63          	bnez	a0,800016bc <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    8000168c:	00004797          	auipc	a5,0x4
    80001690:	4607b623          	sd	zero,1132(a5) # 80005af8 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001694:	00000097          	auipc	ra,0x0
    80001698:	198080e7          	jalr	408(ra) # 8000182c <_ZN9Scheduler5yieldEv>
    return 0;
}
    8000169c:	00048513          	mv	a0,s1
    800016a0:	01813083          	ld	ra,24(sp)
    800016a4:	01013403          	ld	s0,16(sp)
    800016a8:	00813483          	ld	s1,8(sp)
    800016ac:	02010113          	addi	sp,sp,32
    800016b0:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    800016b4:	fff00493          	li	s1,-1
    800016b8:	fe5ff06f          	j	8000169c <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    800016bc:	ffe00493          	li	s1,-2
    800016c0:	fddff06f          	j	8000169c <_ZN7KThread10threadExitEv+0x54>

00000000800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    800016c4:	fd010113          	addi	sp,sp,-48
    800016c8:	02113423          	sd	ra,40(sp)
    800016cc:	02813023          	sd	s0,32(sp)
    800016d0:	00913c23          	sd	s1,24(sp)
    800016d4:	01213823          	sd	s2,16(sp)
    800016d8:	01313423          	sd	s3,8(sp)
    800016dc:	01413023          	sd	s4,0(sp)
    800016e0:	03010413          	addi	s0,sp,48
    800016e4:	00050913          	mv	s2,a0
    800016e8:	00058a13          	mv	s4,a1
    800016ec:	00060993          	mv	s3,a2
    800016f0:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    800016f4:	04000513          	li	a0,64
    800016f8:	00000097          	auipc	ra,0x0
    800016fc:	18c080e7          	jalr	396(ra) # 80001884 <_ZN15MemoryAllocator8blockifyEm>
    80001700:	00000097          	auipc	ra,0x0
    80001704:	228080e7          	jalr	552(ra) # 80001928 <_ZN15MemoryAllocator8memAllocEm>
    80001708:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    8000170c:	08050a63          	beqz	a0,800017a0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xdc>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    80001710:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    80001714:	fffff7b7          	lui	a5,0xfffff
    80001718:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff8220>
    8000171c:	00f487b3          	add	a5,s1,a5
    80001720:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    80001724:	01453823          	sd	s4,16(a0)
    t->arg = arg;
    80001728:	01353c23          	sd	s3,24(a0)
    t->nextReady = nullptr;
    8000172c:	02053023          	sd	zero,32(a0)
    t->nextBlocked = nullptr;
    80001730:	02053423          	sd	zero,40(a0)
    t->nextSleeping = nullptr;
    80001734:	02053823          	sd	zero,48(a0)
    t->sleepTime = 0;
    80001738:	02052c23          	sw	zero,56(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    8000173c:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    80001740:	00000797          	auipc	a5,0x0
    80001744:	da478793          	addi	a5,a5,-604 # 800014e4 <_ZN7KThread7wrapperEPS_>
    80001748:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    8000174c:	02000793          	li	a5,32
    80001750:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001754:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    80001758:	fe843c23          	sd	s0,-8(s0)
    8000175c:	f0040413          	addi	s0,s0,-256
    80001760:	0e943823          	sd	s1,240(s0)
    80001764:	0f243423          	sd	s2,232(s0)
    80001768:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    8000176c:	00040793          	mv	a5,s0
    80001770:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    80001774:	00000097          	auipc	ra,0x0
    80001778:	034080e7          	jalr	52(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
    return 0;
    8000177c:	00000513          	li	a0,0
    80001780:	02813083          	ld	ra,40(sp)
    80001784:	02013403          	ld	s0,32(sp)
    80001788:	01813483          	ld	s1,24(sp)
    8000178c:	01013903          	ld	s2,16(sp)
    80001790:	00813983          	ld	s3,8(sp)
    80001794:	00013a03          	ld	s4,0(sp)
    80001798:	03010113          	addi	sp,sp,48
    8000179c:	00008067          	ret
    if (*handle == nullptr) return -1;
    800017a0:	fff00513          	li	a0,-1
    800017a4:	fddff06f          	j	80001780 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xbc>

00000000800017a8 <_ZN9Scheduler3putEP7KThread>:
    put(KThread::running);
    KThread::running = get();
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    800017a8:	ff010113          	addi	sp,sp,-16
    800017ac:	00813423          	sd	s0,8(sp)
    800017b0:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    800017b4:	02050263          	beqz	a0,800017d8 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    800017b8:	00004797          	auipc	a5,0x4
    800017bc:	3587b783          	ld	a5,856(a5) # 80005b10 <_ZN9Scheduler9readyHeadE>
    800017c0:	02078263          	beqz	a5,800017e4 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    800017c4:	00004797          	auipc	a5,0x4
    800017c8:	34c78793          	addi	a5,a5,844 # 80005b10 <_ZN9Scheduler9readyHeadE>
    800017cc:	0087b703          	ld	a4,8(a5)
    800017d0:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    800017d4:	00a7b423          	sd	a0,8(a5)
    }
}
    800017d8:	00813403          	ld	s0,8(sp)
    800017dc:	01010113          	addi	sp,sp,16
    800017e0:	00008067          	ret
        readyHead = readyTail = t;
    800017e4:	00004797          	auipc	a5,0x4
    800017e8:	32c78793          	addi	a5,a5,812 # 80005b10 <_ZN9Scheduler9readyHeadE>
    800017ec:	00a7b423          	sd	a0,8(a5)
    800017f0:	00a7b023          	sd	a0,0(a5)
    800017f4:	fe5ff06f          	j	800017d8 <_ZN9Scheduler3putEP7KThread+0x30>

00000000800017f8 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800017f8:	ff010113          	addi	sp,sp,-16
    800017fc:	00813423          	sd	s0,8(sp)
    80001800:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    80001804:	00004517          	auipc	a0,0x4
    80001808:	30c53503          	ld	a0,780(a0) # 80005b10 <_ZN9Scheduler9readyHeadE>
    8000180c:	00050a63          	beqz	a0,80001820 <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    80001810:	02053783          	ld	a5,32(a0)
    80001814:	00004717          	auipc	a4,0x4
    80001818:	2ef73e23          	sd	a5,764(a4) # 80005b10 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    8000181c:	02053023          	sd	zero,32(a0)
    return ret;
}
    80001820:	00813403          	ld	s0,8(sp)
    80001824:	01010113          	addi	sp,sp,16
    80001828:	00008067          	ret

000000008000182c <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    8000182c:	fe010113          	addi	sp,sp,-32
    80001830:	00113c23          	sd	ra,24(sp)
    80001834:	00813823          	sd	s0,16(sp)
    80001838:	00913423          	sd	s1,8(sp)
    8000183c:	02010413          	addi	s0,sp,32
    put(KThread::running);
    80001840:	00004497          	auipc	s1,0x4
    80001844:	2684b483          	ld	s1,616(s1) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001848:	0004b503          	ld	a0,0(s1)
    8000184c:	00000097          	auipc	ra,0x0
    80001850:	f5c080e7          	jalr	-164(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001854:	00000097          	auipc	ra,0x0
    80001858:	fa4080e7          	jalr	-92(ra) # 800017f8 <_ZN9Scheduler3getEv>
    8000185c:	00a4b023          	sd	a0,0(s1)
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001860:	00004797          	auipc	a5,0x4
    80001864:	2407b783          	ld	a5,576(a5) # 80005aa0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001868:	00200713          	li	a4,2
    8000186c:	00e7b023          	sd	a4,0(a5)
}
    80001870:	01813083          	ld	ra,24(sp)
    80001874:	01013403          	ld	s0,16(sp)
    80001878:	00813483          	ld	s1,8(sp)
    8000187c:	02010113          	addi	sp,sp,32
    80001880:	00008067          	ret

0000000080001884 <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001884:	ff010113          	addi	sp,sp,-16
    80001888:	00813423          	sd	s0,8(sp)
    8000188c:	01010413          	addi	s0,sp,16
    return (size + 16 + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE; // 16 bajtova dodatnih za header
    80001890:	04f50513          	addi	a0,a0,79
}
    80001894:	00655513          	srli	a0,a0,0x6
    80001898:	00813403          	ld	s0,8(sp)
    8000189c:	01010113          	addi	sp,sp,16
    800018a0:	00008067          	ret

00000000800018a4 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    800018a4:	ff010113          	addi	sp,sp,-16
    800018a8:	00813423          	sd	s0,8(sp)
    800018ac:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    800018b0:	00004797          	auipc	a5,0x4
    800018b4:	1c87b783          	ld	a5,456(a5) # 80005a78 <_GLOBAL_OFFSET_TABLE_+0x8>
    800018b8:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    800018bc:	00004717          	auipc	a4,0x4
    800018c0:	1dc73703          	ld	a4,476(a4) # 80005a98 <_GLOBAL_OFFSET_TABLE_+0x28>
    800018c4:	00073703          	ld	a4,0(a4)
    800018c8:	40f70733          	sub	a4,a4,a5
    800018cc:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    800018d0:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    800018d4:	00004717          	auipc	a4,0x4
    800018d8:	24f73a23          	sd	a5,596(a4) # 80005b28 <_ZN15MemoryAllocator6fmHeadE>
}
    800018dc:	00813403          	ld	s0,8(sp)
    800018e0:	01010113          	addi	sp,sp,16
    800018e4:	00008067          	ret

00000000800018e8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    800018e8:	ff010113          	addi	sp,sp,-16
    800018ec:	00813423          	sd	s0,8(sp)
    800018f0:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    800018f4:	02050463          	beqz	a0,8000191c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    800018f8:	02058263          	beqz	a1,8000191c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    800018fc:	00053783          	ld	a5,0(a0)
    80001900:	00f50733          	add	a4,a0,a5
    80001904:	00b71c63          	bne	a4,a1,8000191c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    80001908:	0085b703          	ld	a4,8(a1)
    8000190c:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    80001910:	0005b703          	ld	a4,0(a1)
    80001914:	00e787b3          	add	a5,a5,a4
    80001918:	00f53023          	sd	a5,0(a0)
}
    8000191c:	00813403          	ld	s0,8(sp)
    80001920:	01010113          	addi	sp,sp,16
    80001924:	00008067          	ret

0000000080001928 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    80001928:	fd010113          	addi	sp,sp,-48
    8000192c:	02113423          	sd	ra,40(sp)
    80001930:	02813023          	sd	s0,32(sp)
    80001934:	00913c23          	sd	s1,24(sp)
    80001938:	01213823          	sd	s2,16(sp)
    8000193c:	01313423          	sd	s3,8(sp)
    80001940:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001944:	10050663          	beqz	a0,80001a50 <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001948:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    8000194c:	00004797          	auipc	a5,0x4
    80001950:	1dc7b783          	ld	a5,476(a5) # 80005b28 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001954:	00004717          	auipc	a4,0x4
    80001958:	14473703          	ld	a4,324(a4) # 80005a98 <_GLOBAL_OFFSET_TABLE_+0x28>
    8000195c:	00073683          	ld	a3,0(a4)
    80001960:	00004717          	auipc	a4,0x4
    80001964:	11873703          	ld	a4,280(a4) # 80005a78 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001968:	00073703          	ld	a4,0(a4)
    8000196c:	40e686b3          	sub	a3,a3,a4
    80001970:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001974:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    80001978:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    8000197c:	00000613          	li	a2,0
    80001980:	00c0006f          	j	8000198c <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001984:	00078613          	mv	a2,a5
        fm = fm->next;
    80001988:	0087b783          	ld	a5,8(a5)
    while (fm) {
    8000198c:	02078263          	beqz	a5,800019b0 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001990:	0007b703          	ld	a4,0(a5)
    80001994:	fe9768e3          	bltu	a4,s1,80001984 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    80001998:	40970733          	sub	a4,a4,s1
    8000199c:	fed774e3          	bgeu	a4,a3,80001984 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    800019a0:	00060513          	mv	a0,a2
            best_fit = fm;
    800019a4:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    800019a8:	00070693          	mv	a3,a4
    800019ac:	fd9ff06f          	j	80001984 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    800019b0:	06090a63          	beqz	s2,80001a24 <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    800019b4:	00f00793          	li	a5,15
    800019b8:	02d7e263          	bltu	a5,a3,800019dc <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    800019bc:	00050863          	beqz	a0,800019cc <_ZN15MemoryAllocator8memAllocEm+0xa4>
    800019c0:	00893783          	ld	a5,8(s2)
    800019c4:	00f53423          	sd	a5,8(a0)
    800019c8:	0480006f          	j	80001a10 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    800019cc:	00893783          	ld	a5,8(s2)
    800019d0:	00004717          	auipc	a4,0x4
    800019d4:	14f73c23          	sd	a5,344(a4) # 80005b28 <_ZN15MemoryAllocator6fmHeadE>
    800019d8:	0380006f          	j	80001a10 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800019dc:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    800019e0:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    800019e4:	06050063          	beqz	a0,80001a44 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    800019e8:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    800019ec:	00893783          	ld	a5,8(s2)
    800019f0:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    800019f4:	00098593          	mv	a1,s3
    800019f8:	00000097          	auipc	ra,0x0
    800019fc:	ef0080e7          	jalr	-272(ra) # 800018e8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    80001a00:	0089b583          	ld	a1,8(s3)
    80001a04:	00098513          	mv	a0,s3
    80001a08:	00000097          	auipc	ra,0x0
    80001a0c:	ee0080e7          	jalr	-288(ra) # 800018e8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    80001a10:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    80001a14:	00003797          	auipc	a5,0x3
    80001a18:	60c7b783          	ld	a5,1548(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001a1c:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    80001a20:	01090913          	addi	s2,s2,16
    return alloc;
}
    80001a24:	00090513          	mv	a0,s2
    80001a28:	02813083          	ld	ra,40(sp)
    80001a2c:	02013403          	ld	s0,32(sp)
    80001a30:	01813483          	ld	s1,24(sp)
    80001a34:	01013903          	ld	s2,16(sp)
    80001a38:	00813983          	ld	s3,8(sp)
    80001a3c:	03010113          	addi	sp,sp,48
    80001a40:	00008067          	ret
        else fmHead = remainder;
    80001a44:	00004797          	auipc	a5,0x4
    80001a48:	0f37b223          	sd	s3,228(a5) # 80005b28 <_ZN15MemoryAllocator6fmHeadE>
    80001a4c:	fa1ff06f          	j	800019ec <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001a50:	00000913          	li	s2,0
    80001a54:	fd1ff06f          	j	80001a24 <_ZN15MemoryAllocator8memAllocEm+0xfc>

0000000080001a58 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001a58:	ff010113          	addi	sp,sp,-16
    80001a5c:	00113423          	sd	ra,8(sp)
    80001a60:	00813023          	sd	s0,0(sp)
    80001a64:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    80001a68:	00001537          	lui	a0,0x1
    80001a6c:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001a70:	00000097          	auipc	ra,0x0
    80001a74:	e14080e7          	jalr	-492(ra) # 80001884 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001a78:	00000097          	auipc	ra,0x0
    80001a7c:	eb0080e7          	jalr	-336(ra) # 80001928 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    80001a80:	ff053783          	ld	a5,-16(a0)
    80001a84:	00f50533          	add	a0,a0,a5
}
    80001a88:	ff050513          	addi	a0,a0,-16
    80001a8c:	00813083          	ld	ra,8(sp)
    80001a90:	00013403          	ld	s0,0(sp)
    80001a94:	01010113          	addi	sp,sp,16
    80001a98:	00008067          	ret

0000000080001a9c <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001a9c:	0a050e63          	beqz	a0,80001b58 <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    80001aa0:	ff853703          	ld	a4,-8(a0)
    80001aa4:	00003797          	auipc	a5,0x3
    80001aa8:	57c7b783          	ld	a5,1404(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001aac:	0af71a63          	bne	a4,a5,80001b60 <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    80001ab0:	fe010113          	addi	sp,sp,-32
    80001ab4:	00113c23          	sd	ra,24(sp)
    80001ab8:	00813823          	sd	s0,16(sp)
    80001abc:	00913423          	sd	s1,8(sp)
    80001ac0:	01213023          	sd	s2,0(sp)
    80001ac4:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    80001ac8:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    80001acc:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    80001ad0:	00004597          	auipc	a1,0x4
    80001ad4:	0585b583          	ld	a1,88(a1) # 80005b28 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001ad8:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    80001adc:	00058a63          	beqz	a1,80001af0 <_ZN15MemoryAllocator7memFreeEPv+0x54>
    80001ae0:	0095f863          	bgeu	a1,s1,80001af0 <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    80001ae4:	00058913          	mv	s2,a1
        fm = fm->next;
    80001ae8:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    80001aec:	ff1ff06f          	j	80001adc <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001af0:	00f487b3          	add	a5,s1,a5
    80001af4:	00004717          	auipc	a4,0x4
    80001af8:	fa473703          	ld	a4,-92(a4) # 80005a98 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001afc:	00073703          	ld	a4,0(a4)
    80001b00:	06f76463          	bltu	a4,a5,80001b68 <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    80001b04:	06f5e663          	bltu	a1,a5,80001b70 <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    80001b08:	04090263          	beqz	s2,80001b4c <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    80001b0c:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    80001b10:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    80001b14:	00048513          	mv	a0,s1
    80001b18:	00000097          	auipc	ra,0x0
    80001b1c:	dd0080e7          	jalr	-560(ra) # 800018e8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    80001b20:	00048593          	mv	a1,s1
    80001b24:	00090513          	mv	a0,s2
    80001b28:	00000097          	auipc	ra,0x0
    80001b2c:	dc0080e7          	jalr	-576(ra) # 800018e8 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001b30:	00000513          	li	a0,0
    80001b34:	01813083          	ld	ra,24(sp)
    80001b38:	01013403          	ld	s0,16(sp)
    80001b3c:	00813483          	ld	s1,8(sp)
    80001b40:	00013903          	ld	s2,0(sp)
    80001b44:	02010113          	addi	sp,sp,32
    80001b48:	00008067          	ret
    else fmHead = new_fm;
    80001b4c:	00004797          	auipc	a5,0x4
    80001b50:	fc97be23          	sd	s1,-36(a5) # 80005b28 <_ZN15MemoryAllocator6fmHeadE>
    80001b54:	fbdff06f          	j	80001b10 <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    80001b58:	fff00513          	li	a0,-1
    80001b5c:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001b60:	ffe00513          	li	a0,-2
    80001b64:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001b68:	ffd00513          	li	a0,-3
    80001b6c:	fc9ff06f          	j	80001b34 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001b70:	ffd00513          	li	a0,-3
    80001b74:	fc1ff06f          	j	80001b34 <_ZN15MemoryAllocator7memFreeEPv+0x98>

0000000080001b78 <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001b78:	fe010113          	addi	sp,sp,-32
    80001b7c:	00113c23          	sd	ra,24(sp)
    80001b80:	00813823          	sd	s0,16(sp)
    80001b84:	00913423          	sd	s1,8(sp)
    80001b88:	01213023          	sd	s2,0(sp)
    80001b8c:	02010413          	addi	s0,sp,32
    80001b90:	00050493          	mv	s1,a0
    80001b94:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    80001b98:	01800513          	li	a0,24
    80001b9c:	00000097          	auipc	ra,0x0
    80001ba0:	ce8080e7          	jalr	-792(ra) # 80001884 <_ZN15MemoryAllocator8blockifyEm>
    80001ba4:	00000097          	auipc	ra,0x0
    80001ba8:	d84080e7          	jalr	-636(ra) # 80001928 <_ZN15MemoryAllocator8memAllocEm>
    80001bac:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001bb0:	02050663          	beqz	a0,80001bdc <_ZN10KSemaphore7semOpenEPP4_semj+0x64>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001bb4:	01252023          	sw	s2,0(a0)
    s->blockedHead = nullptr;
    80001bb8:	00053423          	sd	zero,8(a0)
    s->blockedTail = nullptr;
    80001bbc:	00053823          	sd	zero,16(a0)
    return 0;
    80001bc0:	00000513          	li	a0,0
}
    80001bc4:	01813083          	ld	ra,24(sp)
    80001bc8:	01013403          	ld	s0,16(sp)
    80001bcc:	00813483          	ld	s1,8(sp)
    80001bd0:	00013903          	ld	s2,0(sp)
    80001bd4:	02010113          	addi	sp,sp,32
    80001bd8:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001bdc:	fff00513          	li	a0,-1
    80001be0:	fe5ff06f          	j	80001bc4 <_ZN10KSemaphore7semOpenEPP4_semj+0x4c>

0000000080001be4 <_ZN10KSemaphore8semCloseEP4_sem>:

int KSemaphore::semClose(sem_t handle) {
    80001be4:	fe010113          	addi	sp,sp,-32
    80001be8:	00113c23          	sd	ra,24(sp)
    80001bec:	00813823          	sd	s0,16(sp)
    80001bf0:	00913423          	sd	s1,8(sp)
    80001bf4:	02010413          	addi	s0,sp,32
    80001bf8:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001bfc:	00000097          	auipc	ra,0x0
    80001c00:	ea0080e7          	jalr	-352(ra) # 80001a9c <_ZN15MemoryAllocator7memFreeEPv>
    80001c04:	02051263          	bnez	a0,80001c28 <_ZN10KSemaphore8semCloseEP4_sem+0x44>
    *(uint64*)handle = 0xDEAD;
    80001c08:	0000e7b7          	lui	a5,0xe
    80001c0c:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80001c10:	00f4b023          	sd	a5,0(s1)
    handle = nullptr;
    return 0;
}
    80001c14:	01813083          	ld	ra,24(sp)
    80001c18:	01013403          	ld	s0,16(sp)
    80001c1c:	00813483          	ld	s1,8(sp)
    80001c20:	02010113          	addi	sp,sp,32
    80001c24:	00008067          	ret
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001c28:	fff00513          	li	a0,-1
    80001c2c:	fe9ff06f          	j	80001c14 <_ZN10KSemaphore8semCloseEP4_sem+0x30>

0000000080001c30 <_ZN10KSemaphore5blockEv>:
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    80001c30:	ff010113          	addi	sp,sp,-16
    80001c34:	00113423          	sd	ra,8(sp)
    80001c38:	00813023          	sd	s0,0(sp)
    80001c3c:	01010413          	addi	s0,sp,16
    KThread::running->blockedWaiting = 1;
    80001c40:	00004797          	auipc	a5,0x4
    80001c44:	e687b783          	ld	a5,-408(a5) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c48:	0007b783          	ld	a5,0(a5)
    80001c4c:	00100713          	li	a4,1
    80001c50:	02e7ae23          	sw	a4,60(a5)
    if (blockedHead == nullptr) {
    80001c54:	00853703          	ld	a4,8(a0)
    80001c58:	02070e63          	beqz	a4,80001c94 <_ZN10KSemaphore5blockEv+0x64>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001c5c:	01053703          	ld	a4,16(a0)
    80001c60:	02f73423          	sd	a5,40(a4)
        blockedTail = blockedTail->nextBlocked;
    80001c64:	01053783          	ld	a5,16(a0)
    80001c68:	0287b783          	ld	a5,40(a5)
    80001c6c:	00f53823          	sd	a5,16(a0)
    }
    KThread::running = nullptr;
    80001c70:	00004797          	auipc	a5,0x4
    80001c74:	e387b783          	ld	a5,-456(a5) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c78:	0007b023          	sd	zero,0(a5)
    Scheduler::yield();
    80001c7c:	00000097          	auipc	ra,0x0
    80001c80:	bb0080e7          	jalr	-1104(ra) # 8000182c <_ZN9Scheduler5yieldEv>
}
    80001c84:	00813083          	ld	ra,8(sp)
    80001c88:	00013403          	ld	s0,0(sp)
    80001c8c:	01010113          	addi	sp,sp,16
    80001c90:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001c94:	00f53423          	sd	a5,8(a0)
    80001c98:	00f53823          	sd	a5,16(a0)
    80001c9c:	fd5ff06f          	j	80001c70 <_ZN10KSemaphore5blockEv+0x40>

0000000080001ca0 <_ZN10KSemaphore4waitEv>:
    if (val <= 0) block();
    80001ca0:	00052783          	lw	a5,0(a0)
    80001ca4:	00f05a63          	blez	a5,80001cb8 <_ZN10KSemaphore4waitEv+0x18>
    else val--;
    80001ca8:	fff7879b          	addiw	a5,a5,-1
    80001cac:	00f52023          	sw	a5,0(a0)
}
    80001cb0:	00000513          	li	a0,0
    80001cb4:	00008067          	ret
int KSemaphore::wait() {
    80001cb8:	ff010113          	addi	sp,sp,-16
    80001cbc:	00113423          	sd	ra,8(sp)
    80001cc0:	00813023          	sd	s0,0(sp)
    80001cc4:	01010413          	addi	s0,sp,16
    if (val <= 0) block();
    80001cc8:	00000097          	auipc	ra,0x0
    80001ccc:	f68080e7          	jalr	-152(ra) # 80001c30 <_ZN10KSemaphore5blockEv>
}
    80001cd0:	00000513          	li	a0,0
    80001cd4:	00813083          	ld	ra,8(sp)
    80001cd8:	00013403          	ld	s0,0(sp)
    80001cdc:	01010113          	addi	sp,sp,16
    80001ce0:	00008067          	ret

0000000080001ce4 <_ZN10KSemaphore5waitNEj>:
    KThread::running->blockedWaiting = n;
    80001ce4:	00004797          	auipc	a5,0x4
    80001ce8:	dc47b783          	ld	a5,-572(a5) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001cec:	0007b783          	ld	a5,0(a5)
    80001cf0:	02b7ae23          	sw	a1,60(a5)
    if (val < (int)n) block();
    80001cf4:	00052783          	lw	a5,0(a0)
    80001cf8:	0005871b          	sext.w	a4,a1
    80001cfc:	00e7ca63          	blt	a5,a4,80001d10 <_ZN10KSemaphore5waitNEj+0x2c>
    else val -= n;
    80001d00:	40b785bb          	subw	a1,a5,a1
    80001d04:	00b52023          	sw	a1,0(a0)
}
    80001d08:	00000513          	li	a0,0
    80001d0c:	00008067          	ret
int KSemaphore::waitN(unsigned n) {
    80001d10:	ff010113          	addi	sp,sp,-16
    80001d14:	00113423          	sd	ra,8(sp)
    80001d18:	00813023          	sd	s0,0(sp)
    80001d1c:	01010413          	addi	s0,sp,16
    if (val < (int)n) block();
    80001d20:	00000097          	auipc	ra,0x0
    80001d24:	f10080e7          	jalr	-240(ra) # 80001c30 <_ZN10KSemaphore5blockEv>
}
    80001d28:	00000513          	li	a0,0
    80001d2c:	00813083          	ld	ra,8(sp)
    80001d30:	00013403          	ld	s0,0(sp)
    80001d34:	01010113          	addi	sp,sp,16
    80001d38:	00008067          	ret

0000000080001d3c <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    80001d3c:	fd010113          	addi	sp,sp,-48
    80001d40:	02113423          	sd	ra,40(sp)
    80001d44:	02813023          	sd	s0,32(sp)
    80001d48:	00913c23          	sd	s1,24(sp)
    80001d4c:	01213823          	sd	s2,16(sp)
    80001d50:	01313423          	sd	s3,8(sp)
    80001d54:	03010413          	addi	s0,sp,48
    80001d58:	00050913          	mv	s2,a0
    KThread* tek = blockedHead;
    80001d5c:	00853483          	ld	s1,8(a0)
    KThread* ptek = nullptr;
    80001d60:	00000993          	li	s3,0
    80001d64:	0340006f          	j	80001d98 <_ZN10KSemaphore7unblockEv+0x5c>
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
    80001d68:	40e787bb          	subw	a5,a5,a4
    80001d6c:	00f92023          	sw	a5,0(s2)
            Scheduler::put(tek);
    80001d70:	00048513          	mv	a0,s1
    80001d74:	00000097          	auipc	ra,0x0
    80001d78:	a34080e7          	jalr	-1484(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001d7c:	04098063          	beqz	s3,80001dbc <_ZN10KSemaphore7unblockEv+0x80>
            else ptek->nextBlocked = tek->nextBlocked;
    80001d80:	0284b783          	ld	a5,40(s1)
    80001d84:	02f9b423          	sd	a5,40(s3)
            KThread* t = tek;
            tek = tek->nextBlocked;
    80001d88:	0284b783          	ld	a5,40(s1)
            t->nextBlocked = nullptr;
    80001d8c:	0204b423          	sd	zero,40(s1)
            t->blockedWaiting = 0;
    80001d90:	0204ae23          	sw	zero,60(s1)
            tek = tek->nextBlocked;
    80001d94:	00078493          	mv	s1,a5
    while (tek && val > 0) {
    80001d98:	02048863          	beqz	s1,80001dc8 <_ZN10KSemaphore7unblockEv+0x8c>
    80001d9c:	00092783          	lw	a5,0(s2)
    80001da0:	02f05463          	blez	a5,80001dc8 <_ZN10KSemaphore7unblockEv+0x8c>
        if ((int)tek->blockedWaiting <= val) {
    80001da4:	03c4a703          	lw	a4,60(s1)
    80001da8:	0007069b          	sext.w	a3,a4
    80001dac:	fad7dee3          	bge	a5,a3,80001d68 <_ZN10KSemaphore7unblockEv+0x2c>
        }
        else {
            ptek = tek;
    80001db0:	00048993          	mv	s3,s1
            tek = tek->nextBlocked;
    80001db4:	0284b483          	ld	s1,40(s1)
    80001db8:	fe1ff06f          	j	80001d98 <_ZN10KSemaphore7unblockEv+0x5c>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001dbc:	0284b783          	ld	a5,40(s1)
    80001dc0:	00f93423          	sd	a5,8(s2)
    80001dc4:	fc5ff06f          	j	80001d88 <_ZN10KSemaphore7unblockEv+0x4c>
        }
    }
}
    80001dc8:	02813083          	ld	ra,40(sp)
    80001dcc:	02013403          	ld	s0,32(sp)
    80001dd0:	01813483          	ld	s1,24(sp)
    80001dd4:	01013903          	ld	s2,16(sp)
    80001dd8:	00813983          	ld	s3,8(sp)
    80001ddc:	03010113          	addi	sp,sp,48
    80001de0:	00008067          	ret

0000000080001de4 <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80001de4:	ff010113          	addi	sp,sp,-16
    80001de8:	00113423          	sd	ra,8(sp)
    80001dec:	00813023          	sd	s0,0(sp)
    80001df0:	01010413          	addi	s0,sp,16
    val++;
    80001df4:	00052703          	lw	a4,0(a0)
    80001df8:	0017071b          	addiw	a4,a4,1
    80001dfc:	00e52023          	sw	a4,0(a0)
    unblock();
    80001e00:	00000097          	auipc	ra,0x0
    80001e04:	f3c080e7          	jalr	-196(ra) # 80001d3c <_ZN10KSemaphore7unblockEv>
}
    80001e08:	00000513          	li	a0,0
    80001e0c:	00813083          	ld	ra,8(sp)
    80001e10:	00013403          	ld	s0,0(sp)
    80001e14:	01010113          	addi	sp,sp,16
    80001e18:	00008067          	ret

0000000080001e1c <_ZN10KSemaphore7signalNEj>:
int KSemaphore::signalN(unsigned n) {
    80001e1c:	ff010113          	addi	sp,sp,-16
    80001e20:	00113423          	sd	ra,8(sp)
    80001e24:	00813023          	sd	s0,0(sp)
    80001e28:	01010413          	addi	s0,sp,16
    val += n;
    80001e2c:	00052703          	lw	a4,0(a0)
    80001e30:	00b7073b          	addw	a4,a4,a1
    80001e34:	00e52023          	sw	a4,0(a0)
    unblock();
    80001e38:	00000097          	auipc	ra,0x0
    80001e3c:	f04080e7          	jalr	-252(ra) # 80001d3c <_ZN10KSemaphore7unblockEv>
}
    80001e40:	00000513          	li	a0,0
    80001e44:	00813083          	ld	ra,8(sp)
    80001e48:	00013403          	ld	s0,0(sp)
    80001e4c:	01010113          	addi	sp,sp,16
    80001e50:	00008067          	ret

0000000080001e54 <_Z1aPv>:
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    80001e54:	fe010113          	addi	sp,sp,-32
    80001e58:	00113c23          	sd	ra,24(sp)
    80001e5c:	00813823          	sd	s0,16(sp)
    80001e60:	00913423          	sd	s1,8(sp)
    80001e64:	01213023          	sd	s2,0(sp)
    80001e68:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 20; i++) {
    80001e6c:	00000913          	li	s2,0
    80001e70:	0840006f          	j	80001ef4 <_Z1aPv+0xa0>
        sem_wait(zReady);
    80001e74:	00004497          	auipc	s1,0x4
    80001e78:	cbc48493          	addi	s1,s1,-836 # 80005b30 <_ZL6zReady>
    80001e7c:	0004b503          	ld	a0,0(s1)
    80001e80:	fffff097          	auipc	ra,0xfffff
    80001e84:	4e0080e7          	jalr	1248(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    80001e88:	0084b503          	ld	a0,8(s1)
    80001e8c:	fffff097          	auipc	ra,0xfffff
    80001e90:	4d4080e7          	jalr	1236(ra) # 80001360 <sem_wait>
        x = i;
    80001e94:	0124a823          	sw	s2,16(s1)
        y = 10;
    80001e98:	00a00793          	li	a5,10
    80001e9c:	00f4aa23          	sw	a5,20(s1)
        __putc('x');
    80001ea0:	07800513          	li	a0,120
    80001ea4:	00002097          	auipc	ra,0x2
    80001ea8:	788080e7          	jalr	1928(ra) # 8000462c <__putc>
        __putc(x+48);
    80001eac:	0104a503          	lw	a0,16(s1)
    80001eb0:	0305051b          	addiw	a0,a0,48
    80001eb4:	0ff57513          	andi	a0,a0,255
    80001eb8:	00002097          	auipc	ra,0x2
    80001ebc:	774080e7          	jalr	1908(ra) # 8000462c <__putc>
        __putc('\n');
    80001ec0:	00a00513          	li	a0,10
    80001ec4:	00002097          	auipc	ra,0x2
    80001ec8:	768080e7          	jalr	1896(ra) # 8000462c <__putc>
        sem_signal(mutex);
    80001ecc:	0084b503          	ld	a0,8(s1)
    80001ed0:	fffff097          	auipc	ra,0xfffff
    80001ed4:	4dc080e7          	jalr	1244(ra) # 800013ac <sem_signal>
        sem_signal(xyReady);
    80001ed8:	0184b503          	ld	a0,24(s1)
    80001edc:	fffff097          	auipc	ra,0xfffff
    80001ee0:	4d0080e7          	jalr	1232(ra) # 800013ac <sem_signal>
        time_sleep(10);
    80001ee4:	00a00513          	li	a0,10
    80001ee8:	fffff097          	auipc	ra,0xfffff
    80001eec:	5b0080e7          	jalr	1456(ra) # 80001498 <time_sleep>
    for (int i = 0; i < 20; i++) {
    80001ef0:	0019091b          	addiw	s2,s2,1
    80001ef4:	01300793          	li	a5,19
    80001ef8:	f727dee3          	bge	a5,s2,80001e74 <_Z1aPv+0x20>
    }
    sem_signal_n(finished, 2);
    80001efc:	00200593          	li	a1,2
    80001f00:	00004517          	auipc	a0,0x4
    80001f04:	c5053503          	ld	a0,-944(a0) # 80005b50 <_ZL8finished>
    80001f08:	fffff097          	auipc	ra,0xfffff
    80001f0c:	540080e7          	jalr	1344(ra) # 80001448 <sem_signal_n>
}
    80001f10:	01813083          	ld	ra,24(sp)
    80001f14:	01013403          	ld	s0,16(sp)
    80001f18:	00813483          	ld	s1,8(sp)
    80001f1c:	00013903          	ld	s2,0(sp)
    80001f20:	02010113          	addi	sp,sp,32
    80001f24:	00008067          	ret

0000000080001f28 <_Z1bPv>:

void b(void*) {
    80001f28:	fe010113          	addi	sp,sp,-32
    80001f2c:	00113c23          	sd	ra,24(sp)
    80001f30:	00813823          	sd	s0,16(sp)
    80001f34:	00913423          	sd	s1,8(sp)
    80001f38:	01213023          	sd	s2,0(sp)
    80001f3c:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 20; i++) {
    80001f40:	00000913          	li	s2,0
    80001f44:	0500006f          	j	80001f94 <_Z1bPv+0x6c>
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
    80001f48:	0305051b          	addiw	a0,a0,48
    80001f4c:	0ff57513          	andi	a0,a0,255
    80001f50:	00002097          	auipc	ra,0x2
    80001f54:	6dc080e7          	jalr	1756(ra) # 8000462c <__putc>
        __putc('\n');
    80001f58:	00a00513          	li	a0,10
    80001f5c:	00002097          	auipc	ra,0x2
    80001f60:	6d0080e7          	jalr	1744(ra) # 8000462c <__putc>
        sem_signal(mutex);
    80001f64:	00004497          	auipc	s1,0x4
    80001f68:	bcc48493          	addi	s1,s1,-1076 # 80005b30 <_ZL6zReady>
    80001f6c:	0084b503          	ld	a0,8(s1)
    80001f70:	fffff097          	auipc	ra,0xfffff
    80001f74:	43c080e7          	jalr	1084(ra) # 800013ac <sem_signal>
        sem_signal(zReady);
    80001f78:	0004b503          	ld	a0,0(s1)
    80001f7c:	fffff097          	auipc	ra,0xfffff
    80001f80:	430080e7          	jalr	1072(ra) # 800013ac <sem_signal>
        time_sleep(10);
    80001f84:	00a00513          	li	a0,10
    80001f88:	fffff097          	auipc	ra,0xfffff
    80001f8c:	510080e7          	jalr	1296(ra) # 80001498 <time_sleep>
    for (int i = 0; i < 20; i++) {
    80001f90:	0019091b          	addiw	s2,s2,1
    80001f94:	01300793          	li	a5,19
    80001f98:	0927c263          	blt	a5,s2,8000201c <_Z1bPv+0xf4>
        sem_wait(xyReady);
    80001f9c:	00004497          	auipc	s1,0x4
    80001fa0:	b9448493          	addi	s1,s1,-1132 # 80005b30 <_ZL6zReady>
    80001fa4:	0184b503          	ld	a0,24(s1)
    80001fa8:	fffff097          	auipc	ra,0xfffff
    80001fac:	3b8080e7          	jalr	952(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    80001fb0:	0084b503          	ld	a0,8(s1)
    80001fb4:	fffff097          	auipc	ra,0xfffff
    80001fb8:	3ac080e7          	jalr	940(ra) # 80001360 <sem_wait>
        z = x + y;
    80001fbc:	0104a783          	lw	a5,16(s1)
    80001fc0:	0144a703          	lw	a4,20(s1)
    80001fc4:	00e787bb          	addw	a5,a5,a4
    80001fc8:	02f4a423          	sw	a5,40(s1)
        __putc('z');
    80001fcc:	07a00513          	li	a0,122
    80001fd0:	00002097          	auipc	ra,0x2
    80001fd4:	65c080e7          	jalr	1628(ra) # 8000462c <__putc>
        if (z >= 10) {
    80001fd8:	0284a503          	lw	a0,40(s1)
    80001fdc:	00900793          	li	a5,9
    80001fe0:	f6a7d4e3          	bge	a5,a0,80001f48 <_Z1bPv+0x20>
            __putc(z/10+48);
    80001fe4:	00a00493          	li	s1,10
    80001fe8:	0295453b          	divw	a0,a0,s1
    80001fec:	0305051b          	addiw	a0,a0,48
    80001ff0:	0ff57513          	andi	a0,a0,255
    80001ff4:	00002097          	auipc	ra,0x2
    80001ff8:	638080e7          	jalr	1592(ra) # 8000462c <__putc>
            __putc(z%10+48);
    80001ffc:	00004517          	auipc	a0,0x4
    80002000:	b5c52503          	lw	a0,-1188(a0) # 80005b58 <_ZL1z>
    80002004:	0295653b          	remw	a0,a0,s1
    80002008:	0305051b          	addiw	a0,a0,48
    8000200c:	0ff57513          	andi	a0,a0,255
    80002010:	00002097          	auipc	ra,0x2
    80002014:	61c080e7          	jalr	1564(ra) # 8000462c <__putc>
    80002018:	f41ff06f          	j	80001f58 <_Z1bPv+0x30>
    }
    sem_signal_n(finished, 2);
    8000201c:	00200593          	li	a1,2
    80002020:	00004517          	auipc	a0,0x4
    80002024:	b3053503          	ld	a0,-1232(a0) # 80005b50 <_ZL8finished>
    80002028:	fffff097          	auipc	ra,0xfffff
    8000202c:	420080e7          	jalr	1056(ra) # 80001448 <sem_signal_n>
}
    80002030:	01813083          	ld	ra,24(sp)
    80002034:	01013403          	ld	s0,16(sp)
    80002038:	00813483          	ld	s1,8(sp)
    8000203c:	00013903          	ld	s2,0(sp)
    80002040:	02010113          	addi	sp,sp,32
    80002044:	00008067          	ret

0000000080002048 <userMain>:

extern "C" void userMain() {
    80002048:	fd010113          	addi	sp,sp,-48
    8000204c:	02113423          	sd	ra,40(sp)
    80002050:	02813023          	sd	s0,32(sp)
    80002054:	00913c23          	sd	s1,24(sp)
    80002058:	03010413          	addi	s0,sp,48
    sem_open(&mutex, 1);
    8000205c:	00004497          	auipc	s1,0x4
    80002060:	ad448493          	addi	s1,s1,-1324 # 80005b30 <_ZL6zReady>
    80002064:	00100593          	li	a1,1
    80002068:	00004517          	auipc	a0,0x4
    8000206c:	ad050513          	addi	a0,a0,-1328 # 80005b38 <_ZL5mutex>
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	254080e7          	jalr	596(ra) # 800012c4 <sem_open>
    sem_open(&xyReady, 0);
    80002078:	00000593          	li	a1,0
    8000207c:	00004517          	auipc	a0,0x4
    80002080:	acc50513          	addi	a0,a0,-1332 # 80005b48 <_ZL7xyReady>
    80002084:	fffff097          	auipc	ra,0xfffff
    80002088:	240080e7          	jalr	576(ra) # 800012c4 <sem_open>
    sem_open(&zReady, 1);
    8000208c:	00100593          	li	a1,1
    80002090:	00048513          	mv	a0,s1
    80002094:	fffff097          	auipc	ra,0xfffff
    80002098:	230080e7          	jalr	560(ra) # 800012c4 <sem_open>
    sem_open(&finished, 0);
    8000209c:	00000593          	li	a1,0
    800020a0:	00004517          	auipc	a0,0x4
    800020a4:	ab050513          	addi	a0,a0,-1360 # 80005b50 <_ZL8finished>
    800020a8:	fffff097          	auipc	ra,0xfffff
    800020ac:	21c080e7          	jalr	540(ra) # 800012c4 <sem_open>

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    800020b0:	00000613          	li	a2,0
    800020b4:	00000597          	auipc	a1,0x0
    800020b8:	da058593          	addi	a1,a1,-608 # 80001e54 <_Z1aPv>
    800020bc:	fd840513          	addi	a0,s0,-40
    800020c0:	fffff097          	auipc	ra,0xfffff
    800020c4:	124080e7          	jalr	292(ra) # 800011e4 <thread_create>
    thread_create(&t2, &b, 0);
    800020c8:	00000613          	li	a2,0
    800020cc:	00000597          	auipc	a1,0x0
    800020d0:	e5c58593          	addi	a1,a1,-420 # 80001f28 <_Z1bPv>
    800020d4:	fd040513          	addi	a0,s0,-48
    800020d8:	fffff097          	auipc	ra,0xfffff
    800020dc:	10c080e7          	jalr	268(ra) # 800011e4 <thread_create>

    sem_wait_n(finished, 4);
    800020e0:	00400593          	li	a1,4
    800020e4:	0204b503          	ld	a0,32(s1)
    800020e8:	fffff097          	auipc	ra,0xfffff
    800020ec:	310080e7          	jalr	784(ra) # 800013f8 <sem_wait_n>
    __putc('f');
    800020f0:	06600513          	li	a0,102
    800020f4:	00002097          	auipc	ra,0x2
    800020f8:	538080e7          	jalr	1336(ra) # 8000462c <__putc>
    __putc('i');
    800020fc:	06900513          	li	a0,105
    80002100:	00002097          	auipc	ra,0x2
    80002104:	52c080e7          	jalr	1324(ra) # 8000462c <__putc>
    __putc('n');
    80002108:	06e00513          	li	a0,110
    8000210c:	00002097          	auipc	ra,0x2
    80002110:	520080e7          	jalr	1312(ra) # 8000462c <__putc>
    __putc('\n');
    80002114:	00a00513          	li	a0,10
    80002118:	00002097          	auipc	ra,0x2
    8000211c:	514080e7          	jalr	1300(ra) # 8000462c <__putc>

    sem_close(mutex);
    80002120:	0084b503          	ld	a0,8(s1)
    80002124:	fffff097          	auipc	ra,0xfffff
    80002128:	1f0080e7          	jalr	496(ra) # 80001314 <sem_close>
    sem_close(xyReady);
    8000212c:	0184b503          	ld	a0,24(s1)
    80002130:	fffff097          	auipc	ra,0xfffff
    80002134:	1e4080e7          	jalr	484(ra) # 80001314 <sem_close>
    sem_close(zReady);
    80002138:	0004b503          	ld	a0,0(s1)
    8000213c:	fffff097          	auipc	ra,0xfffff
    80002140:	1d8080e7          	jalr	472(ra) # 80001314 <sem_close>
}
    80002144:	02813083          	ld	ra,40(sp)
    80002148:	02013403          	ld	s0,32(sp)
    8000214c:	01813483          	ld	s1,24(sp)
    80002150:	03010113          	addi	sp,sp,48
    80002154:	00008067          	ret

0000000080002158 <user_entry>:
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    80002158:	ff010113          	addi	sp,sp,-16
    8000215c:	00113423          	sd	ra,8(sp)
    80002160:	00813023          	sd	s0,0(sp)
    80002164:	01010413          	addi	s0,sp,16
    __putc('h');
    80002168:	06800513          	li	a0,104
    8000216c:	00002097          	auipc	ra,0x2
    80002170:	4c0080e7          	jalr	1216(ra) # 8000462c <__putc>
    __putc('i');
    80002174:	06900513          	li	a0,105
    80002178:	00002097          	auipc	ra,0x2
    8000217c:	4b4080e7          	jalr	1204(ra) # 8000462c <__putc>
    __putc('\n');
    80002180:	00a00513          	li	a0,10
    80002184:	00002097          	auipc	ra,0x2
    80002188:	4a8080e7          	jalr	1192(ra) # 8000462c <__putc>

    userMain();
    8000218c:	00000097          	auipc	ra,0x0
    80002190:	ebc080e7          	jalr	-324(ra) # 80002048 <userMain>
}
    80002194:	00813083          	ld	ra,8(sp)
    80002198:	00013403          	ld	s0,0(sp)
    8000219c:	01010113          	addi	sp,sp,16
    800021a0:	00008067          	ret

00000000800021a4 <main>:

extern "C" void main() {
    800021a4:	fd010113          	addi	sp,sp,-48
    800021a8:	02113423          	sd	ra,40(sp)
    800021ac:	02813023          	sd	s0,32(sp)
    800021b0:	00913c23          	sd	s1,24(sp)
    800021b4:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    800021b8:	fffff097          	auipc	ra,0xfffff
    800021bc:	6ec080e7          	jalr	1772(ra) # 800018a4 <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    800021c0:	00004297          	auipc	t0,0x4
    800021c4:	8d02b283          	ld	t0,-1840(t0) # 80005a90 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    800021c8:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    800021cc:	00000097          	auipc	ra,0x0
    800021d0:	88c080e7          	jalr	-1908(ra) # 80001a58 <_ZN15MemoryAllocator13allocateStackEv>
    800021d4:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    800021d8:	00048693          	mv	a3,s1
    800021dc:	00000613          	li	a2,0
    800021e0:	00000597          	auipc	a1,0x0
    800021e4:	f7858593          	addi	a1,a1,-136 # 80002158 <user_entry>
    800021e8:	fd840513          	addi	a0,s0,-40
    800021ec:	fffff097          	auipc	ra,0xfffff
    800021f0:	4d8080e7          	jalr	1240(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    800021f4:	fe0512e3          	bnez	a0,800021d8 <main+0x34>

    // poziv za promenu konteksta
    thread_dispatch();
    800021f8:	fffff097          	auipc	ra,0xfffff
    800021fc:	084080e7          	jalr	132(ra) # 8000127c <thread_dispatch>
    80002200:	02813083          	ld	ra,40(sp)
    80002204:	02013403          	ld	s0,32(sp)
    80002208:	01813483          	ld	s1,24(sp)
    8000220c:	03010113          	addi	sp,sp,48
    80002210:	00008067          	ret

0000000080002214 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    80002214:	ff010113          	addi	sp,sp,-16
    80002218:	00813423          	sd	s0,8(sp)
    8000221c:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    80002220:	00004797          	auipc	a5,0x4
    80002224:	8887b783          	ld	a5,-1912(a5) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80002228:	0007b783          	ld	a5,0(a5)
    8000222c:	00078a63          	beqz	a5,80002240 <get_sp+0x2c>
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static int sleep(time_t time);
    static void tryWake();
    uint64 getSp() { return sp; }
    80002230:	0007b503          	ld	a0,0(a5)
    else return Scheduler::bootSp;
}
    80002234:	00813403          	ld	s0,8(sp)
    80002238:	01010113          	addi	sp,sp,16
    8000223c:	00008067          	ret
    else return Scheduler::bootSp;
    80002240:	00004797          	auipc	a5,0x4
    80002244:	8407b783          	ld	a5,-1984(a5) # 80005a80 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002248:	0007b503          	ld	a0,0(a5)
    8000224c:	fe9ff06f          	j	80002234 <get_sp+0x20>

0000000080002250 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    80002250:	ff010113          	addi	sp,sp,-16
    80002254:	00813423          	sd	s0,8(sp)
    80002258:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    8000225c:	00004797          	auipc	a5,0x4
    80002260:	84c7b783          	ld	a5,-1972(a5) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80002264:	0007b783          	ld	a5,0(a5)
    80002268:	00078a63          	beqz	a5,8000227c <set_sp+0x2c>
    void setSp(uint64 new_sp) { sp = new_sp; }
    8000226c:	00a7b023          	sd	a0,0(a5)
    else Scheduler::bootSp = new_sp;
}
    80002270:	00813403          	ld	s0,8(sp)
    80002274:	01010113          	addi	sp,sp,16
    80002278:	00008067          	ret
    else Scheduler::bootSp = new_sp;
    8000227c:	00004797          	auipc	a5,0x4
    80002280:	8047b783          	ld	a5,-2044(a5) # 80005a80 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002284:	00a7b023          	sd	a0,0(a5)
}
    80002288:	fe9ff06f          	j	80002270 <set_sp+0x20>

000000008000228c <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    8000228c:	fd010113          	addi	sp,sp,-48
    80002290:	02113423          	sd	ra,40(sp)
    80002294:	02813023          	sd	s0,32(sp)
    80002298:	00913c23          	sd	s1,24(sp)
    8000229c:	01213823          	sd	s2,16(sp)
    800022a0:	01313423          	sd	s3,8(sp)
    800022a4:	01413023          	sd	s4,0(sp)
    800022a8:	03010413          	addi	s0,sp,48
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    800022ac:	00053783          	ld	a5,0(a0)
    800022b0:	fff00493          	li	s1,-1
    800022b4:	0014d493          	srli	s1,s1,0x1
    800022b8:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    800022bc:	2207c463          	bltz	a5,800024e4 <trap_dispatch+0x258>
    800022c0:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    800022c4:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    800022c8:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    800022cc:	00000097          	auipc	ra,0x0
    800022d0:	f48080e7          	jalr	-184(ra) # 80002214 <get_sp>
    800022d4:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    800022d8:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    800022dc:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    800022e0:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    800022e4:	00700793          	li	a5,7
    800022e8:	00f48c63          	beq	s1,a5,80002300 <trap_dispatch+0x74>
    800022ec:	0297e263          	bltu	a5,s1,80002310 <trap_dispatch+0x84>
    800022f0:	00200793          	li	a5,2
    800022f4:	1cf48863          	beq	s1,a5,800024c4 <trap_dispatch+0x238>
    800022f8:	00500793          	li	a5,5
    800022fc:	1cf49c63          	bne	s1,a5,800024d4 <trap_dispatch+0x248>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80002300:	06e00513          	li	a0,110
    80002304:	00002097          	auipc	ra,0x2
    80002308:	328080e7          	jalr	808(ra) # 8000462c <__putc>
                break;
    8000230c:	1e80006f          	j	800024f4 <trap_dispatch+0x268>
        switch (cause) {
    80002310:	ff848493          	addi	s1,s1,-8
    80002314:	00100793          	li	a5,1
    80002318:	1a97ee63          	bltu	a5,s1,800024d4 <trap_dispatch+0x248>
                switch (tf->a0) {
    8000231c:	00893783          	ld	a5,8(s2)
    80002320:	03100713          	li	a4,49
    80002324:	1cf76863          	bltu	a4,a5,800024f4 <trap_dispatch+0x268>
    80002328:	00279793          	slli	a5,a5,0x2
    8000232c:	00003717          	auipc	a4,0x3
    80002330:	cfc70713          	addi	a4,a4,-772 # 80005028 <CONSOLE_STATUS+0x18>
    80002334:	00e787b3          	add	a5,a5,a4
    80002338:	0007a783          	lw	a5,0(a5)
    8000233c:	00e787b3          	add	a5,a5,a4
    80002340:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    80002344:	01093503          	ld	a0,16(s2)
    80002348:	fffff097          	auipc	ra,0xfffff
    8000234c:	5e0080e7          	jalr	1504(ra) # 80001928 <_ZN15MemoryAllocator8memAllocEm>
    80002350:	00a93423          	sd	a0,8(s2)
                        break;
    80002354:	1a00006f          	j	800024f4 <trap_dispatch+0x268>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    80002358:	01093503          	ld	a0,16(s2)
    8000235c:	fffff097          	auipc	ra,0xfffff
    80002360:	740080e7          	jalr	1856(ra) # 80001a9c <_ZN15MemoryAllocator7memFreeEPv>
    80002364:	00a93423          	sd	a0,8(s2)
                        break;
    80002368:	18c0006f          	j	800024f4 <trap_dispatch+0x268>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, MemoryAllocator::allocateStack());
    8000236c:	01093483          	ld	s1,16(s2)
    80002370:	01893983          	ld	s3,24(s2)
    80002374:	02093a03          	ld	s4,32(s2)
    80002378:	fffff097          	auipc	ra,0xfffff
    8000237c:	6e0080e7          	jalr	1760(ra) # 80001a58 <_ZN15MemoryAllocator13allocateStackEv>
    80002380:	00050693          	mv	a3,a0
    80002384:	000a0613          	mv	a2,s4
    80002388:	00098593          	mv	a1,s3
    8000238c:	00048513          	mv	a0,s1
    80002390:	fffff097          	auipc	ra,0xfffff
    80002394:	334080e7          	jalr	820(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002398:	00a93423          	sd	a0,8(s2)
                        break;
    8000239c:	1580006f          	j	800024f4 <trap_dispatch+0x268>
                        tf->a0 = KThread::threadExit();
    800023a0:	fffff097          	auipc	ra,0xfffff
    800023a4:	2a8080e7          	jalr	680(ra) # 80001648 <_ZN7KThread10threadExitEv>
    800023a8:	00a93423          	sd	a0,8(s2)
                        break;
    800023ac:	1480006f          	j	800024f4 <trap_dispatch+0x268>
                        Scheduler::yield();
    800023b0:	fffff097          	auipc	ra,0xfffff
    800023b4:	47c080e7          	jalr	1148(ra) # 8000182c <_ZN9Scheduler5yieldEv>
                        break;
    800023b8:	13c0006f          	j	800024f4 <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
    800023bc:	01892583          	lw	a1,24(s2)
    800023c0:	01093503          	ld	a0,16(s2)
    800023c4:	fffff097          	auipc	ra,0xfffff
    800023c8:	7b4080e7          	jalr	1972(ra) # 80001b78 <_ZN10KSemaphore7semOpenEPP4_semj>
    800023cc:	00a93423          	sd	a0,8(s2)
                        break;
    800023d0:	1240006f          	j	800024f4 <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
    800023d4:	01093503          	ld	a0,16(s2)
    800023d8:	00000097          	auipc	ra,0x0
    800023dc:	80c080e7          	jalr	-2036(ra) # 80001be4 <_ZN10KSemaphore8semCloseEP4_sem>
    800023e0:	00a93423          	sd	a0,8(s2)
                        break;
    800023e4:	1100006f          	j	800024f4 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800023e8:	01093503          	ld	a0,16(s2)
    800023ec:	00053703          	ld	a4,0(a0)
    800023f0:	0000e7b7          	lui	a5,0xe
    800023f4:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800023f8:	00f71863          	bne	a4,a5,80002408 <trap_dispatch+0x17c>
    800023fc:	fff00793          	li	a5,-1
    80002400:	00f93423          	sd	a5,8(s2)
    80002404:	0f00006f          	j	800024f4 <trap_dispatch+0x268>
                            tf->a0 = sem->wait();
    80002408:	00000097          	auipc	ra,0x0
    8000240c:	898080e7          	jalr	-1896(ra) # 80001ca0 <_ZN10KSemaphore4waitEv>
    80002410:	00a93423          	sd	a0,8(s2)
    80002414:	0e00006f          	j	800024f4 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002418:	01093503          	ld	a0,16(s2)
    8000241c:	00053703          	ld	a4,0(a0)
    80002420:	0000e7b7          	lui	a5,0xe
    80002424:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002428:	00f71863          	bne	a4,a5,80002438 <trap_dispatch+0x1ac>
    8000242c:	fff00793          	li	a5,-1
    80002430:	00f93423          	sd	a5,8(s2)
    80002434:	0c00006f          	j	800024f4 <trap_dispatch+0x268>
                            tf->a0 = sem->signal();
    80002438:	00000097          	auipc	ra,0x0
    8000243c:	9ac080e7          	jalr	-1620(ra) # 80001de4 <_ZN10KSemaphore6signalEv>
    80002440:	00a93423          	sd	a0,8(s2)
    80002444:	0b00006f          	j	800024f4 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002448:	01093503          	ld	a0,16(s2)
    8000244c:	00053703          	ld	a4,0(a0)
    80002450:	0000e7b7          	lui	a5,0xe
    80002454:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002458:	00f71863          	bne	a4,a5,80002468 <trap_dispatch+0x1dc>
    8000245c:	fff00793          	li	a5,-1
    80002460:	00f93423          	sd	a5,8(s2)
    80002464:	0900006f          	j	800024f4 <trap_dispatch+0x268>
                            tf->a0 = sem->waitN(tf->a2);
    80002468:	01892583          	lw	a1,24(s2)
    8000246c:	00000097          	auipc	ra,0x0
    80002470:	878080e7          	jalr	-1928(ra) # 80001ce4 <_ZN10KSemaphore5waitNEj>
    80002474:	00a93423          	sd	a0,8(s2)
    80002478:	07c0006f          	j	800024f4 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    8000247c:	01093503          	ld	a0,16(s2)
    80002480:	00053703          	ld	a4,0(a0)
    80002484:	0000e7b7          	lui	a5,0xe
    80002488:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    8000248c:	00f71863          	bne	a4,a5,8000249c <trap_dispatch+0x210>
    80002490:	fff00793          	li	a5,-1
    80002494:	00f93423          	sd	a5,8(s2)
    80002498:	05c0006f          	j	800024f4 <trap_dispatch+0x268>
                            tf->a0 = sem->signalN(tf->a2);
    8000249c:	01892583          	lw	a1,24(s2)
    800024a0:	00000097          	auipc	ra,0x0
    800024a4:	97c080e7          	jalr	-1668(ra) # 80001e1c <_ZN10KSemaphore7signalNEj>
    800024a8:	00a93423          	sd	a0,8(s2)
    800024ac:	0480006f          	j	800024f4 <trap_dispatch+0x268>
                        tf->a0 = KThread::sleep(tf->a1);
    800024b0:	01093503          	ld	a0,16(s2)
    800024b4:	fffff097          	auipc	ra,0xfffff
    800024b8:	064080e7          	jalr	100(ra) # 80001518 <_ZN7KThread5sleepEm>
    800024bc:	00a93423          	sd	a0,8(s2)
                        break;
    800024c0:	0340006f          	j	800024f4 <trap_dispatch+0x268>
                __putc('f');
    800024c4:	06600513          	li	a0,102
    800024c8:	00002097          	auipc	ra,0x2
    800024cc:	164080e7          	jalr	356(ra) # 8000462c <__putc>
                break;
    800024d0:	0240006f          	j	800024f4 <trap_dispatch+0x268>
            default:
                __putc('d');
    800024d4:	06400513          	li	a0,100
    800024d8:	00002097          	auipc	ra,0x2
    800024dc:	154080e7          	jalr	340(ra) # 8000462c <__putc>
    800024e0:	0140006f          	j	800024f4 <trap_dispatch+0x268>
        }
    } else {
        if (cause == 1) {
    800024e4:	00100793          	li	a5,1
    800024e8:	02f48663          	beq	s1,a5,80002514 <trap_dispatch+0x288>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
            KThread::tryWake();
        }
        if (cause == 9) {
    800024ec:	00900793          	li	a5,9
    800024f0:	04f48e63          	beq	s1,a5,8000254c <trap_dispatch+0x2c0>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    800024f4:	02813083          	ld	ra,40(sp)
    800024f8:	02013403          	ld	s0,32(sp)
    800024fc:	01813483          	ld	s1,24(sp)
    80002500:	01013903          	ld	s2,16(sp)
    80002504:	00813983          	ld	s3,8(sp)
    80002508:	00013a03          	ld	s4,0(sp)
    8000250c:	03010113          	addi	sp,sp,48
    80002510:	00008067          	ret
            asm volatile("li t0, 0x2");
    80002514:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    80002518:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    8000251c:	00003717          	auipc	a4,0x3
    80002520:	58473703          	ld	a4,1412(a4) # 80005aa0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80002524:	00073783          	ld	a5,0(a4)
    80002528:	fff78793          	addi	a5,a5,-1
    8000252c:	00f73023          	sd	a5,0(a4)
    80002530:	00078863          	beqz	a5,80002540 <trap_dispatch+0x2b4>
            KThread::tryWake();
    80002534:	fffff097          	auipc	ra,0xfffff
    80002538:	094080e7          	jalr	148(ra) # 800015c8 <_ZN7KThread7tryWakeEv>
    8000253c:	fb1ff06f          	j	800024ec <trap_dispatch+0x260>
            if (--KThread::timeLeft == 0) Scheduler::yield();
    80002540:	fffff097          	auipc	ra,0xfffff
    80002544:	2ec080e7          	jalr	748(ra) # 8000182c <_ZN9Scheduler5yieldEv>
    80002548:	fedff06f          	j	80002534 <trap_dispatch+0x2a8>
            asm volatile("li t0, 0x200");
    8000254c:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    80002550:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    80002554:	00001097          	auipc	ra,0x1
    80002558:	870080e7          	jalr	-1936(ra) # 80002dc4 <plic_claim>
            plic_complete(id);
    8000255c:	00001097          	auipc	ra,0x1
    80002560:	8a0080e7          	jalr	-1888(ra) # 80002dfc <plic_complete>
    80002564:	f91ff06f          	j	800024f4 <trap_dispatch+0x268>

0000000080002568 <start>:
    80002568:	ff010113          	addi	sp,sp,-16
    8000256c:	00813423          	sd	s0,8(sp)
    80002570:	01010413          	addi	s0,sp,16
    80002574:	300027f3          	csrr	a5,mstatus
    80002578:	ffffe737          	lui	a4,0xffffe
    8000257c:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff7a4f>
    80002580:	00e7f7b3          	and	a5,a5,a4
    80002584:	00001737          	lui	a4,0x1
    80002588:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    8000258c:	00e7e7b3          	or	a5,a5,a4
    80002590:	30079073          	csrw	mstatus,a5
    80002594:	00000797          	auipc	a5,0x0
    80002598:	16078793          	addi	a5,a5,352 # 800026f4 <system_main>
    8000259c:	34179073          	csrw	mepc,a5
    800025a0:	00000793          	li	a5,0
    800025a4:	18079073          	csrw	satp,a5
    800025a8:	000107b7          	lui	a5,0x10
    800025ac:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800025b0:	30279073          	csrw	medeleg,a5
    800025b4:	30379073          	csrw	mideleg,a5
    800025b8:	104027f3          	csrr	a5,sie
    800025bc:	2227e793          	ori	a5,a5,546
    800025c0:	10479073          	csrw	sie,a5
    800025c4:	fff00793          	li	a5,-1
    800025c8:	00a7d793          	srli	a5,a5,0xa
    800025cc:	3b079073          	csrw	pmpaddr0,a5
    800025d0:	00f00793          	li	a5,15
    800025d4:	3a079073          	csrw	pmpcfg0,a5
    800025d8:	f14027f3          	csrr	a5,mhartid
    800025dc:	0200c737          	lui	a4,0x200c
    800025e0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800025e4:	0007869b          	sext.w	a3,a5
    800025e8:	00269713          	slli	a4,a3,0x2
    800025ec:	000f4637          	lui	a2,0xf4
    800025f0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800025f4:	00d70733          	add	a4,a4,a3
    800025f8:	0037979b          	slliw	a5,a5,0x3
    800025fc:	020046b7          	lui	a3,0x2004
    80002600:	00d787b3          	add	a5,a5,a3
    80002604:	00c585b3          	add	a1,a1,a2
    80002608:	00371693          	slli	a3,a4,0x3
    8000260c:	00003717          	auipc	a4,0x3
    80002610:	55470713          	addi	a4,a4,1364 # 80005b60 <timer_scratch>
    80002614:	00b7b023          	sd	a1,0(a5)
    80002618:	00d70733          	add	a4,a4,a3
    8000261c:	00f73c23          	sd	a5,24(a4)
    80002620:	02c73023          	sd	a2,32(a4)
    80002624:	34071073          	csrw	mscratch,a4
    80002628:	00000797          	auipc	a5,0x0
    8000262c:	6e878793          	addi	a5,a5,1768 # 80002d10 <timervec>
    80002630:	30579073          	csrw	mtvec,a5
    80002634:	300027f3          	csrr	a5,mstatus
    80002638:	0087e793          	ori	a5,a5,8
    8000263c:	30079073          	csrw	mstatus,a5
    80002640:	304027f3          	csrr	a5,mie
    80002644:	0807e793          	ori	a5,a5,128
    80002648:	30479073          	csrw	mie,a5
    8000264c:	f14027f3          	csrr	a5,mhartid
    80002650:	0007879b          	sext.w	a5,a5
    80002654:	00078213          	mv	tp,a5
    80002658:	30200073          	mret
    8000265c:	00813403          	ld	s0,8(sp)
    80002660:	01010113          	addi	sp,sp,16
    80002664:	00008067          	ret

0000000080002668 <timerinit>:
    80002668:	ff010113          	addi	sp,sp,-16
    8000266c:	00813423          	sd	s0,8(sp)
    80002670:	01010413          	addi	s0,sp,16
    80002674:	f14027f3          	csrr	a5,mhartid
    80002678:	0200c737          	lui	a4,0x200c
    8000267c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002680:	0007869b          	sext.w	a3,a5
    80002684:	00269713          	slli	a4,a3,0x2
    80002688:	000f4637          	lui	a2,0xf4
    8000268c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002690:	00d70733          	add	a4,a4,a3
    80002694:	0037979b          	slliw	a5,a5,0x3
    80002698:	020046b7          	lui	a3,0x2004
    8000269c:	00d787b3          	add	a5,a5,a3
    800026a0:	00c585b3          	add	a1,a1,a2
    800026a4:	00371693          	slli	a3,a4,0x3
    800026a8:	00003717          	auipc	a4,0x3
    800026ac:	4b870713          	addi	a4,a4,1208 # 80005b60 <timer_scratch>
    800026b0:	00b7b023          	sd	a1,0(a5)
    800026b4:	00d70733          	add	a4,a4,a3
    800026b8:	00f73c23          	sd	a5,24(a4)
    800026bc:	02c73023          	sd	a2,32(a4)
    800026c0:	34071073          	csrw	mscratch,a4
    800026c4:	00000797          	auipc	a5,0x0
    800026c8:	64c78793          	addi	a5,a5,1612 # 80002d10 <timervec>
    800026cc:	30579073          	csrw	mtvec,a5
    800026d0:	300027f3          	csrr	a5,mstatus
    800026d4:	0087e793          	ori	a5,a5,8
    800026d8:	30079073          	csrw	mstatus,a5
    800026dc:	304027f3          	csrr	a5,mie
    800026e0:	0807e793          	ori	a5,a5,128
    800026e4:	30479073          	csrw	mie,a5
    800026e8:	00813403          	ld	s0,8(sp)
    800026ec:	01010113          	addi	sp,sp,16
    800026f0:	00008067          	ret

00000000800026f4 <system_main>:
    800026f4:	fe010113          	addi	sp,sp,-32
    800026f8:	00813823          	sd	s0,16(sp)
    800026fc:	00913423          	sd	s1,8(sp)
    80002700:	00113c23          	sd	ra,24(sp)
    80002704:	02010413          	addi	s0,sp,32
    80002708:	00000097          	auipc	ra,0x0
    8000270c:	0c4080e7          	jalr	196(ra) # 800027cc <cpuid>
    80002710:	00003497          	auipc	s1,0x3
    80002714:	3b048493          	addi	s1,s1,944 # 80005ac0 <started>
    80002718:	02050263          	beqz	a0,8000273c <system_main+0x48>
    8000271c:	0004a783          	lw	a5,0(s1)
    80002720:	0007879b          	sext.w	a5,a5
    80002724:	fe078ce3          	beqz	a5,8000271c <system_main+0x28>
    80002728:	0ff0000f          	fence
    8000272c:	00003517          	auipc	a0,0x3
    80002730:	9f450513          	addi	a0,a0,-1548 # 80005120 <CONSOLE_STATUS+0x110>
    80002734:	00001097          	auipc	ra,0x1
    80002738:	a78080e7          	jalr	-1416(ra) # 800031ac <panic>
    8000273c:	00001097          	auipc	ra,0x1
    80002740:	9cc080e7          	jalr	-1588(ra) # 80003108 <consoleinit>
    80002744:	00001097          	auipc	ra,0x1
    80002748:	158080e7          	jalr	344(ra) # 8000389c <printfinit>
    8000274c:	00003517          	auipc	a0,0x3
    80002750:	ab450513          	addi	a0,a0,-1356 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002754:	00001097          	auipc	ra,0x1
    80002758:	ab4080e7          	jalr	-1356(ra) # 80003208 <__printf>
    8000275c:	00003517          	auipc	a0,0x3
    80002760:	99450513          	addi	a0,a0,-1644 # 800050f0 <CONSOLE_STATUS+0xe0>
    80002764:	00001097          	auipc	ra,0x1
    80002768:	aa4080e7          	jalr	-1372(ra) # 80003208 <__printf>
    8000276c:	00003517          	auipc	a0,0x3
    80002770:	a9450513          	addi	a0,a0,-1388 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002774:	00001097          	auipc	ra,0x1
    80002778:	a94080e7          	jalr	-1388(ra) # 80003208 <__printf>
    8000277c:	00001097          	auipc	ra,0x1
    80002780:	4ac080e7          	jalr	1196(ra) # 80003c28 <kinit>
    80002784:	00000097          	auipc	ra,0x0
    80002788:	148080e7          	jalr	328(ra) # 800028cc <trapinit>
    8000278c:	00000097          	auipc	ra,0x0
    80002790:	16c080e7          	jalr	364(ra) # 800028f8 <trapinithart>
    80002794:	00000097          	auipc	ra,0x0
    80002798:	5bc080e7          	jalr	1468(ra) # 80002d50 <plicinit>
    8000279c:	00000097          	auipc	ra,0x0
    800027a0:	5dc080e7          	jalr	1500(ra) # 80002d78 <plicinithart>
    800027a4:	00000097          	auipc	ra,0x0
    800027a8:	078080e7          	jalr	120(ra) # 8000281c <userinit>
    800027ac:	0ff0000f          	fence
    800027b0:	00100793          	li	a5,1
    800027b4:	00003517          	auipc	a0,0x3
    800027b8:	95450513          	addi	a0,a0,-1708 # 80005108 <CONSOLE_STATUS+0xf8>
    800027bc:	00f4a023          	sw	a5,0(s1)
    800027c0:	00001097          	auipc	ra,0x1
    800027c4:	a48080e7          	jalr	-1464(ra) # 80003208 <__printf>
    800027c8:	0000006f          	j	800027c8 <system_main+0xd4>

00000000800027cc <cpuid>:
    800027cc:	ff010113          	addi	sp,sp,-16
    800027d0:	00813423          	sd	s0,8(sp)
    800027d4:	01010413          	addi	s0,sp,16
    800027d8:	00020513          	mv	a0,tp
    800027dc:	00813403          	ld	s0,8(sp)
    800027e0:	0005051b          	sext.w	a0,a0
    800027e4:	01010113          	addi	sp,sp,16
    800027e8:	00008067          	ret

00000000800027ec <mycpu>:
    800027ec:	ff010113          	addi	sp,sp,-16
    800027f0:	00813423          	sd	s0,8(sp)
    800027f4:	01010413          	addi	s0,sp,16
    800027f8:	00020793          	mv	a5,tp
    800027fc:	00813403          	ld	s0,8(sp)
    80002800:	0007879b          	sext.w	a5,a5
    80002804:	00779793          	slli	a5,a5,0x7
    80002808:	00004517          	auipc	a0,0x4
    8000280c:	38850513          	addi	a0,a0,904 # 80006b90 <cpus>
    80002810:	00f50533          	add	a0,a0,a5
    80002814:	01010113          	addi	sp,sp,16
    80002818:	00008067          	ret

000000008000281c <userinit>:
    8000281c:	ff010113          	addi	sp,sp,-16
    80002820:	00813423          	sd	s0,8(sp)
    80002824:	01010413          	addi	s0,sp,16
    80002828:	00813403          	ld	s0,8(sp)
    8000282c:	01010113          	addi	sp,sp,16
    80002830:	00000317          	auipc	t1,0x0
    80002834:	97430067          	jr	-1676(t1) # 800021a4 <main>

0000000080002838 <either_copyout>:
    80002838:	ff010113          	addi	sp,sp,-16
    8000283c:	00813023          	sd	s0,0(sp)
    80002840:	00113423          	sd	ra,8(sp)
    80002844:	01010413          	addi	s0,sp,16
    80002848:	02051663          	bnez	a0,80002874 <either_copyout+0x3c>
    8000284c:	00058513          	mv	a0,a1
    80002850:	00060593          	mv	a1,a2
    80002854:	0006861b          	sext.w	a2,a3
    80002858:	00002097          	auipc	ra,0x2
    8000285c:	c5c080e7          	jalr	-932(ra) # 800044b4 <__memmove>
    80002860:	00813083          	ld	ra,8(sp)
    80002864:	00013403          	ld	s0,0(sp)
    80002868:	00000513          	li	a0,0
    8000286c:	01010113          	addi	sp,sp,16
    80002870:	00008067          	ret
    80002874:	00003517          	auipc	a0,0x3
    80002878:	8d450513          	addi	a0,a0,-1836 # 80005148 <CONSOLE_STATUS+0x138>
    8000287c:	00001097          	auipc	ra,0x1
    80002880:	930080e7          	jalr	-1744(ra) # 800031ac <panic>

0000000080002884 <either_copyin>:
    80002884:	ff010113          	addi	sp,sp,-16
    80002888:	00813023          	sd	s0,0(sp)
    8000288c:	00113423          	sd	ra,8(sp)
    80002890:	01010413          	addi	s0,sp,16
    80002894:	02059463          	bnez	a1,800028bc <either_copyin+0x38>
    80002898:	00060593          	mv	a1,a2
    8000289c:	0006861b          	sext.w	a2,a3
    800028a0:	00002097          	auipc	ra,0x2
    800028a4:	c14080e7          	jalr	-1004(ra) # 800044b4 <__memmove>
    800028a8:	00813083          	ld	ra,8(sp)
    800028ac:	00013403          	ld	s0,0(sp)
    800028b0:	00000513          	li	a0,0
    800028b4:	01010113          	addi	sp,sp,16
    800028b8:	00008067          	ret
    800028bc:	00003517          	auipc	a0,0x3
    800028c0:	8b450513          	addi	a0,a0,-1868 # 80005170 <CONSOLE_STATUS+0x160>
    800028c4:	00001097          	auipc	ra,0x1
    800028c8:	8e8080e7          	jalr	-1816(ra) # 800031ac <panic>

00000000800028cc <trapinit>:
    800028cc:	ff010113          	addi	sp,sp,-16
    800028d0:	00813423          	sd	s0,8(sp)
    800028d4:	01010413          	addi	s0,sp,16
    800028d8:	00813403          	ld	s0,8(sp)
    800028dc:	00003597          	auipc	a1,0x3
    800028e0:	8bc58593          	addi	a1,a1,-1860 # 80005198 <CONSOLE_STATUS+0x188>
    800028e4:	00004517          	auipc	a0,0x4
    800028e8:	32c50513          	addi	a0,a0,812 # 80006c10 <tickslock>
    800028ec:	01010113          	addi	sp,sp,16
    800028f0:	00001317          	auipc	t1,0x1
    800028f4:	5c830067          	jr	1480(t1) # 80003eb8 <initlock>

00000000800028f8 <trapinithart>:
    800028f8:	ff010113          	addi	sp,sp,-16
    800028fc:	00813423          	sd	s0,8(sp)
    80002900:	01010413          	addi	s0,sp,16
    80002904:	00000797          	auipc	a5,0x0
    80002908:	2fc78793          	addi	a5,a5,764 # 80002c00 <kernelvec>
    8000290c:	10579073          	csrw	stvec,a5
    80002910:	00813403          	ld	s0,8(sp)
    80002914:	01010113          	addi	sp,sp,16
    80002918:	00008067          	ret

000000008000291c <usertrap>:
    8000291c:	ff010113          	addi	sp,sp,-16
    80002920:	00813423          	sd	s0,8(sp)
    80002924:	01010413          	addi	s0,sp,16
    80002928:	00813403          	ld	s0,8(sp)
    8000292c:	01010113          	addi	sp,sp,16
    80002930:	00008067          	ret

0000000080002934 <usertrapret>:
    80002934:	ff010113          	addi	sp,sp,-16
    80002938:	00813423          	sd	s0,8(sp)
    8000293c:	01010413          	addi	s0,sp,16
    80002940:	00813403          	ld	s0,8(sp)
    80002944:	01010113          	addi	sp,sp,16
    80002948:	00008067          	ret

000000008000294c <kerneltrap>:
    8000294c:	fe010113          	addi	sp,sp,-32
    80002950:	00813823          	sd	s0,16(sp)
    80002954:	00113c23          	sd	ra,24(sp)
    80002958:	00913423          	sd	s1,8(sp)
    8000295c:	02010413          	addi	s0,sp,32
    80002960:	142025f3          	csrr	a1,scause
    80002964:	100027f3          	csrr	a5,sstatus
    80002968:	0027f793          	andi	a5,a5,2
    8000296c:	10079c63          	bnez	a5,80002a84 <kerneltrap+0x138>
    80002970:	142027f3          	csrr	a5,scause
    80002974:	0207ce63          	bltz	a5,800029b0 <kerneltrap+0x64>
    80002978:	00003517          	auipc	a0,0x3
    8000297c:	86850513          	addi	a0,a0,-1944 # 800051e0 <CONSOLE_STATUS+0x1d0>
    80002980:	00001097          	auipc	ra,0x1
    80002984:	888080e7          	jalr	-1912(ra) # 80003208 <__printf>
    80002988:	141025f3          	csrr	a1,sepc
    8000298c:	14302673          	csrr	a2,stval
    80002990:	00003517          	auipc	a0,0x3
    80002994:	86050513          	addi	a0,a0,-1952 # 800051f0 <CONSOLE_STATUS+0x1e0>
    80002998:	00001097          	auipc	ra,0x1
    8000299c:	870080e7          	jalr	-1936(ra) # 80003208 <__printf>
    800029a0:	00003517          	auipc	a0,0x3
    800029a4:	86850513          	addi	a0,a0,-1944 # 80005208 <CONSOLE_STATUS+0x1f8>
    800029a8:	00001097          	auipc	ra,0x1
    800029ac:	804080e7          	jalr	-2044(ra) # 800031ac <panic>
    800029b0:	0ff7f713          	andi	a4,a5,255
    800029b4:	00900693          	li	a3,9
    800029b8:	04d70063          	beq	a4,a3,800029f8 <kerneltrap+0xac>
    800029bc:	fff00713          	li	a4,-1
    800029c0:	03f71713          	slli	a4,a4,0x3f
    800029c4:	00170713          	addi	a4,a4,1
    800029c8:	fae798e3          	bne	a5,a4,80002978 <kerneltrap+0x2c>
    800029cc:	00000097          	auipc	ra,0x0
    800029d0:	e00080e7          	jalr	-512(ra) # 800027cc <cpuid>
    800029d4:	06050663          	beqz	a0,80002a40 <kerneltrap+0xf4>
    800029d8:	144027f3          	csrr	a5,sip
    800029dc:	ffd7f793          	andi	a5,a5,-3
    800029e0:	14479073          	csrw	sip,a5
    800029e4:	01813083          	ld	ra,24(sp)
    800029e8:	01013403          	ld	s0,16(sp)
    800029ec:	00813483          	ld	s1,8(sp)
    800029f0:	02010113          	addi	sp,sp,32
    800029f4:	00008067          	ret
    800029f8:	00000097          	auipc	ra,0x0
    800029fc:	3cc080e7          	jalr	972(ra) # 80002dc4 <plic_claim>
    80002a00:	00a00793          	li	a5,10
    80002a04:	00050493          	mv	s1,a0
    80002a08:	06f50863          	beq	a0,a5,80002a78 <kerneltrap+0x12c>
    80002a0c:	fc050ce3          	beqz	a0,800029e4 <kerneltrap+0x98>
    80002a10:	00050593          	mv	a1,a0
    80002a14:	00002517          	auipc	a0,0x2
    80002a18:	7ac50513          	addi	a0,a0,1964 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002a1c:	00000097          	auipc	ra,0x0
    80002a20:	7ec080e7          	jalr	2028(ra) # 80003208 <__printf>
    80002a24:	01013403          	ld	s0,16(sp)
    80002a28:	01813083          	ld	ra,24(sp)
    80002a2c:	00048513          	mv	a0,s1
    80002a30:	00813483          	ld	s1,8(sp)
    80002a34:	02010113          	addi	sp,sp,32
    80002a38:	00000317          	auipc	t1,0x0
    80002a3c:	3c430067          	jr	964(t1) # 80002dfc <plic_complete>
    80002a40:	00004517          	auipc	a0,0x4
    80002a44:	1d050513          	addi	a0,a0,464 # 80006c10 <tickslock>
    80002a48:	00001097          	auipc	ra,0x1
    80002a4c:	494080e7          	jalr	1172(ra) # 80003edc <acquire>
    80002a50:	00003717          	auipc	a4,0x3
    80002a54:	07470713          	addi	a4,a4,116 # 80005ac4 <ticks>
    80002a58:	00072783          	lw	a5,0(a4)
    80002a5c:	00004517          	auipc	a0,0x4
    80002a60:	1b450513          	addi	a0,a0,436 # 80006c10 <tickslock>
    80002a64:	0017879b          	addiw	a5,a5,1
    80002a68:	00f72023          	sw	a5,0(a4)
    80002a6c:	00001097          	auipc	ra,0x1
    80002a70:	53c080e7          	jalr	1340(ra) # 80003fa8 <release>
    80002a74:	f65ff06f          	j	800029d8 <kerneltrap+0x8c>
    80002a78:	00001097          	auipc	ra,0x1
    80002a7c:	098080e7          	jalr	152(ra) # 80003b10 <uartintr>
    80002a80:	fa5ff06f          	j	80002a24 <kerneltrap+0xd8>
    80002a84:	00002517          	auipc	a0,0x2
    80002a88:	71c50513          	addi	a0,a0,1820 # 800051a0 <CONSOLE_STATUS+0x190>
    80002a8c:	00000097          	auipc	ra,0x0
    80002a90:	720080e7          	jalr	1824(ra) # 800031ac <panic>

0000000080002a94 <clockintr>:
    80002a94:	fe010113          	addi	sp,sp,-32
    80002a98:	00813823          	sd	s0,16(sp)
    80002a9c:	00913423          	sd	s1,8(sp)
    80002aa0:	00113c23          	sd	ra,24(sp)
    80002aa4:	02010413          	addi	s0,sp,32
    80002aa8:	00004497          	auipc	s1,0x4
    80002aac:	16848493          	addi	s1,s1,360 # 80006c10 <tickslock>
    80002ab0:	00048513          	mv	a0,s1
    80002ab4:	00001097          	auipc	ra,0x1
    80002ab8:	428080e7          	jalr	1064(ra) # 80003edc <acquire>
    80002abc:	00003717          	auipc	a4,0x3
    80002ac0:	00870713          	addi	a4,a4,8 # 80005ac4 <ticks>
    80002ac4:	00072783          	lw	a5,0(a4)
    80002ac8:	01013403          	ld	s0,16(sp)
    80002acc:	01813083          	ld	ra,24(sp)
    80002ad0:	00048513          	mv	a0,s1
    80002ad4:	0017879b          	addiw	a5,a5,1
    80002ad8:	00813483          	ld	s1,8(sp)
    80002adc:	00f72023          	sw	a5,0(a4)
    80002ae0:	02010113          	addi	sp,sp,32
    80002ae4:	00001317          	auipc	t1,0x1
    80002ae8:	4c430067          	jr	1220(t1) # 80003fa8 <release>

0000000080002aec <devintr>:
    80002aec:	142027f3          	csrr	a5,scause
    80002af0:	00000513          	li	a0,0
    80002af4:	0007c463          	bltz	a5,80002afc <devintr+0x10>
    80002af8:	00008067          	ret
    80002afc:	fe010113          	addi	sp,sp,-32
    80002b00:	00813823          	sd	s0,16(sp)
    80002b04:	00113c23          	sd	ra,24(sp)
    80002b08:	00913423          	sd	s1,8(sp)
    80002b0c:	02010413          	addi	s0,sp,32
    80002b10:	0ff7f713          	andi	a4,a5,255
    80002b14:	00900693          	li	a3,9
    80002b18:	04d70c63          	beq	a4,a3,80002b70 <devintr+0x84>
    80002b1c:	fff00713          	li	a4,-1
    80002b20:	03f71713          	slli	a4,a4,0x3f
    80002b24:	00170713          	addi	a4,a4,1
    80002b28:	00e78c63          	beq	a5,a4,80002b40 <devintr+0x54>
    80002b2c:	01813083          	ld	ra,24(sp)
    80002b30:	01013403          	ld	s0,16(sp)
    80002b34:	00813483          	ld	s1,8(sp)
    80002b38:	02010113          	addi	sp,sp,32
    80002b3c:	00008067          	ret
    80002b40:	00000097          	auipc	ra,0x0
    80002b44:	c8c080e7          	jalr	-884(ra) # 800027cc <cpuid>
    80002b48:	06050663          	beqz	a0,80002bb4 <devintr+0xc8>
    80002b4c:	144027f3          	csrr	a5,sip
    80002b50:	ffd7f793          	andi	a5,a5,-3
    80002b54:	14479073          	csrw	sip,a5
    80002b58:	01813083          	ld	ra,24(sp)
    80002b5c:	01013403          	ld	s0,16(sp)
    80002b60:	00813483          	ld	s1,8(sp)
    80002b64:	00200513          	li	a0,2
    80002b68:	02010113          	addi	sp,sp,32
    80002b6c:	00008067          	ret
    80002b70:	00000097          	auipc	ra,0x0
    80002b74:	254080e7          	jalr	596(ra) # 80002dc4 <plic_claim>
    80002b78:	00a00793          	li	a5,10
    80002b7c:	00050493          	mv	s1,a0
    80002b80:	06f50663          	beq	a0,a5,80002bec <devintr+0x100>
    80002b84:	00100513          	li	a0,1
    80002b88:	fa0482e3          	beqz	s1,80002b2c <devintr+0x40>
    80002b8c:	00048593          	mv	a1,s1
    80002b90:	00002517          	auipc	a0,0x2
    80002b94:	63050513          	addi	a0,a0,1584 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002b98:	00000097          	auipc	ra,0x0
    80002b9c:	670080e7          	jalr	1648(ra) # 80003208 <__printf>
    80002ba0:	00048513          	mv	a0,s1
    80002ba4:	00000097          	auipc	ra,0x0
    80002ba8:	258080e7          	jalr	600(ra) # 80002dfc <plic_complete>
    80002bac:	00100513          	li	a0,1
    80002bb0:	f7dff06f          	j	80002b2c <devintr+0x40>
    80002bb4:	00004517          	auipc	a0,0x4
    80002bb8:	05c50513          	addi	a0,a0,92 # 80006c10 <tickslock>
    80002bbc:	00001097          	auipc	ra,0x1
    80002bc0:	320080e7          	jalr	800(ra) # 80003edc <acquire>
    80002bc4:	00003717          	auipc	a4,0x3
    80002bc8:	f0070713          	addi	a4,a4,-256 # 80005ac4 <ticks>
    80002bcc:	00072783          	lw	a5,0(a4)
    80002bd0:	00004517          	auipc	a0,0x4
    80002bd4:	04050513          	addi	a0,a0,64 # 80006c10 <tickslock>
    80002bd8:	0017879b          	addiw	a5,a5,1
    80002bdc:	00f72023          	sw	a5,0(a4)
    80002be0:	00001097          	auipc	ra,0x1
    80002be4:	3c8080e7          	jalr	968(ra) # 80003fa8 <release>
    80002be8:	f65ff06f          	j	80002b4c <devintr+0x60>
    80002bec:	00001097          	auipc	ra,0x1
    80002bf0:	f24080e7          	jalr	-220(ra) # 80003b10 <uartintr>
    80002bf4:	fadff06f          	j	80002ba0 <devintr+0xb4>
	...

0000000080002c00 <kernelvec>:
    80002c00:	f0010113          	addi	sp,sp,-256
    80002c04:	00113023          	sd	ra,0(sp)
    80002c08:	00213423          	sd	sp,8(sp)
    80002c0c:	00313823          	sd	gp,16(sp)
    80002c10:	00413c23          	sd	tp,24(sp)
    80002c14:	02513023          	sd	t0,32(sp)
    80002c18:	02613423          	sd	t1,40(sp)
    80002c1c:	02713823          	sd	t2,48(sp)
    80002c20:	02813c23          	sd	s0,56(sp)
    80002c24:	04913023          	sd	s1,64(sp)
    80002c28:	04a13423          	sd	a0,72(sp)
    80002c2c:	04b13823          	sd	a1,80(sp)
    80002c30:	04c13c23          	sd	a2,88(sp)
    80002c34:	06d13023          	sd	a3,96(sp)
    80002c38:	06e13423          	sd	a4,104(sp)
    80002c3c:	06f13823          	sd	a5,112(sp)
    80002c40:	07013c23          	sd	a6,120(sp)
    80002c44:	09113023          	sd	a7,128(sp)
    80002c48:	09213423          	sd	s2,136(sp)
    80002c4c:	09313823          	sd	s3,144(sp)
    80002c50:	09413c23          	sd	s4,152(sp)
    80002c54:	0b513023          	sd	s5,160(sp)
    80002c58:	0b613423          	sd	s6,168(sp)
    80002c5c:	0b713823          	sd	s7,176(sp)
    80002c60:	0b813c23          	sd	s8,184(sp)
    80002c64:	0d913023          	sd	s9,192(sp)
    80002c68:	0da13423          	sd	s10,200(sp)
    80002c6c:	0db13823          	sd	s11,208(sp)
    80002c70:	0dc13c23          	sd	t3,216(sp)
    80002c74:	0fd13023          	sd	t4,224(sp)
    80002c78:	0fe13423          	sd	t5,232(sp)
    80002c7c:	0ff13823          	sd	t6,240(sp)
    80002c80:	ccdff0ef          	jal	ra,8000294c <kerneltrap>
    80002c84:	00013083          	ld	ra,0(sp)
    80002c88:	00813103          	ld	sp,8(sp)
    80002c8c:	01013183          	ld	gp,16(sp)
    80002c90:	02013283          	ld	t0,32(sp)
    80002c94:	02813303          	ld	t1,40(sp)
    80002c98:	03013383          	ld	t2,48(sp)
    80002c9c:	03813403          	ld	s0,56(sp)
    80002ca0:	04013483          	ld	s1,64(sp)
    80002ca4:	04813503          	ld	a0,72(sp)
    80002ca8:	05013583          	ld	a1,80(sp)
    80002cac:	05813603          	ld	a2,88(sp)
    80002cb0:	06013683          	ld	a3,96(sp)
    80002cb4:	06813703          	ld	a4,104(sp)
    80002cb8:	07013783          	ld	a5,112(sp)
    80002cbc:	07813803          	ld	a6,120(sp)
    80002cc0:	08013883          	ld	a7,128(sp)
    80002cc4:	08813903          	ld	s2,136(sp)
    80002cc8:	09013983          	ld	s3,144(sp)
    80002ccc:	09813a03          	ld	s4,152(sp)
    80002cd0:	0a013a83          	ld	s5,160(sp)
    80002cd4:	0a813b03          	ld	s6,168(sp)
    80002cd8:	0b013b83          	ld	s7,176(sp)
    80002cdc:	0b813c03          	ld	s8,184(sp)
    80002ce0:	0c013c83          	ld	s9,192(sp)
    80002ce4:	0c813d03          	ld	s10,200(sp)
    80002ce8:	0d013d83          	ld	s11,208(sp)
    80002cec:	0d813e03          	ld	t3,216(sp)
    80002cf0:	0e013e83          	ld	t4,224(sp)
    80002cf4:	0e813f03          	ld	t5,232(sp)
    80002cf8:	0f013f83          	ld	t6,240(sp)
    80002cfc:	10010113          	addi	sp,sp,256
    80002d00:	10200073          	sret
    80002d04:	00000013          	nop
    80002d08:	00000013          	nop
    80002d0c:	00000013          	nop

0000000080002d10 <timervec>:
    80002d10:	34051573          	csrrw	a0,mscratch,a0
    80002d14:	00b53023          	sd	a1,0(a0)
    80002d18:	00c53423          	sd	a2,8(a0)
    80002d1c:	00d53823          	sd	a3,16(a0)
    80002d20:	01853583          	ld	a1,24(a0)
    80002d24:	02053603          	ld	a2,32(a0)
    80002d28:	0005b683          	ld	a3,0(a1)
    80002d2c:	00c686b3          	add	a3,a3,a2
    80002d30:	00d5b023          	sd	a3,0(a1)
    80002d34:	00200593          	li	a1,2
    80002d38:	14459073          	csrw	sip,a1
    80002d3c:	01053683          	ld	a3,16(a0)
    80002d40:	00853603          	ld	a2,8(a0)
    80002d44:	00053583          	ld	a1,0(a0)
    80002d48:	34051573          	csrrw	a0,mscratch,a0
    80002d4c:	30200073          	mret

0000000080002d50 <plicinit>:
    80002d50:	ff010113          	addi	sp,sp,-16
    80002d54:	00813423          	sd	s0,8(sp)
    80002d58:	01010413          	addi	s0,sp,16
    80002d5c:	00813403          	ld	s0,8(sp)
    80002d60:	0c0007b7          	lui	a5,0xc000
    80002d64:	00100713          	li	a4,1
    80002d68:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80002d6c:	00e7a223          	sw	a4,4(a5)
    80002d70:	01010113          	addi	sp,sp,16
    80002d74:	00008067          	ret

0000000080002d78 <plicinithart>:
    80002d78:	ff010113          	addi	sp,sp,-16
    80002d7c:	00813023          	sd	s0,0(sp)
    80002d80:	00113423          	sd	ra,8(sp)
    80002d84:	01010413          	addi	s0,sp,16
    80002d88:	00000097          	auipc	ra,0x0
    80002d8c:	a44080e7          	jalr	-1468(ra) # 800027cc <cpuid>
    80002d90:	0085171b          	slliw	a4,a0,0x8
    80002d94:	0c0027b7          	lui	a5,0xc002
    80002d98:	00e787b3          	add	a5,a5,a4
    80002d9c:	40200713          	li	a4,1026
    80002da0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80002da4:	00813083          	ld	ra,8(sp)
    80002da8:	00013403          	ld	s0,0(sp)
    80002dac:	00d5151b          	slliw	a0,a0,0xd
    80002db0:	0c2017b7          	lui	a5,0xc201
    80002db4:	00a78533          	add	a0,a5,a0
    80002db8:	00052023          	sw	zero,0(a0)
    80002dbc:	01010113          	addi	sp,sp,16
    80002dc0:	00008067          	ret

0000000080002dc4 <plic_claim>:
    80002dc4:	ff010113          	addi	sp,sp,-16
    80002dc8:	00813023          	sd	s0,0(sp)
    80002dcc:	00113423          	sd	ra,8(sp)
    80002dd0:	01010413          	addi	s0,sp,16
    80002dd4:	00000097          	auipc	ra,0x0
    80002dd8:	9f8080e7          	jalr	-1544(ra) # 800027cc <cpuid>
    80002ddc:	00813083          	ld	ra,8(sp)
    80002de0:	00013403          	ld	s0,0(sp)
    80002de4:	00d5151b          	slliw	a0,a0,0xd
    80002de8:	0c2017b7          	lui	a5,0xc201
    80002dec:	00a78533          	add	a0,a5,a0
    80002df0:	00452503          	lw	a0,4(a0)
    80002df4:	01010113          	addi	sp,sp,16
    80002df8:	00008067          	ret

0000000080002dfc <plic_complete>:
    80002dfc:	fe010113          	addi	sp,sp,-32
    80002e00:	00813823          	sd	s0,16(sp)
    80002e04:	00913423          	sd	s1,8(sp)
    80002e08:	00113c23          	sd	ra,24(sp)
    80002e0c:	02010413          	addi	s0,sp,32
    80002e10:	00050493          	mv	s1,a0
    80002e14:	00000097          	auipc	ra,0x0
    80002e18:	9b8080e7          	jalr	-1608(ra) # 800027cc <cpuid>
    80002e1c:	01813083          	ld	ra,24(sp)
    80002e20:	01013403          	ld	s0,16(sp)
    80002e24:	00d5179b          	slliw	a5,a0,0xd
    80002e28:	0c201737          	lui	a4,0xc201
    80002e2c:	00f707b3          	add	a5,a4,a5
    80002e30:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002e34:	00813483          	ld	s1,8(sp)
    80002e38:	02010113          	addi	sp,sp,32
    80002e3c:	00008067          	ret

0000000080002e40 <consolewrite>:
    80002e40:	fb010113          	addi	sp,sp,-80
    80002e44:	04813023          	sd	s0,64(sp)
    80002e48:	04113423          	sd	ra,72(sp)
    80002e4c:	02913c23          	sd	s1,56(sp)
    80002e50:	03213823          	sd	s2,48(sp)
    80002e54:	03313423          	sd	s3,40(sp)
    80002e58:	03413023          	sd	s4,32(sp)
    80002e5c:	01513c23          	sd	s5,24(sp)
    80002e60:	05010413          	addi	s0,sp,80
    80002e64:	06c05c63          	blez	a2,80002edc <consolewrite+0x9c>
    80002e68:	00060993          	mv	s3,a2
    80002e6c:	00050a13          	mv	s4,a0
    80002e70:	00058493          	mv	s1,a1
    80002e74:	00000913          	li	s2,0
    80002e78:	fff00a93          	li	s5,-1
    80002e7c:	01c0006f          	j	80002e98 <consolewrite+0x58>
    80002e80:	fbf44503          	lbu	a0,-65(s0)
    80002e84:	0019091b          	addiw	s2,s2,1
    80002e88:	00148493          	addi	s1,s1,1
    80002e8c:	00001097          	auipc	ra,0x1
    80002e90:	a9c080e7          	jalr	-1380(ra) # 80003928 <uartputc>
    80002e94:	03298063          	beq	s3,s2,80002eb4 <consolewrite+0x74>
    80002e98:	00048613          	mv	a2,s1
    80002e9c:	00100693          	li	a3,1
    80002ea0:	000a0593          	mv	a1,s4
    80002ea4:	fbf40513          	addi	a0,s0,-65
    80002ea8:	00000097          	auipc	ra,0x0
    80002eac:	9dc080e7          	jalr	-1572(ra) # 80002884 <either_copyin>
    80002eb0:	fd5518e3          	bne	a0,s5,80002e80 <consolewrite+0x40>
    80002eb4:	04813083          	ld	ra,72(sp)
    80002eb8:	04013403          	ld	s0,64(sp)
    80002ebc:	03813483          	ld	s1,56(sp)
    80002ec0:	02813983          	ld	s3,40(sp)
    80002ec4:	02013a03          	ld	s4,32(sp)
    80002ec8:	01813a83          	ld	s5,24(sp)
    80002ecc:	00090513          	mv	a0,s2
    80002ed0:	03013903          	ld	s2,48(sp)
    80002ed4:	05010113          	addi	sp,sp,80
    80002ed8:	00008067          	ret
    80002edc:	00000913          	li	s2,0
    80002ee0:	fd5ff06f          	j	80002eb4 <consolewrite+0x74>

0000000080002ee4 <consoleread>:
    80002ee4:	f9010113          	addi	sp,sp,-112
    80002ee8:	06813023          	sd	s0,96(sp)
    80002eec:	04913c23          	sd	s1,88(sp)
    80002ef0:	05213823          	sd	s2,80(sp)
    80002ef4:	05313423          	sd	s3,72(sp)
    80002ef8:	05413023          	sd	s4,64(sp)
    80002efc:	03513c23          	sd	s5,56(sp)
    80002f00:	03613823          	sd	s6,48(sp)
    80002f04:	03713423          	sd	s7,40(sp)
    80002f08:	03813023          	sd	s8,32(sp)
    80002f0c:	06113423          	sd	ra,104(sp)
    80002f10:	01913c23          	sd	s9,24(sp)
    80002f14:	07010413          	addi	s0,sp,112
    80002f18:	00060b93          	mv	s7,a2
    80002f1c:	00050913          	mv	s2,a0
    80002f20:	00058c13          	mv	s8,a1
    80002f24:	00060b1b          	sext.w	s6,a2
    80002f28:	00004497          	auipc	s1,0x4
    80002f2c:	d0048493          	addi	s1,s1,-768 # 80006c28 <cons>
    80002f30:	00400993          	li	s3,4
    80002f34:	fff00a13          	li	s4,-1
    80002f38:	00a00a93          	li	s5,10
    80002f3c:	05705e63          	blez	s7,80002f98 <consoleread+0xb4>
    80002f40:	09c4a703          	lw	a4,156(s1)
    80002f44:	0984a783          	lw	a5,152(s1)
    80002f48:	0007071b          	sext.w	a4,a4
    80002f4c:	08e78463          	beq	a5,a4,80002fd4 <consoleread+0xf0>
    80002f50:	07f7f713          	andi	a4,a5,127
    80002f54:	00e48733          	add	a4,s1,a4
    80002f58:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80002f5c:	0017869b          	addiw	a3,a5,1
    80002f60:	08d4ac23          	sw	a3,152(s1)
    80002f64:	00070c9b          	sext.w	s9,a4
    80002f68:	0b370663          	beq	a4,s3,80003014 <consoleread+0x130>
    80002f6c:	00100693          	li	a3,1
    80002f70:	f9f40613          	addi	a2,s0,-97
    80002f74:	000c0593          	mv	a1,s8
    80002f78:	00090513          	mv	a0,s2
    80002f7c:	f8e40fa3          	sb	a4,-97(s0)
    80002f80:	00000097          	auipc	ra,0x0
    80002f84:	8b8080e7          	jalr	-1864(ra) # 80002838 <either_copyout>
    80002f88:	01450863          	beq	a0,s4,80002f98 <consoleread+0xb4>
    80002f8c:	001c0c13          	addi	s8,s8,1
    80002f90:	fffb8b9b          	addiw	s7,s7,-1
    80002f94:	fb5c94e3          	bne	s9,s5,80002f3c <consoleread+0x58>
    80002f98:	000b851b          	sext.w	a0,s7
    80002f9c:	06813083          	ld	ra,104(sp)
    80002fa0:	06013403          	ld	s0,96(sp)
    80002fa4:	05813483          	ld	s1,88(sp)
    80002fa8:	05013903          	ld	s2,80(sp)
    80002fac:	04813983          	ld	s3,72(sp)
    80002fb0:	04013a03          	ld	s4,64(sp)
    80002fb4:	03813a83          	ld	s5,56(sp)
    80002fb8:	02813b83          	ld	s7,40(sp)
    80002fbc:	02013c03          	ld	s8,32(sp)
    80002fc0:	01813c83          	ld	s9,24(sp)
    80002fc4:	40ab053b          	subw	a0,s6,a0
    80002fc8:	03013b03          	ld	s6,48(sp)
    80002fcc:	07010113          	addi	sp,sp,112
    80002fd0:	00008067          	ret
    80002fd4:	00001097          	auipc	ra,0x1
    80002fd8:	1d8080e7          	jalr	472(ra) # 800041ac <push_on>
    80002fdc:	0984a703          	lw	a4,152(s1)
    80002fe0:	09c4a783          	lw	a5,156(s1)
    80002fe4:	0007879b          	sext.w	a5,a5
    80002fe8:	fef70ce3          	beq	a4,a5,80002fe0 <consoleread+0xfc>
    80002fec:	00001097          	auipc	ra,0x1
    80002ff0:	234080e7          	jalr	564(ra) # 80004220 <pop_on>
    80002ff4:	0984a783          	lw	a5,152(s1)
    80002ff8:	07f7f713          	andi	a4,a5,127
    80002ffc:	00e48733          	add	a4,s1,a4
    80003000:	01874703          	lbu	a4,24(a4)
    80003004:	0017869b          	addiw	a3,a5,1
    80003008:	08d4ac23          	sw	a3,152(s1)
    8000300c:	00070c9b          	sext.w	s9,a4
    80003010:	f5371ee3          	bne	a4,s3,80002f6c <consoleread+0x88>
    80003014:	000b851b          	sext.w	a0,s7
    80003018:	f96bf2e3          	bgeu	s7,s6,80002f9c <consoleread+0xb8>
    8000301c:	08f4ac23          	sw	a5,152(s1)
    80003020:	f7dff06f          	j	80002f9c <consoleread+0xb8>

0000000080003024 <consputc>:
    80003024:	10000793          	li	a5,256
    80003028:	00f50663          	beq	a0,a5,80003034 <consputc+0x10>
    8000302c:	00001317          	auipc	t1,0x1
    80003030:	9f430067          	jr	-1548(t1) # 80003a20 <uartputc_sync>
    80003034:	ff010113          	addi	sp,sp,-16
    80003038:	00113423          	sd	ra,8(sp)
    8000303c:	00813023          	sd	s0,0(sp)
    80003040:	01010413          	addi	s0,sp,16
    80003044:	00800513          	li	a0,8
    80003048:	00001097          	auipc	ra,0x1
    8000304c:	9d8080e7          	jalr	-1576(ra) # 80003a20 <uartputc_sync>
    80003050:	02000513          	li	a0,32
    80003054:	00001097          	auipc	ra,0x1
    80003058:	9cc080e7          	jalr	-1588(ra) # 80003a20 <uartputc_sync>
    8000305c:	00013403          	ld	s0,0(sp)
    80003060:	00813083          	ld	ra,8(sp)
    80003064:	00800513          	li	a0,8
    80003068:	01010113          	addi	sp,sp,16
    8000306c:	00001317          	auipc	t1,0x1
    80003070:	9b430067          	jr	-1612(t1) # 80003a20 <uartputc_sync>

0000000080003074 <consoleintr>:
    80003074:	fe010113          	addi	sp,sp,-32
    80003078:	00813823          	sd	s0,16(sp)
    8000307c:	00913423          	sd	s1,8(sp)
    80003080:	01213023          	sd	s2,0(sp)
    80003084:	00113c23          	sd	ra,24(sp)
    80003088:	02010413          	addi	s0,sp,32
    8000308c:	00004917          	auipc	s2,0x4
    80003090:	b9c90913          	addi	s2,s2,-1124 # 80006c28 <cons>
    80003094:	00050493          	mv	s1,a0
    80003098:	00090513          	mv	a0,s2
    8000309c:	00001097          	auipc	ra,0x1
    800030a0:	e40080e7          	jalr	-448(ra) # 80003edc <acquire>
    800030a4:	02048c63          	beqz	s1,800030dc <consoleintr+0x68>
    800030a8:	0a092783          	lw	a5,160(s2)
    800030ac:	09892703          	lw	a4,152(s2)
    800030b0:	07f00693          	li	a3,127
    800030b4:	40e7873b          	subw	a4,a5,a4
    800030b8:	02e6e263          	bltu	a3,a4,800030dc <consoleintr+0x68>
    800030bc:	00d00713          	li	a4,13
    800030c0:	04e48063          	beq	s1,a4,80003100 <consoleintr+0x8c>
    800030c4:	07f7f713          	andi	a4,a5,127
    800030c8:	00e90733          	add	a4,s2,a4
    800030cc:	0017879b          	addiw	a5,a5,1
    800030d0:	0af92023          	sw	a5,160(s2)
    800030d4:	00970c23          	sb	s1,24(a4)
    800030d8:	08f92e23          	sw	a5,156(s2)
    800030dc:	01013403          	ld	s0,16(sp)
    800030e0:	01813083          	ld	ra,24(sp)
    800030e4:	00813483          	ld	s1,8(sp)
    800030e8:	00013903          	ld	s2,0(sp)
    800030ec:	00004517          	auipc	a0,0x4
    800030f0:	b3c50513          	addi	a0,a0,-1220 # 80006c28 <cons>
    800030f4:	02010113          	addi	sp,sp,32
    800030f8:	00001317          	auipc	t1,0x1
    800030fc:	eb030067          	jr	-336(t1) # 80003fa8 <release>
    80003100:	00a00493          	li	s1,10
    80003104:	fc1ff06f          	j	800030c4 <consoleintr+0x50>

0000000080003108 <consoleinit>:
    80003108:	fe010113          	addi	sp,sp,-32
    8000310c:	00113c23          	sd	ra,24(sp)
    80003110:	00813823          	sd	s0,16(sp)
    80003114:	00913423          	sd	s1,8(sp)
    80003118:	02010413          	addi	s0,sp,32
    8000311c:	00004497          	auipc	s1,0x4
    80003120:	b0c48493          	addi	s1,s1,-1268 # 80006c28 <cons>
    80003124:	00048513          	mv	a0,s1
    80003128:	00002597          	auipc	a1,0x2
    8000312c:	0f058593          	addi	a1,a1,240 # 80005218 <CONSOLE_STATUS+0x208>
    80003130:	00001097          	auipc	ra,0x1
    80003134:	d88080e7          	jalr	-632(ra) # 80003eb8 <initlock>
    80003138:	00000097          	auipc	ra,0x0
    8000313c:	7ac080e7          	jalr	1964(ra) # 800038e4 <uartinit>
    80003140:	01813083          	ld	ra,24(sp)
    80003144:	01013403          	ld	s0,16(sp)
    80003148:	00000797          	auipc	a5,0x0
    8000314c:	d9c78793          	addi	a5,a5,-612 # 80002ee4 <consoleread>
    80003150:	0af4bc23          	sd	a5,184(s1)
    80003154:	00000797          	auipc	a5,0x0
    80003158:	cec78793          	addi	a5,a5,-788 # 80002e40 <consolewrite>
    8000315c:	0cf4b023          	sd	a5,192(s1)
    80003160:	00813483          	ld	s1,8(sp)
    80003164:	02010113          	addi	sp,sp,32
    80003168:	00008067          	ret

000000008000316c <console_read>:
    8000316c:	ff010113          	addi	sp,sp,-16
    80003170:	00813423          	sd	s0,8(sp)
    80003174:	01010413          	addi	s0,sp,16
    80003178:	00813403          	ld	s0,8(sp)
    8000317c:	00004317          	auipc	t1,0x4
    80003180:	b6433303          	ld	t1,-1180(t1) # 80006ce0 <devsw+0x10>
    80003184:	01010113          	addi	sp,sp,16
    80003188:	00030067          	jr	t1

000000008000318c <console_write>:
    8000318c:	ff010113          	addi	sp,sp,-16
    80003190:	00813423          	sd	s0,8(sp)
    80003194:	01010413          	addi	s0,sp,16
    80003198:	00813403          	ld	s0,8(sp)
    8000319c:	00004317          	auipc	t1,0x4
    800031a0:	b4c33303          	ld	t1,-1204(t1) # 80006ce8 <devsw+0x18>
    800031a4:	01010113          	addi	sp,sp,16
    800031a8:	00030067          	jr	t1

00000000800031ac <panic>:
    800031ac:	fe010113          	addi	sp,sp,-32
    800031b0:	00113c23          	sd	ra,24(sp)
    800031b4:	00813823          	sd	s0,16(sp)
    800031b8:	00913423          	sd	s1,8(sp)
    800031bc:	02010413          	addi	s0,sp,32
    800031c0:	00050493          	mv	s1,a0
    800031c4:	00002517          	auipc	a0,0x2
    800031c8:	05c50513          	addi	a0,a0,92 # 80005220 <CONSOLE_STATUS+0x210>
    800031cc:	00004797          	auipc	a5,0x4
    800031d0:	ba07ae23          	sw	zero,-1092(a5) # 80006d88 <pr+0x18>
    800031d4:	00000097          	auipc	ra,0x0
    800031d8:	034080e7          	jalr	52(ra) # 80003208 <__printf>
    800031dc:	00048513          	mv	a0,s1
    800031e0:	00000097          	auipc	ra,0x0
    800031e4:	028080e7          	jalr	40(ra) # 80003208 <__printf>
    800031e8:	00002517          	auipc	a0,0x2
    800031ec:	01850513          	addi	a0,a0,24 # 80005200 <CONSOLE_STATUS+0x1f0>
    800031f0:	00000097          	auipc	ra,0x0
    800031f4:	018080e7          	jalr	24(ra) # 80003208 <__printf>
    800031f8:	00100793          	li	a5,1
    800031fc:	00003717          	auipc	a4,0x3
    80003200:	8cf72623          	sw	a5,-1844(a4) # 80005ac8 <panicked>
    80003204:	0000006f          	j	80003204 <panic+0x58>

0000000080003208 <__printf>:
    80003208:	f3010113          	addi	sp,sp,-208
    8000320c:	08813023          	sd	s0,128(sp)
    80003210:	07313423          	sd	s3,104(sp)
    80003214:	09010413          	addi	s0,sp,144
    80003218:	05813023          	sd	s8,64(sp)
    8000321c:	08113423          	sd	ra,136(sp)
    80003220:	06913c23          	sd	s1,120(sp)
    80003224:	07213823          	sd	s2,112(sp)
    80003228:	07413023          	sd	s4,96(sp)
    8000322c:	05513c23          	sd	s5,88(sp)
    80003230:	05613823          	sd	s6,80(sp)
    80003234:	05713423          	sd	s7,72(sp)
    80003238:	03913c23          	sd	s9,56(sp)
    8000323c:	03a13823          	sd	s10,48(sp)
    80003240:	03b13423          	sd	s11,40(sp)
    80003244:	00004317          	auipc	t1,0x4
    80003248:	b2c30313          	addi	t1,t1,-1236 # 80006d70 <pr>
    8000324c:	01832c03          	lw	s8,24(t1)
    80003250:	00b43423          	sd	a1,8(s0)
    80003254:	00c43823          	sd	a2,16(s0)
    80003258:	00d43c23          	sd	a3,24(s0)
    8000325c:	02e43023          	sd	a4,32(s0)
    80003260:	02f43423          	sd	a5,40(s0)
    80003264:	03043823          	sd	a6,48(s0)
    80003268:	03143c23          	sd	a7,56(s0)
    8000326c:	00050993          	mv	s3,a0
    80003270:	4a0c1663          	bnez	s8,8000371c <__printf+0x514>
    80003274:	60098c63          	beqz	s3,8000388c <__printf+0x684>
    80003278:	0009c503          	lbu	a0,0(s3)
    8000327c:	00840793          	addi	a5,s0,8
    80003280:	f6f43c23          	sd	a5,-136(s0)
    80003284:	00000493          	li	s1,0
    80003288:	22050063          	beqz	a0,800034a8 <__printf+0x2a0>
    8000328c:	00002a37          	lui	s4,0x2
    80003290:	00018ab7          	lui	s5,0x18
    80003294:	000f4b37          	lui	s6,0xf4
    80003298:	00989bb7          	lui	s7,0x989
    8000329c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800032a0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800032a4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800032a8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800032ac:	00148c9b          	addiw	s9,s1,1
    800032b0:	02500793          	li	a5,37
    800032b4:	01998933          	add	s2,s3,s9
    800032b8:	38f51263          	bne	a0,a5,8000363c <__printf+0x434>
    800032bc:	00094783          	lbu	a5,0(s2)
    800032c0:	00078c9b          	sext.w	s9,a5
    800032c4:	1e078263          	beqz	a5,800034a8 <__printf+0x2a0>
    800032c8:	0024849b          	addiw	s1,s1,2
    800032cc:	07000713          	li	a4,112
    800032d0:	00998933          	add	s2,s3,s1
    800032d4:	38e78a63          	beq	a5,a4,80003668 <__printf+0x460>
    800032d8:	20f76863          	bltu	a4,a5,800034e8 <__printf+0x2e0>
    800032dc:	42a78863          	beq	a5,a0,8000370c <__printf+0x504>
    800032e0:	06400713          	li	a4,100
    800032e4:	40e79663          	bne	a5,a4,800036f0 <__printf+0x4e8>
    800032e8:	f7843783          	ld	a5,-136(s0)
    800032ec:	0007a603          	lw	a2,0(a5)
    800032f0:	00878793          	addi	a5,a5,8
    800032f4:	f6f43c23          	sd	a5,-136(s0)
    800032f8:	42064a63          	bltz	a2,8000372c <__printf+0x524>
    800032fc:	00a00713          	li	a4,10
    80003300:	02e677bb          	remuw	a5,a2,a4
    80003304:	00002d97          	auipc	s11,0x2
    80003308:	f44d8d93          	addi	s11,s11,-188 # 80005248 <digits>
    8000330c:	00900593          	li	a1,9
    80003310:	0006051b          	sext.w	a0,a2
    80003314:	00000c93          	li	s9,0
    80003318:	02079793          	slli	a5,a5,0x20
    8000331c:	0207d793          	srli	a5,a5,0x20
    80003320:	00fd87b3          	add	a5,s11,a5
    80003324:	0007c783          	lbu	a5,0(a5)
    80003328:	02e656bb          	divuw	a3,a2,a4
    8000332c:	f8f40023          	sb	a5,-128(s0)
    80003330:	14c5d863          	bge	a1,a2,80003480 <__printf+0x278>
    80003334:	06300593          	li	a1,99
    80003338:	00100c93          	li	s9,1
    8000333c:	02e6f7bb          	remuw	a5,a3,a4
    80003340:	02079793          	slli	a5,a5,0x20
    80003344:	0207d793          	srli	a5,a5,0x20
    80003348:	00fd87b3          	add	a5,s11,a5
    8000334c:	0007c783          	lbu	a5,0(a5)
    80003350:	02e6d73b          	divuw	a4,a3,a4
    80003354:	f8f400a3          	sb	a5,-127(s0)
    80003358:	12a5f463          	bgeu	a1,a0,80003480 <__printf+0x278>
    8000335c:	00a00693          	li	a3,10
    80003360:	00900593          	li	a1,9
    80003364:	02d777bb          	remuw	a5,a4,a3
    80003368:	02079793          	slli	a5,a5,0x20
    8000336c:	0207d793          	srli	a5,a5,0x20
    80003370:	00fd87b3          	add	a5,s11,a5
    80003374:	0007c503          	lbu	a0,0(a5)
    80003378:	02d757bb          	divuw	a5,a4,a3
    8000337c:	f8a40123          	sb	a0,-126(s0)
    80003380:	48e5f263          	bgeu	a1,a4,80003804 <__printf+0x5fc>
    80003384:	06300513          	li	a0,99
    80003388:	02d7f5bb          	remuw	a1,a5,a3
    8000338c:	02059593          	slli	a1,a1,0x20
    80003390:	0205d593          	srli	a1,a1,0x20
    80003394:	00bd85b3          	add	a1,s11,a1
    80003398:	0005c583          	lbu	a1,0(a1)
    8000339c:	02d7d7bb          	divuw	a5,a5,a3
    800033a0:	f8b401a3          	sb	a1,-125(s0)
    800033a4:	48e57263          	bgeu	a0,a4,80003828 <__printf+0x620>
    800033a8:	3e700513          	li	a0,999
    800033ac:	02d7f5bb          	remuw	a1,a5,a3
    800033b0:	02059593          	slli	a1,a1,0x20
    800033b4:	0205d593          	srli	a1,a1,0x20
    800033b8:	00bd85b3          	add	a1,s11,a1
    800033bc:	0005c583          	lbu	a1,0(a1)
    800033c0:	02d7d7bb          	divuw	a5,a5,a3
    800033c4:	f8b40223          	sb	a1,-124(s0)
    800033c8:	46e57663          	bgeu	a0,a4,80003834 <__printf+0x62c>
    800033cc:	02d7f5bb          	remuw	a1,a5,a3
    800033d0:	02059593          	slli	a1,a1,0x20
    800033d4:	0205d593          	srli	a1,a1,0x20
    800033d8:	00bd85b3          	add	a1,s11,a1
    800033dc:	0005c583          	lbu	a1,0(a1)
    800033e0:	02d7d7bb          	divuw	a5,a5,a3
    800033e4:	f8b402a3          	sb	a1,-123(s0)
    800033e8:	46ea7863          	bgeu	s4,a4,80003858 <__printf+0x650>
    800033ec:	02d7f5bb          	remuw	a1,a5,a3
    800033f0:	02059593          	slli	a1,a1,0x20
    800033f4:	0205d593          	srli	a1,a1,0x20
    800033f8:	00bd85b3          	add	a1,s11,a1
    800033fc:	0005c583          	lbu	a1,0(a1)
    80003400:	02d7d7bb          	divuw	a5,a5,a3
    80003404:	f8b40323          	sb	a1,-122(s0)
    80003408:	3eeaf863          	bgeu	s5,a4,800037f8 <__printf+0x5f0>
    8000340c:	02d7f5bb          	remuw	a1,a5,a3
    80003410:	02059593          	slli	a1,a1,0x20
    80003414:	0205d593          	srli	a1,a1,0x20
    80003418:	00bd85b3          	add	a1,s11,a1
    8000341c:	0005c583          	lbu	a1,0(a1)
    80003420:	02d7d7bb          	divuw	a5,a5,a3
    80003424:	f8b403a3          	sb	a1,-121(s0)
    80003428:	42eb7e63          	bgeu	s6,a4,80003864 <__printf+0x65c>
    8000342c:	02d7f5bb          	remuw	a1,a5,a3
    80003430:	02059593          	slli	a1,a1,0x20
    80003434:	0205d593          	srli	a1,a1,0x20
    80003438:	00bd85b3          	add	a1,s11,a1
    8000343c:	0005c583          	lbu	a1,0(a1)
    80003440:	02d7d7bb          	divuw	a5,a5,a3
    80003444:	f8b40423          	sb	a1,-120(s0)
    80003448:	42ebfc63          	bgeu	s7,a4,80003880 <__printf+0x678>
    8000344c:	02079793          	slli	a5,a5,0x20
    80003450:	0207d793          	srli	a5,a5,0x20
    80003454:	00fd8db3          	add	s11,s11,a5
    80003458:	000dc703          	lbu	a4,0(s11)
    8000345c:	00a00793          	li	a5,10
    80003460:	00900c93          	li	s9,9
    80003464:	f8e404a3          	sb	a4,-119(s0)
    80003468:	00065c63          	bgez	a2,80003480 <__printf+0x278>
    8000346c:	f9040713          	addi	a4,s0,-112
    80003470:	00f70733          	add	a4,a4,a5
    80003474:	02d00693          	li	a3,45
    80003478:	fed70823          	sb	a3,-16(a4)
    8000347c:	00078c93          	mv	s9,a5
    80003480:	f8040793          	addi	a5,s0,-128
    80003484:	01978cb3          	add	s9,a5,s9
    80003488:	f7f40d13          	addi	s10,s0,-129
    8000348c:	000cc503          	lbu	a0,0(s9)
    80003490:	fffc8c93          	addi	s9,s9,-1
    80003494:	00000097          	auipc	ra,0x0
    80003498:	b90080e7          	jalr	-1136(ra) # 80003024 <consputc>
    8000349c:	ffac98e3          	bne	s9,s10,8000348c <__printf+0x284>
    800034a0:	00094503          	lbu	a0,0(s2)
    800034a4:	e00514e3          	bnez	a0,800032ac <__printf+0xa4>
    800034a8:	1a0c1663          	bnez	s8,80003654 <__printf+0x44c>
    800034ac:	08813083          	ld	ra,136(sp)
    800034b0:	08013403          	ld	s0,128(sp)
    800034b4:	07813483          	ld	s1,120(sp)
    800034b8:	07013903          	ld	s2,112(sp)
    800034bc:	06813983          	ld	s3,104(sp)
    800034c0:	06013a03          	ld	s4,96(sp)
    800034c4:	05813a83          	ld	s5,88(sp)
    800034c8:	05013b03          	ld	s6,80(sp)
    800034cc:	04813b83          	ld	s7,72(sp)
    800034d0:	04013c03          	ld	s8,64(sp)
    800034d4:	03813c83          	ld	s9,56(sp)
    800034d8:	03013d03          	ld	s10,48(sp)
    800034dc:	02813d83          	ld	s11,40(sp)
    800034e0:	0d010113          	addi	sp,sp,208
    800034e4:	00008067          	ret
    800034e8:	07300713          	li	a4,115
    800034ec:	1ce78a63          	beq	a5,a4,800036c0 <__printf+0x4b8>
    800034f0:	07800713          	li	a4,120
    800034f4:	1ee79e63          	bne	a5,a4,800036f0 <__printf+0x4e8>
    800034f8:	f7843783          	ld	a5,-136(s0)
    800034fc:	0007a703          	lw	a4,0(a5)
    80003500:	00878793          	addi	a5,a5,8
    80003504:	f6f43c23          	sd	a5,-136(s0)
    80003508:	28074263          	bltz	a4,8000378c <__printf+0x584>
    8000350c:	00002d97          	auipc	s11,0x2
    80003510:	d3cd8d93          	addi	s11,s11,-708 # 80005248 <digits>
    80003514:	00f77793          	andi	a5,a4,15
    80003518:	00fd87b3          	add	a5,s11,a5
    8000351c:	0007c683          	lbu	a3,0(a5)
    80003520:	00f00613          	li	a2,15
    80003524:	0007079b          	sext.w	a5,a4
    80003528:	f8d40023          	sb	a3,-128(s0)
    8000352c:	0047559b          	srliw	a1,a4,0x4
    80003530:	0047569b          	srliw	a3,a4,0x4
    80003534:	00000c93          	li	s9,0
    80003538:	0ee65063          	bge	a2,a4,80003618 <__printf+0x410>
    8000353c:	00f6f693          	andi	a3,a3,15
    80003540:	00dd86b3          	add	a3,s11,a3
    80003544:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80003548:	0087d79b          	srliw	a5,a5,0x8
    8000354c:	00100c93          	li	s9,1
    80003550:	f8d400a3          	sb	a3,-127(s0)
    80003554:	0cb67263          	bgeu	a2,a1,80003618 <__printf+0x410>
    80003558:	00f7f693          	andi	a3,a5,15
    8000355c:	00dd86b3          	add	a3,s11,a3
    80003560:	0006c583          	lbu	a1,0(a3)
    80003564:	00f00613          	li	a2,15
    80003568:	0047d69b          	srliw	a3,a5,0x4
    8000356c:	f8b40123          	sb	a1,-126(s0)
    80003570:	0047d593          	srli	a1,a5,0x4
    80003574:	28f67e63          	bgeu	a2,a5,80003810 <__printf+0x608>
    80003578:	00f6f693          	andi	a3,a3,15
    8000357c:	00dd86b3          	add	a3,s11,a3
    80003580:	0006c503          	lbu	a0,0(a3)
    80003584:	0087d813          	srli	a6,a5,0x8
    80003588:	0087d69b          	srliw	a3,a5,0x8
    8000358c:	f8a401a3          	sb	a0,-125(s0)
    80003590:	28b67663          	bgeu	a2,a1,8000381c <__printf+0x614>
    80003594:	00f6f693          	andi	a3,a3,15
    80003598:	00dd86b3          	add	a3,s11,a3
    8000359c:	0006c583          	lbu	a1,0(a3)
    800035a0:	00c7d513          	srli	a0,a5,0xc
    800035a4:	00c7d69b          	srliw	a3,a5,0xc
    800035a8:	f8b40223          	sb	a1,-124(s0)
    800035ac:	29067a63          	bgeu	a2,a6,80003840 <__printf+0x638>
    800035b0:	00f6f693          	andi	a3,a3,15
    800035b4:	00dd86b3          	add	a3,s11,a3
    800035b8:	0006c583          	lbu	a1,0(a3)
    800035bc:	0107d813          	srli	a6,a5,0x10
    800035c0:	0107d69b          	srliw	a3,a5,0x10
    800035c4:	f8b402a3          	sb	a1,-123(s0)
    800035c8:	28a67263          	bgeu	a2,a0,8000384c <__printf+0x644>
    800035cc:	00f6f693          	andi	a3,a3,15
    800035d0:	00dd86b3          	add	a3,s11,a3
    800035d4:	0006c683          	lbu	a3,0(a3)
    800035d8:	0147d79b          	srliw	a5,a5,0x14
    800035dc:	f8d40323          	sb	a3,-122(s0)
    800035e0:	21067663          	bgeu	a2,a6,800037ec <__printf+0x5e4>
    800035e4:	02079793          	slli	a5,a5,0x20
    800035e8:	0207d793          	srli	a5,a5,0x20
    800035ec:	00fd8db3          	add	s11,s11,a5
    800035f0:	000dc683          	lbu	a3,0(s11)
    800035f4:	00800793          	li	a5,8
    800035f8:	00700c93          	li	s9,7
    800035fc:	f8d403a3          	sb	a3,-121(s0)
    80003600:	00075c63          	bgez	a4,80003618 <__printf+0x410>
    80003604:	f9040713          	addi	a4,s0,-112
    80003608:	00f70733          	add	a4,a4,a5
    8000360c:	02d00693          	li	a3,45
    80003610:	fed70823          	sb	a3,-16(a4)
    80003614:	00078c93          	mv	s9,a5
    80003618:	f8040793          	addi	a5,s0,-128
    8000361c:	01978cb3          	add	s9,a5,s9
    80003620:	f7f40d13          	addi	s10,s0,-129
    80003624:	000cc503          	lbu	a0,0(s9)
    80003628:	fffc8c93          	addi	s9,s9,-1
    8000362c:	00000097          	auipc	ra,0x0
    80003630:	9f8080e7          	jalr	-1544(ra) # 80003024 <consputc>
    80003634:	ff9d18e3          	bne	s10,s9,80003624 <__printf+0x41c>
    80003638:	0100006f          	j	80003648 <__printf+0x440>
    8000363c:	00000097          	auipc	ra,0x0
    80003640:	9e8080e7          	jalr	-1560(ra) # 80003024 <consputc>
    80003644:	000c8493          	mv	s1,s9
    80003648:	00094503          	lbu	a0,0(s2)
    8000364c:	c60510e3          	bnez	a0,800032ac <__printf+0xa4>
    80003650:	e40c0ee3          	beqz	s8,800034ac <__printf+0x2a4>
    80003654:	00003517          	auipc	a0,0x3
    80003658:	71c50513          	addi	a0,a0,1820 # 80006d70 <pr>
    8000365c:	00001097          	auipc	ra,0x1
    80003660:	94c080e7          	jalr	-1716(ra) # 80003fa8 <release>
    80003664:	e49ff06f          	j	800034ac <__printf+0x2a4>
    80003668:	f7843783          	ld	a5,-136(s0)
    8000366c:	03000513          	li	a0,48
    80003670:	01000d13          	li	s10,16
    80003674:	00878713          	addi	a4,a5,8
    80003678:	0007bc83          	ld	s9,0(a5)
    8000367c:	f6e43c23          	sd	a4,-136(s0)
    80003680:	00000097          	auipc	ra,0x0
    80003684:	9a4080e7          	jalr	-1628(ra) # 80003024 <consputc>
    80003688:	07800513          	li	a0,120
    8000368c:	00000097          	auipc	ra,0x0
    80003690:	998080e7          	jalr	-1640(ra) # 80003024 <consputc>
    80003694:	00002d97          	auipc	s11,0x2
    80003698:	bb4d8d93          	addi	s11,s11,-1100 # 80005248 <digits>
    8000369c:	03ccd793          	srli	a5,s9,0x3c
    800036a0:	00fd87b3          	add	a5,s11,a5
    800036a4:	0007c503          	lbu	a0,0(a5)
    800036a8:	fffd0d1b          	addiw	s10,s10,-1
    800036ac:	004c9c93          	slli	s9,s9,0x4
    800036b0:	00000097          	auipc	ra,0x0
    800036b4:	974080e7          	jalr	-1676(ra) # 80003024 <consputc>
    800036b8:	fe0d12e3          	bnez	s10,8000369c <__printf+0x494>
    800036bc:	f8dff06f          	j	80003648 <__printf+0x440>
    800036c0:	f7843783          	ld	a5,-136(s0)
    800036c4:	0007bc83          	ld	s9,0(a5)
    800036c8:	00878793          	addi	a5,a5,8
    800036cc:	f6f43c23          	sd	a5,-136(s0)
    800036d0:	000c9a63          	bnez	s9,800036e4 <__printf+0x4dc>
    800036d4:	1080006f          	j	800037dc <__printf+0x5d4>
    800036d8:	001c8c93          	addi	s9,s9,1
    800036dc:	00000097          	auipc	ra,0x0
    800036e0:	948080e7          	jalr	-1720(ra) # 80003024 <consputc>
    800036e4:	000cc503          	lbu	a0,0(s9)
    800036e8:	fe0518e3          	bnez	a0,800036d8 <__printf+0x4d0>
    800036ec:	f5dff06f          	j	80003648 <__printf+0x440>
    800036f0:	02500513          	li	a0,37
    800036f4:	00000097          	auipc	ra,0x0
    800036f8:	930080e7          	jalr	-1744(ra) # 80003024 <consputc>
    800036fc:	000c8513          	mv	a0,s9
    80003700:	00000097          	auipc	ra,0x0
    80003704:	924080e7          	jalr	-1756(ra) # 80003024 <consputc>
    80003708:	f41ff06f          	j	80003648 <__printf+0x440>
    8000370c:	02500513          	li	a0,37
    80003710:	00000097          	auipc	ra,0x0
    80003714:	914080e7          	jalr	-1772(ra) # 80003024 <consputc>
    80003718:	f31ff06f          	j	80003648 <__printf+0x440>
    8000371c:	00030513          	mv	a0,t1
    80003720:	00000097          	auipc	ra,0x0
    80003724:	7bc080e7          	jalr	1980(ra) # 80003edc <acquire>
    80003728:	b4dff06f          	j	80003274 <__printf+0x6c>
    8000372c:	40c0053b          	negw	a0,a2
    80003730:	00a00713          	li	a4,10
    80003734:	02e576bb          	remuw	a3,a0,a4
    80003738:	00002d97          	auipc	s11,0x2
    8000373c:	b10d8d93          	addi	s11,s11,-1264 # 80005248 <digits>
    80003740:	ff700593          	li	a1,-9
    80003744:	02069693          	slli	a3,a3,0x20
    80003748:	0206d693          	srli	a3,a3,0x20
    8000374c:	00dd86b3          	add	a3,s11,a3
    80003750:	0006c683          	lbu	a3,0(a3)
    80003754:	02e557bb          	divuw	a5,a0,a4
    80003758:	f8d40023          	sb	a3,-128(s0)
    8000375c:	10b65e63          	bge	a2,a1,80003878 <__printf+0x670>
    80003760:	06300593          	li	a1,99
    80003764:	02e7f6bb          	remuw	a3,a5,a4
    80003768:	02069693          	slli	a3,a3,0x20
    8000376c:	0206d693          	srli	a3,a3,0x20
    80003770:	00dd86b3          	add	a3,s11,a3
    80003774:	0006c683          	lbu	a3,0(a3)
    80003778:	02e7d73b          	divuw	a4,a5,a4
    8000377c:	00200793          	li	a5,2
    80003780:	f8d400a3          	sb	a3,-127(s0)
    80003784:	bca5ece3          	bltu	a1,a0,8000335c <__printf+0x154>
    80003788:	ce5ff06f          	j	8000346c <__printf+0x264>
    8000378c:	40e007bb          	negw	a5,a4
    80003790:	00002d97          	auipc	s11,0x2
    80003794:	ab8d8d93          	addi	s11,s11,-1352 # 80005248 <digits>
    80003798:	00f7f693          	andi	a3,a5,15
    8000379c:	00dd86b3          	add	a3,s11,a3
    800037a0:	0006c583          	lbu	a1,0(a3)
    800037a4:	ff100613          	li	a2,-15
    800037a8:	0047d69b          	srliw	a3,a5,0x4
    800037ac:	f8b40023          	sb	a1,-128(s0)
    800037b0:	0047d59b          	srliw	a1,a5,0x4
    800037b4:	0ac75e63          	bge	a4,a2,80003870 <__printf+0x668>
    800037b8:	00f6f693          	andi	a3,a3,15
    800037bc:	00dd86b3          	add	a3,s11,a3
    800037c0:	0006c603          	lbu	a2,0(a3)
    800037c4:	00f00693          	li	a3,15
    800037c8:	0087d79b          	srliw	a5,a5,0x8
    800037cc:	f8c400a3          	sb	a2,-127(s0)
    800037d0:	d8b6e4e3          	bltu	a3,a1,80003558 <__printf+0x350>
    800037d4:	00200793          	li	a5,2
    800037d8:	e2dff06f          	j	80003604 <__printf+0x3fc>
    800037dc:	00002c97          	auipc	s9,0x2
    800037e0:	a4cc8c93          	addi	s9,s9,-1460 # 80005228 <CONSOLE_STATUS+0x218>
    800037e4:	02800513          	li	a0,40
    800037e8:	ef1ff06f          	j	800036d8 <__printf+0x4d0>
    800037ec:	00700793          	li	a5,7
    800037f0:	00600c93          	li	s9,6
    800037f4:	e0dff06f          	j	80003600 <__printf+0x3f8>
    800037f8:	00700793          	li	a5,7
    800037fc:	00600c93          	li	s9,6
    80003800:	c69ff06f          	j	80003468 <__printf+0x260>
    80003804:	00300793          	li	a5,3
    80003808:	00200c93          	li	s9,2
    8000380c:	c5dff06f          	j	80003468 <__printf+0x260>
    80003810:	00300793          	li	a5,3
    80003814:	00200c93          	li	s9,2
    80003818:	de9ff06f          	j	80003600 <__printf+0x3f8>
    8000381c:	00400793          	li	a5,4
    80003820:	00300c93          	li	s9,3
    80003824:	dddff06f          	j	80003600 <__printf+0x3f8>
    80003828:	00400793          	li	a5,4
    8000382c:	00300c93          	li	s9,3
    80003830:	c39ff06f          	j	80003468 <__printf+0x260>
    80003834:	00500793          	li	a5,5
    80003838:	00400c93          	li	s9,4
    8000383c:	c2dff06f          	j	80003468 <__printf+0x260>
    80003840:	00500793          	li	a5,5
    80003844:	00400c93          	li	s9,4
    80003848:	db9ff06f          	j	80003600 <__printf+0x3f8>
    8000384c:	00600793          	li	a5,6
    80003850:	00500c93          	li	s9,5
    80003854:	dadff06f          	j	80003600 <__printf+0x3f8>
    80003858:	00600793          	li	a5,6
    8000385c:	00500c93          	li	s9,5
    80003860:	c09ff06f          	j	80003468 <__printf+0x260>
    80003864:	00800793          	li	a5,8
    80003868:	00700c93          	li	s9,7
    8000386c:	bfdff06f          	j	80003468 <__printf+0x260>
    80003870:	00100793          	li	a5,1
    80003874:	d91ff06f          	j	80003604 <__printf+0x3fc>
    80003878:	00100793          	li	a5,1
    8000387c:	bf1ff06f          	j	8000346c <__printf+0x264>
    80003880:	00900793          	li	a5,9
    80003884:	00800c93          	li	s9,8
    80003888:	be1ff06f          	j	80003468 <__printf+0x260>
    8000388c:	00002517          	auipc	a0,0x2
    80003890:	9a450513          	addi	a0,a0,-1628 # 80005230 <CONSOLE_STATUS+0x220>
    80003894:	00000097          	auipc	ra,0x0
    80003898:	918080e7          	jalr	-1768(ra) # 800031ac <panic>

000000008000389c <printfinit>:
    8000389c:	fe010113          	addi	sp,sp,-32
    800038a0:	00813823          	sd	s0,16(sp)
    800038a4:	00913423          	sd	s1,8(sp)
    800038a8:	00113c23          	sd	ra,24(sp)
    800038ac:	02010413          	addi	s0,sp,32
    800038b0:	00003497          	auipc	s1,0x3
    800038b4:	4c048493          	addi	s1,s1,1216 # 80006d70 <pr>
    800038b8:	00048513          	mv	a0,s1
    800038bc:	00002597          	auipc	a1,0x2
    800038c0:	98458593          	addi	a1,a1,-1660 # 80005240 <CONSOLE_STATUS+0x230>
    800038c4:	00000097          	auipc	ra,0x0
    800038c8:	5f4080e7          	jalr	1524(ra) # 80003eb8 <initlock>
    800038cc:	01813083          	ld	ra,24(sp)
    800038d0:	01013403          	ld	s0,16(sp)
    800038d4:	0004ac23          	sw	zero,24(s1)
    800038d8:	00813483          	ld	s1,8(sp)
    800038dc:	02010113          	addi	sp,sp,32
    800038e0:	00008067          	ret

00000000800038e4 <uartinit>:
    800038e4:	ff010113          	addi	sp,sp,-16
    800038e8:	00813423          	sd	s0,8(sp)
    800038ec:	01010413          	addi	s0,sp,16
    800038f0:	100007b7          	lui	a5,0x10000
    800038f4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800038f8:	f8000713          	li	a4,-128
    800038fc:	00e781a3          	sb	a4,3(a5)
    80003900:	00300713          	li	a4,3
    80003904:	00e78023          	sb	a4,0(a5)
    80003908:	000780a3          	sb	zero,1(a5)
    8000390c:	00e781a3          	sb	a4,3(a5)
    80003910:	00700693          	li	a3,7
    80003914:	00d78123          	sb	a3,2(a5)
    80003918:	00e780a3          	sb	a4,1(a5)
    8000391c:	00813403          	ld	s0,8(sp)
    80003920:	01010113          	addi	sp,sp,16
    80003924:	00008067          	ret

0000000080003928 <uartputc>:
    80003928:	00002797          	auipc	a5,0x2
    8000392c:	1a07a783          	lw	a5,416(a5) # 80005ac8 <panicked>
    80003930:	00078463          	beqz	a5,80003938 <uartputc+0x10>
    80003934:	0000006f          	j	80003934 <uartputc+0xc>
    80003938:	fd010113          	addi	sp,sp,-48
    8000393c:	02813023          	sd	s0,32(sp)
    80003940:	00913c23          	sd	s1,24(sp)
    80003944:	01213823          	sd	s2,16(sp)
    80003948:	01313423          	sd	s3,8(sp)
    8000394c:	02113423          	sd	ra,40(sp)
    80003950:	03010413          	addi	s0,sp,48
    80003954:	00002917          	auipc	s2,0x2
    80003958:	17c90913          	addi	s2,s2,380 # 80005ad0 <uart_tx_r>
    8000395c:	00093783          	ld	a5,0(s2)
    80003960:	00002497          	auipc	s1,0x2
    80003964:	17848493          	addi	s1,s1,376 # 80005ad8 <uart_tx_w>
    80003968:	0004b703          	ld	a4,0(s1)
    8000396c:	02078693          	addi	a3,a5,32
    80003970:	00050993          	mv	s3,a0
    80003974:	02e69c63          	bne	a3,a4,800039ac <uartputc+0x84>
    80003978:	00001097          	auipc	ra,0x1
    8000397c:	834080e7          	jalr	-1996(ra) # 800041ac <push_on>
    80003980:	00093783          	ld	a5,0(s2)
    80003984:	0004b703          	ld	a4,0(s1)
    80003988:	02078793          	addi	a5,a5,32
    8000398c:	00e79463          	bne	a5,a4,80003994 <uartputc+0x6c>
    80003990:	0000006f          	j	80003990 <uartputc+0x68>
    80003994:	00001097          	auipc	ra,0x1
    80003998:	88c080e7          	jalr	-1908(ra) # 80004220 <pop_on>
    8000399c:	00093783          	ld	a5,0(s2)
    800039a0:	0004b703          	ld	a4,0(s1)
    800039a4:	02078693          	addi	a3,a5,32
    800039a8:	fce688e3          	beq	a3,a4,80003978 <uartputc+0x50>
    800039ac:	01f77693          	andi	a3,a4,31
    800039b0:	00003597          	auipc	a1,0x3
    800039b4:	3e058593          	addi	a1,a1,992 # 80006d90 <uart_tx_buf>
    800039b8:	00d586b3          	add	a3,a1,a3
    800039bc:	00170713          	addi	a4,a4,1
    800039c0:	01368023          	sb	s3,0(a3)
    800039c4:	00e4b023          	sd	a4,0(s1)
    800039c8:	10000637          	lui	a2,0x10000
    800039cc:	02f71063          	bne	a4,a5,800039ec <uartputc+0xc4>
    800039d0:	0340006f          	j	80003a04 <uartputc+0xdc>
    800039d4:	00074703          	lbu	a4,0(a4)
    800039d8:	00f93023          	sd	a5,0(s2)
    800039dc:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    800039e0:	00093783          	ld	a5,0(s2)
    800039e4:	0004b703          	ld	a4,0(s1)
    800039e8:	00f70e63          	beq	a4,a5,80003a04 <uartputc+0xdc>
    800039ec:	00564683          	lbu	a3,5(a2)
    800039f0:	01f7f713          	andi	a4,a5,31
    800039f4:	00e58733          	add	a4,a1,a4
    800039f8:	0206f693          	andi	a3,a3,32
    800039fc:	00178793          	addi	a5,a5,1
    80003a00:	fc069ae3          	bnez	a3,800039d4 <uartputc+0xac>
    80003a04:	02813083          	ld	ra,40(sp)
    80003a08:	02013403          	ld	s0,32(sp)
    80003a0c:	01813483          	ld	s1,24(sp)
    80003a10:	01013903          	ld	s2,16(sp)
    80003a14:	00813983          	ld	s3,8(sp)
    80003a18:	03010113          	addi	sp,sp,48
    80003a1c:	00008067          	ret

0000000080003a20 <uartputc_sync>:
    80003a20:	ff010113          	addi	sp,sp,-16
    80003a24:	00813423          	sd	s0,8(sp)
    80003a28:	01010413          	addi	s0,sp,16
    80003a2c:	00002717          	auipc	a4,0x2
    80003a30:	09c72703          	lw	a4,156(a4) # 80005ac8 <panicked>
    80003a34:	02071663          	bnez	a4,80003a60 <uartputc_sync+0x40>
    80003a38:	00050793          	mv	a5,a0
    80003a3c:	100006b7          	lui	a3,0x10000
    80003a40:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003a44:	02077713          	andi	a4,a4,32
    80003a48:	fe070ce3          	beqz	a4,80003a40 <uartputc_sync+0x20>
    80003a4c:	0ff7f793          	andi	a5,a5,255
    80003a50:	00f68023          	sb	a5,0(a3)
    80003a54:	00813403          	ld	s0,8(sp)
    80003a58:	01010113          	addi	sp,sp,16
    80003a5c:	00008067          	ret
    80003a60:	0000006f          	j	80003a60 <uartputc_sync+0x40>

0000000080003a64 <uartstart>:
    80003a64:	ff010113          	addi	sp,sp,-16
    80003a68:	00813423          	sd	s0,8(sp)
    80003a6c:	01010413          	addi	s0,sp,16
    80003a70:	00002617          	auipc	a2,0x2
    80003a74:	06060613          	addi	a2,a2,96 # 80005ad0 <uart_tx_r>
    80003a78:	00002517          	auipc	a0,0x2
    80003a7c:	06050513          	addi	a0,a0,96 # 80005ad8 <uart_tx_w>
    80003a80:	00063783          	ld	a5,0(a2)
    80003a84:	00053703          	ld	a4,0(a0)
    80003a88:	04f70263          	beq	a4,a5,80003acc <uartstart+0x68>
    80003a8c:	100005b7          	lui	a1,0x10000
    80003a90:	00003817          	auipc	a6,0x3
    80003a94:	30080813          	addi	a6,a6,768 # 80006d90 <uart_tx_buf>
    80003a98:	01c0006f          	j	80003ab4 <uartstart+0x50>
    80003a9c:	0006c703          	lbu	a4,0(a3)
    80003aa0:	00f63023          	sd	a5,0(a2)
    80003aa4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003aa8:	00063783          	ld	a5,0(a2)
    80003aac:	00053703          	ld	a4,0(a0)
    80003ab0:	00f70e63          	beq	a4,a5,80003acc <uartstart+0x68>
    80003ab4:	01f7f713          	andi	a4,a5,31
    80003ab8:	00e806b3          	add	a3,a6,a4
    80003abc:	0055c703          	lbu	a4,5(a1)
    80003ac0:	00178793          	addi	a5,a5,1
    80003ac4:	02077713          	andi	a4,a4,32
    80003ac8:	fc071ae3          	bnez	a4,80003a9c <uartstart+0x38>
    80003acc:	00813403          	ld	s0,8(sp)
    80003ad0:	01010113          	addi	sp,sp,16
    80003ad4:	00008067          	ret

0000000080003ad8 <uartgetc>:
    80003ad8:	ff010113          	addi	sp,sp,-16
    80003adc:	00813423          	sd	s0,8(sp)
    80003ae0:	01010413          	addi	s0,sp,16
    80003ae4:	10000737          	lui	a4,0x10000
    80003ae8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80003aec:	0017f793          	andi	a5,a5,1
    80003af0:	00078c63          	beqz	a5,80003b08 <uartgetc+0x30>
    80003af4:	00074503          	lbu	a0,0(a4)
    80003af8:	0ff57513          	andi	a0,a0,255
    80003afc:	00813403          	ld	s0,8(sp)
    80003b00:	01010113          	addi	sp,sp,16
    80003b04:	00008067          	ret
    80003b08:	fff00513          	li	a0,-1
    80003b0c:	ff1ff06f          	j	80003afc <uartgetc+0x24>

0000000080003b10 <uartintr>:
    80003b10:	100007b7          	lui	a5,0x10000
    80003b14:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003b18:	0017f793          	andi	a5,a5,1
    80003b1c:	0a078463          	beqz	a5,80003bc4 <uartintr+0xb4>
    80003b20:	fe010113          	addi	sp,sp,-32
    80003b24:	00813823          	sd	s0,16(sp)
    80003b28:	00913423          	sd	s1,8(sp)
    80003b2c:	00113c23          	sd	ra,24(sp)
    80003b30:	02010413          	addi	s0,sp,32
    80003b34:	100004b7          	lui	s1,0x10000
    80003b38:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80003b3c:	0ff57513          	andi	a0,a0,255
    80003b40:	fffff097          	auipc	ra,0xfffff
    80003b44:	534080e7          	jalr	1332(ra) # 80003074 <consoleintr>
    80003b48:	0054c783          	lbu	a5,5(s1)
    80003b4c:	0017f793          	andi	a5,a5,1
    80003b50:	fe0794e3          	bnez	a5,80003b38 <uartintr+0x28>
    80003b54:	00002617          	auipc	a2,0x2
    80003b58:	f7c60613          	addi	a2,a2,-132 # 80005ad0 <uart_tx_r>
    80003b5c:	00002517          	auipc	a0,0x2
    80003b60:	f7c50513          	addi	a0,a0,-132 # 80005ad8 <uart_tx_w>
    80003b64:	00063783          	ld	a5,0(a2)
    80003b68:	00053703          	ld	a4,0(a0)
    80003b6c:	04f70263          	beq	a4,a5,80003bb0 <uartintr+0xa0>
    80003b70:	100005b7          	lui	a1,0x10000
    80003b74:	00003817          	auipc	a6,0x3
    80003b78:	21c80813          	addi	a6,a6,540 # 80006d90 <uart_tx_buf>
    80003b7c:	01c0006f          	j	80003b98 <uartintr+0x88>
    80003b80:	0006c703          	lbu	a4,0(a3)
    80003b84:	00f63023          	sd	a5,0(a2)
    80003b88:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003b8c:	00063783          	ld	a5,0(a2)
    80003b90:	00053703          	ld	a4,0(a0)
    80003b94:	00f70e63          	beq	a4,a5,80003bb0 <uartintr+0xa0>
    80003b98:	01f7f713          	andi	a4,a5,31
    80003b9c:	00e806b3          	add	a3,a6,a4
    80003ba0:	0055c703          	lbu	a4,5(a1)
    80003ba4:	00178793          	addi	a5,a5,1
    80003ba8:	02077713          	andi	a4,a4,32
    80003bac:	fc071ae3          	bnez	a4,80003b80 <uartintr+0x70>
    80003bb0:	01813083          	ld	ra,24(sp)
    80003bb4:	01013403          	ld	s0,16(sp)
    80003bb8:	00813483          	ld	s1,8(sp)
    80003bbc:	02010113          	addi	sp,sp,32
    80003bc0:	00008067          	ret
    80003bc4:	00002617          	auipc	a2,0x2
    80003bc8:	f0c60613          	addi	a2,a2,-244 # 80005ad0 <uart_tx_r>
    80003bcc:	00002517          	auipc	a0,0x2
    80003bd0:	f0c50513          	addi	a0,a0,-244 # 80005ad8 <uart_tx_w>
    80003bd4:	00063783          	ld	a5,0(a2)
    80003bd8:	00053703          	ld	a4,0(a0)
    80003bdc:	04f70263          	beq	a4,a5,80003c20 <uartintr+0x110>
    80003be0:	100005b7          	lui	a1,0x10000
    80003be4:	00003817          	auipc	a6,0x3
    80003be8:	1ac80813          	addi	a6,a6,428 # 80006d90 <uart_tx_buf>
    80003bec:	01c0006f          	j	80003c08 <uartintr+0xf8>
    80003bf0:	0006c703          	lbu	a4,0(a3)
    80003bf4:	00f63023          	sd	a5,0(a2)
    80003bf8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003bfc:	00063783          	ld	a5,0(a2)
    80003c00:	00053703          	ld	a4,0(a0)
    80003c04:	02f70063          	beq	a4,a5,80003c24 <uartintr+0x114>
    80003c08:	01f7f713          	andi	a4,a5,31
    80003c0c:	00e806b3          	add	a3,a6,a4
    80003c10:	0055c703          	lbu	a4,5(a1)
    80003c14:	00178793          	addi	a5,a5,1
    80003c18:	02077713          	andi	a4,a4,32
    80003c1c:	fc071ae3          	bnez	a4,80003bf0 <uartintr+0xe0>
    80003c20:	00008067          	ret
    80003c24:	00008067          	ret

0000000080003c28 <kinit>:
    80003c28:	fc010113          	addi	sp,sp,-64
    80003c2c:	02913423          	sd	s1,40(sp)
    80003c30:	fffff7b7          	lui	a5,0xfffff
    80003c34:	00004497          	auipc	s1,0x4
    80003c38:	17b48493          	addi	s1,s1,379 # 80007daf <end+0xfff>
    80003c3c:	02813823          	sd	s0,48(sp)
    80003c40:	01313c23          	sd	s3,24(sp)
    80003c44:	00f4f4b3          	and	s1,s1,a5
    80003c48:	02113c23          	sd	ra,56(sp)
    80003c4c:	03213023          	sd	s2,32(sp)
    80003c50:	01413823          	sd	s4,16(sp)
    80003c54:	01513423          	sd	s5,8(sp)
    80003c58:	04010413          	addi	s0,sp,64
    80003c5c:	000017b7          	lui	a5,0x1
    80003c60:	01100993          	li	s3,17
    80003c64:	00f487b3          	add	a5,s1,a5
    80003c68:	01b99993          	slli	s3,s3,0x1b
    80003c6c:	06f9e063          	bltu	s3,a5,80003ccc <kinit+0xa4>
    80003c70:	00003a97          	auipc	s5,0x3
    80003c74:	140a8a93          	addi	s5,s5,320 # 80006db0 <end>
    80003c78:	0754ec63          	bltu	s1,s5,80003cf0 <kinit+0xc8>
    80003c7c:	0734fa63          	bgeu	s1,s3,80003cf0 <kinit+0xc8>
    80003c80:	00088a37          	lui	s4,0x88
    80003c84:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80003c88:	00002917          	auipc	s2,0x2
    80003c8c:	e5890913          	addi	s2,s2,-424 # 80005ae0 <kmem>
    80003c90:	00ca1a13          	slli	s4,s4,0xc
    80003c94:	0140006f          	j	80003ca8 <kinit+0x80>
    80003c98:	000017b7          	lui	a5,0x1
    80003c9c:	00f484b3          	add	s1,s1,a5
    80003ca0:	0554e863          	bltu	s1,s5,80003cf0 <kinit+0xc8>
    80003ca4:	0534f663          	bgeu	s1,s3,80003cf0 <kinit+0xc8>
    80003ca8:	00001637          	lui	a2,0x1
    80003cac:	00100593          	li	a1,1
    80003cb0:	00048513          	mv	a0,s1
    80003cb4:	00000097          	auipc	ra,0x0
    80003cb8:	5e4080e7          	jalr	1508(ra) # 80004298 <__memset>
    80003cbc:	00093783          	ld	a5,0(s2)
    80003cc0:	00f4b023          	sd	a5,0(s1)
    80003cc4:	00993023          	sd	s1,0(s2)
    80003cc8:	fd4498e3          	bne	s1,s4,80003c98 <kinit+0x70>
    80003ccc:	03813083          	ld	ra,56(sp)
    80003cd0:	03013403          	ld	s0,48(sp)
    80003cd4:	02813483          	ld	s1,40(sp)
    80003cd8:	02013903          	ld	s2,32(sp)
    80003cdc:	01813983          	ld	s3,24(sp)
    80003ce0:	01013a03          	ld	s4,16(sp)
    80003ce4:	00813a83          	ld	s5,8(sp)
    80003ce8:	04010113          	addi	sp,sp,64
    80003cec:	00008067          	ret
    80003cf0:	00001517          	auipc	a0,0x1
    80003cf4:	57050513          	addi	a0,a0,1392 # 80005260 <digits+0x18>
    80003cf8:	fffff097          	auipc	ra,0xfffff
    80003cfc:	4b4080e7          	jalr	1204(ra) # 800031ac <panic>

0000000080003d00 <freerange>:
    80003d00:	fc010113          	addi	sp,sp,-64
    80003d04:	000017b7          	lui	a5,0x1
    80003d08:	02913423          	sd	s1,40(sp)
    80003d0c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003d10:	009504b3          	add	s1,a0,s1
    80003d14:	fffff537          	lui	a0,0xfffff
    80003d18:	02813823          	sd	s0,48(sp)
    80003d1c:	02113c23          	sd	ra,56(sp)
    80003d20:	03213023          	sd	s2,32(sp)
    80003d24:	01313c23          	sd	s3,24(sp)
    80003d28:	01413823          	sd	s4,16(sp)
    80003d2c:	01513423          	sd	s5,8(sp)
    80003d30:	01613023          	sd	s6,0(sp)
    80003d34:	04010413          	addi	s0,sp,64
    80003d38:	00a4f4b3          	and	s1,s1,a0
    80003d3c:	00f487b3          	add	a5,s1,a5
    80003d40:	06f5e463          	bltu	a1,a5,80003da8 <freerange+0xa8>
    80003d44:	00003a97          	auipc	s5,0x3
    80003d48:	06ca8a93          	addi	s5,s5,108 # 80006db0 <end>
    80003d4c:	0954e263          	bltu	s1,s5,80003dd0 <freerange+0xd0>
    80003d50:	01100993          	li	s3,17
    80003d54:	01b99993          	slli	s3,s3,0x1b
    80003d58:	0734fc63          	bgeu	s1,s3,80003dd0 <freerange+0xd0>
    80003d5c:	00058a13          	mv	s4,a1
    80003d60:	00002917          	auipc	s2,0x2
    80003d64:	d8090913          	addi	s2,s2,-640 # 80005ae0 <kmem>
    80003d68:	00002b37          	lui	s6,0x2
    80003d6c:	0140006f          	j	80003d80 <freerange+0x80>
    80003d70:	000017b7          	lui	a5,0x1
    80003d74:	00f484b3          	add	s1,s1,a5
    80003d78:	0554ec63          	bltu	s1,s5,80003dd0 <freerange+0xd0>
    80003d7c:	0534fa63          	bgeu	s1,s3,80003dd0 <freerange+0xd0>
    80003d80:	00001637          	lui	a2,0x1
    80003d84:	00100593          	li	a1,1
    80003d88:	00048513          	mv	a0,s1
    80003d8c:	00000097          	auipc	ra,0x0
    80003d90:	50c080e7          	jalr	1292(ra) # 80004298 <__memset>
    80003d94:	00093703          	ld	a4,0(s2)
    80003d98:	016487b3          	add	a5,s1,s6
    80003d9c:	00e4b023          	sd	a4,0(s1)
    80003da0:	00993023          	sd	s1,0(s2)
    80003da4:	fcfa76e3          	bgeu	s4,a5,80003d70 <freerange+0x70>
    80003da8:	03813083          	ld	ra,56(sp)
    80003dac:	03013403          	ld	s0,48(sp)
    80003db0:	02813483          	ld	s1,40(sp)
    80003db4:	02013903          	ld	s2,32(sp)
    80003db8:	01813983          	ld	s3,24(sp)
    80003dbc:	01013a03          	ld	s4,16(sp)
    80003dc0:	00813a83          	ld	s5,8(sp)
    80003dc4:	00013b03          	ld	s6,0(sp)
    80003dc8:	04010113          	addi	sp,sp,64
    80003dcc:	00008067          	ret
    80003dd0:	00001517          	auipc	a0,0x1
    80003dd4:	49050513          	addi	a0,a0,1168 # 80005260 <digits+0x18>
    80003dd8:	fffff097          	auipc	ra,0xfffff
    80003ddc:	3d4080e7          	jalr	980(ra) # 800031ac <panic>

0000000080003de0 <kfree>:
    80003de0:	fe010113          	addi	sp,sp,-32
    80003de4:	00813823          	sd	s0,16(sp)
    80003de8:	00113c23          	sd	ra,24(sp)
    80003dec:	00913423          	sd	s1,8(sp)
    80003df0:	02010413          	addi	s0,sp,32
    80003df4:	03451793          	slli	a5,a0,0x34
    80003df8:	04079c63          	bnez	a5,80003e50 <kfree+0x70>
    80003dfc:	00003797          	auipc	a5,0x3
    80003e00:	fb478793          	addi	a5,a5,-76 # 80006db0 <end>
    80003e04:	00050493          	mv	s1,a0
    80003e08:	04f56463          	bltu	a0,a5,80003e50 <kfree+0x70>
    80003e0c:	01100793          	li	a5,17
    80003e10:	01b79793          	slli	a5,a5,0x1b
    80003e14:	02f57e63          	bgeu	a0,a5,80003e50 <kfree+0x70>
    80003e18:	00001637          	lui	a2,0x1
    80003e1c:	00100593          	li	a1,1
    80003e20:	00000097          	auipc	ra,0x0
    80003e24:	478080e7          	jalr	1144(ra) # 80004298 <__memset>
    80003e28:	00002797          	auipc	a5,0x2
    80003e2c:	cb878793          	addi	a5,a5,-840 # 80005ae0 <kmem>
    80003e30:	0007b703          	ld	a4,0(a5)
    80003e34:	01813083          	ld	ra,24(sp)
    80003e38:	01013403          	ld	s0,16(sp)
    80003e3c:	00e4b023          	sd	a4,0(s1)
    80003e40:	0097b023          	sd	s1,0(a5)
    80003e44:	00813483          	ld	s1,8(sp)
    80003e48:	02010113          	addi	sp,sp,32
    80003e4c:	00008067          	ret
    80003e50:	00001517          	auipc	a0,0x1
    80003e54:	41050513          	addi	a0,a0,1040 # 80005260 <digits+0x18>
    80003e58:	fffff097          	auipc	ra,0xfffff
    80003e5c:	354080e7          	jalr	852(ra) # 800031ac <panic>

0000000080003e60 <kalloc>:
    80003e60:	fe010113          	addi	sp,sp,-32
    80003e64:	00813823          	sd	s0,16(sp)
    80003e68:	00913423          	sd	s1,8(sp)
    80003e6c:	00113c23          	sd	ra,24(sp)
    80003e70:	02010413          	addi	s0,sp,32
    80003e74:	00002797          	auipc	a5,0x2
    80003e78:	c6c78793          	addi	a5,a5,-916 # 80005ae0 <kmem>
    80003e7c:	0007b483          	ld	s1,0(a5)
    80003e80:	02048063          	beqz	s1,80003ea0 <kalloc+0x40>
    80003e84:	0004b703          	ld	a4,0(s1)
    80003e88:	00001637          	lui	a2,0x1
    80003e8c:	00500593          	li	a1,5
    80003e90:	00048513          	mv	a0,s1
    80003e94:	00e7b023          	sd	a4,0(a5)
    80003e98:	00000097          	auipc	ra,0x0
    80003e9c:	400080e7          	jalr	1024(ra) # 80004298 <__memset>
    80003ea0:	01813083          	ld	ra,24(sp)
    80003ea4:	01013403          	ld	s0,16(sp)
    80003ea8:	00048513          	mv	a0,s1
    80003eac:	00813483          	ld	s1,8(sp)
    80003eb0:	02010113          	addi	sp,sp,32
    80003eb4:	00008067          	ret

0000000080003eb8 <initlock>:
    80003eb8:	ff010113          	addi	sp,sp,-16
    80003ebc:	00813423          	sd	s0,8(sp)
    80003ec0:	01010413          	addi	s0,sp,16
    80003ec4:	00813403          	ld	s0,8(sp)
    80003ec8:	00b53423          	sd	a1,8(a0)
    80003ecc:	00052023          	sw	zero,0(a0)
    80003ed0:	00053823          	sd	zero,16(a0)
    80003ed4:	01010113          	addi	sp,sp,16
    80003ed8:	00008067          	ret

0000000080003edc <acquire>:
    80003edc:	fe010113          	addi	sp,sp,-32
    80003ee0:	00813823          	sd	s0,16(sp)
    80003ee4:	00913423          	sd	s1,8(sp)
    80003ee8:	00113c23          	sd	ra,24(sp)
    80003eec:	01213023          	sd	s2,0(sp)
    80003ef0:	02010413          	addi	s0,sp,32
    80003ef4:	00050493          	mv	s1,a0
    80003ef8:	10002973          	csrr	s2,sstatus
    80003efc:	100027f3          	csrr	a5,sstatus
    80003f00:	ffd7f793          	andi	a5,a5,-3
    80003f04:	10079073          	csrw	sstatus,a5
    80003f08:	fffff097          	auipc	ra,0xfffff
    80003f0c:	8e4080e7          	jalr	-1820(ra) # 800027ec <mycpu>
    80003f10:	07852783          	lw	a5,120(a0)
    80003f14:	06078e63          	beqz	a5,80003f90 <acquire+0xb4>
    80003f18:	fffff097          	auipc	ra,0xfffff
    80003f1c:	8d4080e7          	jalr	-1836(ra) # 800027ec <mycpu>
    80003f20:	07852783          	lw	a5,120(a0)
    80003f24:	0004a703          	lw	a4,0(s1)
    80003f28:	0017879b          	addiw	a5,a5,1
    80003f2c:	06f52c23          	sw	a5,120(a0)
    80003f30:	04071063          	bnez	a4,80003f70 <acquire+0x94>
    80003f34:	00100713          	li	a4,1
    80003f38:	00070793          	mv	a5,a4
    80003f3c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003f40:	0007879b          	sext.w	a5,a5
    80003f44:	fe079ae3          	bnez	a5,80003f38 <acquire+0x5c>
    80003f48:	0ff0000f          	fence
    80003f4c:	fffff097          	auipc	ra,0xfffff
    80003f50:	8a0080e7          	jalr	-1888(ra) # 800027ec <mycpu>
    80003f54:	01813083          	ld	ra,24(sp)
    80003f58:	01013403          	ld	s0,16(sp)
    80003f5c:	00a4b823          	sd	a0,16(s1)
    80003f60:	00013903          	ld	s2,0(sp)
    80003f64:	00813483          	ld	s1,8(sp)
    80003f68:	02010113          	addi	sp,sp,32
    80003f6c:	00008067          	ret
    80003f70:	0104b903          	ld	s2,16(s1)
    80003f74:	fffff097          	auipc	ra,0xfffff
    80003f78:	878080e7          	jalr	-1928(ra) # 800027ec <mycpu>
    80003f7c:	faa91ce3          	bne	s2,a0,80003f34 <acquire+0x58>
    80003f80:	00001517          	auipc	a0,0x1
    80003f84:	2e850513          	addi	a0,a0,744 # 80005268 <digits+0x20>
    80003f88:	fffff097          	auipc	ra,0xfffff
    80003f8c:	224080e7          	jalr	548(ra) # 800031ac <panic>
    80003f90:	00195913          	srli	s2,s2,0x1
    80003f94:	fffff097          	auipc	ra,0xfffff
    80003f98:	858080e7          	jalr	-1960(ra) # 800027ec <mycpu>
    80003f9c:	00197913          	andi	s2,s2,1
    80003fa0:	07252e23          	sw	s2,124(a0)
    80003fa4:	f75ff06f          	j	80003f18 <acquire+0x3c>

0000000080003fa8 <release>:
    80003fa8:	fe010113          	addi	sp,sp,-32
    80003fac:	00813823          	sd	s0,16(sp)
    80003fb0:	00113c23          	sd	ra,24(sp)
    80003fb4:	00913423          	sd	s1,8(sp)
    80003fb8:	01213023          	sd	s2,0(sp)
    80003fbc:	02010413          	addi	s0,sp,32
    80003fc0:	00052783          	lw	a5,0(a0)
    80003fc4:	00079a63          	bnez	a5,80003fd8 <release+0x30>
    80003fc8:	00001517          	auipc	a0,0x1
    80003fcc:	2a850513          	addi	a0,a0,680 # 80005270 <digits+0x28>
    80003fd0:	fffff097          	auipc	ra,0xfffff
    80003fd4:	1dc080e7          	jalr	476(ra) # 800031ac <panic>
    80003fd8:	01053903          	ld	s2,16(a0)
    80003fdc:	00050493          	mv	s1,a0
    80003fe0:	fffff097          	auipc	ra,0xfffff
    80003fe4:	80c080e7          	jalr	-2036(ra) # 800027ec <mycpu>
    80003fe8:	fea910e3          	bne	s2,a0,80003fc8 <release+0x20>
    80003fec:	0004b823          	sd	zero,16(s1)
    80003ff0:	0ff0000f          	fence
    80003ff4:	0f50000f          	fence	iorw,ow
    80003ff8:	0804a02f          	amoswap.w	zero,zero,(s1)
    80003ffc:	ffffe097          	auipc	ra,0xffffe
    80004000:	7f0080e7          	jalr	2032(ra) # 800027ec <mycpu>
    80004004:	100027f3          	csrr	a5,sstatus
    80004008:	0027f793          	andi	a5,a5,2
    8000400c:	04079a63          	bnez	a5,80004060 <release+0xb8>
    80004010:	07852783          	lw	a5,120(a0)
    80004014:	02f05e63          	blez	a5,80004050 <release+0xa8>
    80004018:	fff7871b          	addiw	a4,a5,-1
    8000401c:	06e52c23          	sw	a4,120(a0)
    80004020:	00071c63          	bnez	a4,80004038 <release+0x90>
    80004024:	07c52783          	lw	a5,124(a0)
    80004028:	00078863          	beqz	a5,80004038 <release+0x90>
    8000402c:	100027f3          	csrr	a5,sstatus
    80004030:	0027e793          	ori	a5,a5,2
    80004034:	10079073          	csrw	sstatus,a5
    80004038:	01813083          	ld	ra,24(sp)
    8000403c:	01013403          	ld	s0,16(sp)
    80004040:	00813483          	ld	s1,8(sp)
    80004044:	00013903          	ld	s2,0(sp)
    80004048:	02010113          	addi	sp,sp,32
    8000404c:	00008067          	ret
    80004050:	00001517          	auipc	a0,0x1
    80004054:	24050513          	addi	a0,a0,576 # 80005290 <digits+0x48>
    80004058:	fffff097          	auipc	ra,0xfffff
    8000405c:	154080e7          	jalr	340(ra) # 800031ac <panic>
    80004060:	00001517          	auipc	a0,0x1
    80004064:	21850513          	addi	a0,a0,536 # 80005278 <digits+0x30>
    80004068:	fffff097          	auipc	ra,0xfffff
    8000406c:	144080e7          	jalr	324(ra) # 800031ac <panic>

0000000080004070 <holding>:
    80004070:	00052783          	lw	a5,0(a0)
    80004074:	00079663          	bnez	a5,80004080 <holding+0x10>
    80004078:	00000513          	li	a0,0
    8000407c:	00008067          	ret
    80004080:	fe010113          	addi	sp,sp,-32
    80004084:	00813823          	sd	s0,16(sp)
    80004088:	00913423          	sd	s1,8(sp)
    8000408c:	00113c23          	sd	ra,24(sp)
    80004090:	02010413          	addi	s0,sp,32
    80004094:	01053483          	ld	s1,16(a0)
    80004098:	ffffe097          	auipc	ra,0xffffe
    8000409c:	754080e7          	jalr	1876(ra) # 800027ec <mycpu>
    800040a0:	01813083          	ld	ra,24(sp)
    800040a4:	01013403          	ld	s0,16(sp)
    800040a8:	40a48533          	sub	a0,s1,a0
    800040ac:	00153513          	seqz	a0,a0
    800040b0:	00813483          	ld	s1,8(sp)
    800040b4:	02010113          	addi	sp,sp,32
    800040b8:	00008067          	ret

00000000800040bc <push_off>:
    800040bc:	fe010113          	addi	sp,sp,-32
    800040c0:	00813823          	sd	s0,16(sp)
    800040c4:	00113c23          	sd	ra,24(sp)
    800040c8:	00913423          	sd	s1,8(sp)
    800040cc:	02010413          	addi	s0,sp,32
    800040d0:	100024f3          	csrr	s1,sstatus
    800040d4:	100027f3          	csrr	a5,sstatus
    800040d8:	ffd7f793          	andi	a5,a5,-3
    800040dc:	10079073          	csrw	sstatus,a5
    800040e0:	ffffe097          	auipc	ra,0xffffe
    800040e4:	70c080e7          	jalr	1804(ra) # 800027ec <mycpu>
    800040e8:	07852783          	lw	a5,120(a0)
    800040ec:	02078663          	beqz	a5,80004118 <push_off+0x5c>
    800040f0:	ffffe097          	auipc	ra,0xffffe
    800040f4:	6fc080e7          	jalr	1788(ra) # 800027ec <mycpu>
    800040f8:	07852783          	lw	a5,120(a0)
    800040fc:	01813083          	ld	ra,24(sp)
    80004100:	01013403          	ld	s0,16(sp)
    80004104:	0017879b          	addiw	a5,a5,1
    80004108:	06f52c23          	sw	a5,120(a0)
    8000410c:	00813483          	ld	s1,8(sp)
    80004110:	02010113          	addi	sp,sp,32
    80004114:	00008067          	ret
    80004118:	0014d493          	srli	s1,s1,0x1
    8000411c:	ffffe097          	auipc	ra,0xffffe
    80004120:	6d0080e7          	jalr	1744(ra) # 800027ec <mycpu>
    80004124:	0014f493          	andi	s1,s1,1
    80004128:	06952e23          	sw	s1,124(a0)
    8000412c:	fc5ff06f          	j	800040f0 <push_off+0x34>

0000000080004130 <pop_off>:
    80004130:	ff010113          	addi	sp,sp,-16
    80004134:	00813023          	sd	s0,0(sp)
    80004138:	00113423          	sd	ra,8(sp)
    8000413c:	01010413          	addi	s0,sp,16
    80004140:	ffffe097          	auipc	ra,0xffffe
    80004144:	6ac080e7          	jalr	1708(ra) # 800027ec <mycpu>
    80004148:	100027f3          	csrr	a5,sstatus
    8000414c:	0027f793          	andi	a5,a5,2
    80004150:	04079663          	bnez	a5,8000419c <pop_off+0x6c>
    80004154:	07852783          	lw	a5,120(a0)
    80004158:	02f05a63          	blez	a5,8000418c <pop_off+0x5c>
    8000415c:	fff7871b          	addiw	a4,a5,-1
    80004160:	06e52c23          	sw	a4,120(a0)
    80004164:	00071c63          	bnez	a4,8000417c <pop_off+0x4c>
    80004168:	07c52783          	lw	a5,124(a0)
    8000416c:	00078863          	beqz	a5,8000417c <pop_off+0x4c>
    80004170:	100027f3          	csrr	a5,sstatus
    80004174:	0027e793          	ori	a5,a5,2
    80004178:	10079073          	csrw	sstatus,a5
    8000417c:	00813083          	ld	ra,8(sp)
    80004180:	00013403          	ld	s0,0(sp)
    80004184:	01010113          	addi	sp,sp,16
    80004188:	00008067          	ret
    8000418c:	00001517          	auipc	a0,0x1
    80004190:	10450513          	addi	a0,a0,260 # 80005290 <digits+0x48>
    80004194:	fffff097          	auipc	ra,0xfffff
    80004198:	018080e7          	jalr	24(ra) # 800031ac <panic>
    8000419c:	00001517          	auipc	a0,0x1
    800041a0:	0dc50513          	addi	a0,a0,220 # 80005278 <digits+0x30>
    800041a4:	fffff097          	auipc	ra,0xfffff
    800041a8:	008080e7          	jalr	8(ra) # 800031ac <panic>

00000000800041ac <push_on>:
    800041ac:	fe010113          	addi	sp,sp,-32
    800041b0:	00813823          	sd	s0,16(sp)
    800041b4:	00113c23          	sd	ra,24(sp)
    800041b8:	00913423          	sd	s1,8(sp)
    800041bc:	02010413          	addi	s0,sp,32
    800041c0:	100024f3          	csrr	s1,sstatus
    800041c4:	100027f3          	csrr	a5,sstatus
    800041c8:	0027e793          	ori	a5,a5,2
    800041cc:	10079073          	csrw	sstatus,a5
    800041d0:	ffffe097          	auipc	ra,0xffffe
    800041d4:	61c080e7          	jalr	1564(ra) # 800027ec <mycpu>
    800041d8:	07852783          	lw	a5,120(a0)
    800041dc:	02078663          	beqz	a5,80004208 <push_on+0x5c>
    800041e0:	ffffe097          	auipc	ra,0xffffe
    800041e4:	60c080e7          	jalr	1548(ra) # 800027ec <mycpu>
    800041e8:	07852783          	lw	a5,120(a0)
    800041ec:	01813083          	ld	ra,24(sp)
    800041f0:	01013403          	ld	s0,16(sp)
    800041f4:	0017879b          	addiw	a5,a5,1
    800041f8:	06f52c23          	sw	a5,120(a0)
    800041fc:	00813483          	ld	s1,8(sp)
    80004200:	02010113          	addi	sp,sp,32
    80004204:	00008067          	ret
    80004208:	0014d493          	srli	s1,s1,0x1
    8000420c:	ffffe097          	auipc	ra,0xffffe
    80004210:	5e0080e7          	jalr	1504(ra) # 800027ec <mycpu>
    80004214:	0014f493          	andi	s1,s1,1
    80004218:	06952e23          	sw	s1,124(a0)
    8000421c:	fc5ff06f          	j	800041e0 <push_on+0x34>

0000000080004220 <pop_on>:
    80004220:	ff010113          	addi	sp,sp,-16
    80004224:	00813023          	sd	s0,0(sp)
    80004228:	00113423          	sd	ra,8(sp)
    8000422c:	01010413          	addi	s0,sp,16
    80004230:	ffffe097          	auipc	ra,0xffffe
    80004234:	5bc080e7          	jalr	1468(ra) # 800027ec <mycpu>
    80004238:	100027f3          	csrr	a5,sstatus
    8000423c:	0027f793          	andi	a5,a5,2
    80004240:	04078463          	beqz	a5,80004288 <pop_on+0x68>
    80004244:	07852783          	lw	a5,120(a0)
    80004248:	02f05863          	blez	a5,80004278 <pop_on+0x58>
    8000424c:	fff7879b          	addiw	a5,a5,-1
    80004250:	06f52c23          	sw	a5,120(a0)
    80004254:	07853783          	ld	a5,120(a0)
    80004258:	00079863          	bnez	a5,80004268 <pop_on+0x48>
    8000425c:	100027f3          	csrr	a5,sstatus
    80004260:	ffd7f793          	andi	a5,a5,-3
    80004264:	10079073          	csrw	sstatus,a5
    80004268:	00813083          	ld	ra,8(sp)
    8000426c:	00013403          	ld	s0,0(sp)
    80004270:	01010113          	addi	sp,sp,16
    80004274:	00008067          	ret
    80004278:	00001517          	auipc	a0,0x1
    8000427c:	04050513          	addi	a0,a0,64 # 800052b8 <digits+0x70>
    80004280:	fffff097          	auipc	ra,0xfffff
    80004284:	f2c080e7          	jalr	-212(ra) # 800031ac <panic>
    80004288:	00001517          	auipc	a0,0x1
    8000428c:	01050513          	addi	a0,a0,16 # 80005298 <digits+0x50>
    80004290:	fffff097          	auipc	ra,0xfffff
    80004294:	f1c080e7          	jalr	-228(ra) # 800031ac <panic>

0000000080004298 <__memset>:
    80004298:	ff010113          	addi	sp,sp,-16
    8000429c:	00813423          	sd	s0,8(sp)
    800042a0:	01010413          	addi	s0,sp,16
    800042a4:	1a060e63          	beqz	a2,80004460 <__memset+0x1c8>
    800042a8:	40a007b3          	neg	a5,a0
    800042ac:	0077f793          	andi	a5,a5,7
    800042b0:	00778693          	addi	a3,a5,7
    800042b4:	00b00813          	li	a6,11
    800042b8:	0ff5f593          	andi	a1,a1,255
    800042bc:	fff6071b          	addiw	a4,a2,-1
    800042c0:	1b06e663          	bltu	a3,a6,8000446c <__memset+0x1d4>
    800042c4:	1cd76463          	bltu	a4,a3,8000448c <__memset+0x1f4>
    800042c8:	1a078e63          	beqz	a5,80004484 <__memset+0x1ec>
    800042cc:	00b50023          	sb	a1,0(a0)
    800042d0:	00100713          	li	a4,1
    800042d4:	1ae78463          	beq	a5,a4,8000447c <__memset+0x1e4>
    800042d8:	00b500a3          	sb	a1,1(a0)
    800042dc:	00200713          	li	a4,2
    800042e0:	1ae78a63          	beq	a5,a4,80004494 <__memset+0x1fc>
    800042e4:	00b50123          	sb	a1,2(a0)
    800042e8:	00300713          	li	a4,3
    800042ec:	18e78463          	beq	a5,a4,80004474 <__memset+0x1dc>
    800042f0:	00b501a3          	sb	a1,3(a0)
    800042f4:	00400713          	li	a4,4
    800042f8:	1ae78263          	beq	a5,a4,8000449c <__memset+0x204>
    800042fc:	00b50223          	sb	a1,4(a0)
    80004300:	00500713          	li	a4,5
    80004304:	1ae78063          	beq	a5,a4,800044a4 <__memset+0x20c>
    80004308:	00b502a3          	sb	a1,5(a0)
    8000430c:	00700713          	li	a4,7
    80004310:	18e79e63          	bne	a5,a4,800044ac <__memset+0x214>
    80004314:	00b50323          	sb	a1,6(a0)
    80004318:	00700e93          	li	t4,7
    8000431c:	00859713          	slli	a4,a1,0x8
    80004320:	00e5e733          	or	a4,a1,a4
    80004324:	01059e13          	slli	t3,a1,0x10
    80004328:	01c76e33          	or	t3,a4,t3
    8000432c:	01859313          	slli	t1,a1,0x18
    80004330:	006e6333          	or	t1,t3,t1
    80004334:	02059893          	slli	a7,a1,0x20
    80004338:	40f60e3b          	subw	t3,a2,a5
    8000433c:	011368b3          	or	a7,t1,a7
    80004340:	02859813          	slli	a6,a1,0x28
    80004344:	0108e833          	or	a6,a7,a6
    80004348:	03059693          	slli	a3,a1,0x30
    8000434c:	003e589b          	srliw	a7,t3,0x3
    80004350:	00d866b3          	or	a3,a6,a3
    80004354:	03859713          	slli	a4,a1,0x38
    80004358:	00389813          	slli	a6,a7,0x3
    8000435c:	00f507b3          	add	a5,a0,a5
    80004360:	00e6e733          	or	a4,a3,a4
    80004364:	000e089b          	sext.w	a7,t3
    80004368:	00f806b3          	add	a3,a6,a5
    8000436c:	00e7b023          	sd	a4,0(a5)
    80004370:	00878793          	addi	a5,a5,8
    80004374:	fed79ce3          	bne	a5,a3,8000436c <__memset+0xd4>
    80004378:	ff8e7793          	andi	a5,t3,-8
    8000437c:	0007871b          	sext.w	a4,a5
    80004380:	01d787bb          	addw	a5,a5,t4
    80004384:	0ce88e63          	beq	a7,a4,80004460 <__memset+0x1c8>
    80004388:	00f50733          	add	a4,a0,a5
    8000438c:	00b70023          	sb	a1,0(a4)
    80004390:	0017871b          	addiw	a4,a5,1
    80004394:	0cc77663          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    80004398:	00e50733          	add	a4,a0,a4
    8000439c:	00b70023          	sb	a1,0(a4)
    800043a0:	0027871b          	addiw	a4,a5,2
    800043a4:	0ac77e63          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    800043a8:	00e50733          	add	a4,a0,a4
    800043ac:	00b70023          	sb	a1,0(a4)
    800043b0:	0037871b          	addiw	a4,a5,3
    800043b4:	0ac77663          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    800043b8:	00e50733          	add	a4,a0,a4
    800043bc:	00b70023          	sb	a1,0(a4)
    800043c0:	0047871b          	addiw	a4,a5,4
    800043c4:	08c77e63          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    800043c8:	00e50733          	add	a4,a0,a4
    800043cc:	00b70023          	sb	a1,0(a4)
    800043d0:	0057871b          	addiw	a4,a5,5
    800043d4:	08c77663          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    800043d8:	00e50733          	add	a4,a0,a4
    800043dc:	00b70023          	sb	a1,0(a4)
    800043e0:	0067871b          	addiw	a4,a5,6
    800043e4:	06c77e63          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    800043e8:	00e50733          	add	a4,a0,a4
    800043ec:	00b70023          	sb	a1,0(a4)
    800043f0:	0077871b          	addiw	a4,a5,7
    800043f4:	06c77663          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    800043f8:	00e50733          	add	a4,a0,a4
    800043fc:	00b70023          	sb	a1,0(a4)
    80004400:	0087871b          	addiw	a4,a5,8
    80004404:	04c77e63          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    80004408:	00e50733          	add	a4,a0,a4
    8000440c:	00b70023          	sb	a1,0(a4)
    80004410:	0097871b          	addiw	a4,a5,9
    80004414:	04c77663          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    80004418:	00e50733          	add	a4,a0,a4
    8000441c:	00b70023          	sb	a1,0(a4)
    80004420:	00a7871b          	addiw	a4,a5,10
    80004424:	02c77e63          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    80004428:	00e50733          	add	a4,a0,a4
    8000442c:	00b70023          	sb	a1,0(a4)
    80004430:	00b7871b          	addiw	a4,a5,11
    80004434:	02c77663          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    80004438:	00e50733          	add	a4,a0,a4
    8000443c:	00b70023          	sb	a1,0(a4)
    80004440:	00c7871b          	addiw	a4,a5,12
    80004444:	00c77e63          	bgeu	a4,a2,80004460 <__memset+0x1c8>
    80004448:	00e50733          	add	a4,a0,a4
    8000444c:	00b70023          	sb	a1,0(a4)
    80004450:	00d7879b          	addiw	a5,a5,13
    80004454:	00c7f663          	bgeu	a5,a2,80004460 <__memset+0x1c8>
    80004458:	00f507b3          	add	a5,a0,a5
    8000445c:	00b78023          	sb	a1,0(a5)
    80004460:	00813403          	ld	s0,8(sp)
    80004464:	01010113          	addi	sp,sp,16
    80004468:	00008067          	ret
    8000446c:	00b00693          	li	a3,11
    80004470:	e55ff06f          	j	800042c4 <__memset+0x2c>
    80004474:	00300e93          	li	t4,3
    80004478:	ea5ff06f          	j	8000431c <__memset+0x84>
    8000447c:	00100e93          	li	t4,1
    80004480:	e9dff06f          	j	8000431c <__memset+0x84>
    80004484:	00000e93          	li	t4,0
    80004488:	e95ff06f          	j	8000431c <__memset+0x84>
    8000448c:	00000793          	li	a5,0
    80004490:	ef9ff06f          	j	80004388 <__memset+0xf0>
    80004494:	00200e93          	li	t4,2
    80004498:	e85ff06f          	j	8000431c <__memset+0x84>
    8000449c:	00400e93          	li	t4,4
    800044a0:	e7dff06f          	j	8000431c <__memset+0x84>
    800044a4:	00500e93          	li	t4,5
    800044a8:	e75ff06f          	j	8000431c <__memset+0x84>
    800044ac:	00600e93          	li	t4,6
    800044b0:	e6dff06f          	j	8000431c <__memset+0x84>

00000000800044b4 <__memmove>:
    800044b4:	ff010113          	addi	sp,sp,-16
    800044b8:	00813423          	sd	s0,8(sp)
    800044bc:	01010413          	addi	s0,sp,16
    800044c0:	0e060863          	beqz	a2,800045b0 <__memmove+0xfc>
    800044c4:	fff6069b          	addiw	a3,a2,-1
    800044c8:	0006881b          	sext.w	a6,a3
    800044cc:	0ea5e863          	bltu	a1,a0,800045bc <__memmove+0x108>
    800044d0:	00758713          	addi	a4,a1,7
    800044d4:	00a5e7b3          	or	a5,a1,a0
    800044d8:	40a70733          	sub	a4,a4,a0
    800044dc:	0077f793          	andi	a5,a5,7
    800044e0:	00f73713          	sltiu	a4,a4,15
    800044e4:	00174713          	xori	a4,a4,1
    800044e8:	0017b793          	seqz	a5,a5
    800044ec:	00e7f7b3          	and	a5,a5,a4
    800044f0:	10078863          	beqz	a5,80004600 <__memmove+0x14c>
    800044f4:	00900793          	li	a5,9
    800044f8:	1107f463          	bgeu	a5,a6,80004600 <__memmove+0x14c>
    800044fc:	0036581b          	srliw	a6,a2,0x3
    80004500:	fff8081b          	addiw	a6,a6,-1
    80004504:	02081813          	slli	a6,a6,0x20
    80004508:	01d85893          	srli	a7,a6,0x1d
    8000450c:	00858813          	addi	a6,a1,8
    80004510:	00058793          	mv	a5,a1
    80004514:	00050713          	mv	a4,a0
    80004518:	01088833          	add	a6,a7,a6
    8000451c:	0007b883          	ld	a7,0(a5)
    80004520:	00878793          	addi	a5,a5,8
    80004524:	00870713          	addi	a4,a4,8
    80004528:	ff173c23          	sd	a7,-8(a4)
    8000452c:	ff0798e3          	bne	a5,a6,8000451c <__memmove+0x68>
    80004530:	ff867713          	andi	a4,a2,-8
    80004534:	02071793          	slli	a5,a4,0x20
    80004538:	0207d793          	srli	a5,a5,0x20
    8000453c:	00f585b3          	add	a1,a1,a5
    80004540:	40e686bb          	subw	a3,a3,a4
    80004544:	00f507b3          	add	a5,a0,a5
    80004548:	06e60463          	beq	a2,a4,800045b0 <__memmove+0xfc>
    8000454c:	0005c703          	lbu	a4,0(a1)
    80004550:	00e78023          	sb	a4,0(a5)
    80004554:	04068e63          	beqz	a3,800045b0 <__memmove+0xfc>
    80004558:	0015c603          	lbu	a2,1(a1)
    8000455c:	00100713          	li	a4,1
    80004560:	00c780a3          	sb	a2,1(a5)
    80004564:	04e68663          	beq	a3,a4,800045b0 <__memmove+0xfc>
    80004568:	0025c603          	lbu	a2,2(a1)
    8000456c:	00200713          	li	a4,2
    80004570:	00c78123          	sb	a2,2(a5)
    80004574:	02e68e63          	beq	a3,a4,800045b0 <__memmove+0xfc>
    80004578:	0035c603          	lbu	a2,3(a1)
    8000457c:	00300713          	li	a4,3
    80004580:	00c781a3          	sb	a2,3(a5)
    80004584:	02e68663          	beq	a3,a4,800045b0 <__memmove+0xfc>
    80004588:	0045c603          	lbu	a2,4(a1)
    8000458c:	00400713          	li	a4,4
    80004590:	00c78223          	sb	a2,4(a5)
    80004594:	00e68e63          	beq	a3,a4,800045b0 <__memmove+0xfc>
    80004598:	0055c603          	lbu	a2,5(a1)
    8000459c:	00500713          	li	a4,5
    800045a0:	00c782a3          	sb	a2,5(a5)
    800045a4:	00e68663          	beq	a3,a4,800045b0 <__memmove+0xfc>
    800045a8:	0065c703          	lbu	a4,6(a1)
    800045ac:	00e78323          	sb	a4,6(a5)
    800045b0:	00813403          	ld	s0,8(sp)
    800045b4:	01010113          	addi	sp,sp,16
    800045b8:	00008067          	ret
    800045bc:	02061713          	slli	a4,a2,0x20
    800045c0:	02075713          	srli	a4,a4,0x20
    800045c4:	00e587b3          	add	a5,a1,a4
    800045c8:	f0f574e3          	bgeu	a0,a5,800044d0 <__memmove+0x1c>
    800045cc:	02069613          	slli	a2,a3,0x20
    800045d0:	02065613          	srli	a2,a2,0x20
    800045d4:	fff64613          	not	a2,a2
    800045d8:	00e50733          	add	a4,a0,a4
    800045dc:	00c78633          	add	a2,a5,a2
    800045e0:	fff7c683          	lbu	a3,-1(a5)
    800045e4:	fff78793          	addi	a5,a5,-1
    800045e8:	fff70713          	addi	a4,a4,-1
    800045ec:	00d70023          	sb	a3,0(a4)
    800045f0:	fec798e3          	bne	a5,a2,800045e0 <__memmove+0x12c>
    800045f4:	00813403          	ld	s0,8(sp)
    800045f8:	01010113          	addi	sp,sp,16
    800045fc:	00008067          	ret
    80004600:	02069713          	slli	a4,a3,0x20
    80004604:	02075713          	srli	a4,a4,0x20
    80004608:	00170713          	addi	a4,a4,1
    8000460c:	00e50733          	add	a4,a0,a4
    80004610:	00050793          	mv	a5,a0
    80004614:	0005c683          	lbu	a3,0(a1)
    80004618:	00178793          	addi	a5,a5,1
    8000461c:	00158593          	addi	a1,a1,1
    80004620:	fed78fa3          	sb	a3,-1(a5)
    80004624:	fee798e3          	bne	a5,a4,80004614 <__memmove+0x160>
    80004628:	f89ff06f          	j	800045b0 <__memmove+0xfc>

000000008000462c <__putc>:
    8000462c:	fe010113          	addi	sp,sp,-32
    80004630:	00813823          	sd	s0,16(sp)
    80004634:	00113c23          	sd	ra,24(sp)
    80004638:	02010413          	addi	s0,sp,32
    8000463c:	00050793          	mv	a5,a0
    80004640:	fef40593          	addi	a1,s0,-17
    80004644:	00100613          	li	a2,1
    80004648:	00000513          	li	a0,0
    8000464c:	fef407a3          	sb	a5,-17(s0)
    80004650:	fffff097          	auipc	ra,0xfffff
    80004654:	b3c080e7          	jalr	-1220(ra) # 8000318c <console_write>
    80004658:	01813083          	ld	ra,24(sp)
    8000465c:	01013403          	ld	s0,16(sp)
    80004660:	02010113          	addi	sp,sp,32
    80004664:	00008067          	ret

0000000080004668 <__getc>:
    80004668:	fe010113          	addi	sp,sp,-32
    8000466c:	00813823          	sd	s0,16(sp)
    80004670:	00113c23          	sd	ra,24(sp)
    80004674:	02010413          	addi	s0,sp,32
    80004678:	fe840593          	addi	a1,s0,-24
    8000467c:	00100613          	li	a2,1
    80004680:	00000513          	li	a0,0
    80004684:	fffff097          	auipc	ra,0xfffff
    80004688:	ae8080e7          	jalr	-1304(ra) # 8000316c <console_read>
    8000468c:	fe844503          	lbu	a0,-24(s0)
    80004690:	01813083          	ld	ra,24(sp)
    80004694:	01013403          	ld	s0,16(sp)
    80004698:	02010113          	addi	sp,sp,32
    8000469c:	00008067          	ret

00000000800046a0 <console_handler>:
    800046a0:	fe010113          	addi	sp,sp,-32
    800046a4:	00813823          	sd	s0,16(sp)
    800046a8:	00113c23          	sd	ra,24(sp)
    800046ac:	00913423          	sd	s1,8(sp)
    800046b0:	02010413          	addi	s0,sp,32
    800046b4:	14202773          	csrr	a4,scause
    800046b8:	100027f3          	csrr	a5,sstatus
    800046bc:	0027f793          	andi	a5,a5,2
    800046c0:	06079e63          	bnez	a5,8000473c <console_handler+0x9c>
    800046c4:	00074c63          	bltz	a4,800046dc <console_handler+0x3c>
    800046c8:	01813083          	ld	ra,24(sp)
    800046cc:	01013403          	ld	s0,16(sp)
    800046d0:	00813483          	ld	s1,8(sp)
    800046d4:	02010113          	addi	sp,sp,32
    800046d8:	00008067          	ret
    800046dc:	0ff77713          	andi	a4,a4,255
    800046e0:	00900793          	li	a5,9
    800046e4:	fef712e3          	bne	a4,a5,800046c8 <console_handler+0x28>
    800046e8:	ffffe097          	auipc	ra,0xffffe
    800046ec:	6dc080e7          	jalr	1756(ra) # 80002dc4 <plic_claim>
    800046f0:	00a00793          	li	a5,10
    800046f4:	00050493          	mv	s1,a0
    800046f8:	02f50c63          	beq	a0,a5,80004730 <console_handler+0x90>
    800046fc:	fc0506e3          	beqz	a0,800046c8 <console_handler+0x28>
    80004700:	00050593          	mv	a1,a0
    80004704:	00001517          	auipc	a0,0x1
    80004708:	abc50513          	addi	a0,a0,-1348 # 800051c0 <CONSOLE_STATUS+0x1b0>
    8000470c:	fffff097          	auipc	ra,0xfffff
    80004710:	afc080e7          	jalr	-1284(ra) # 80003208 <__printf>
    80004714:	01013403          	ld	s0,16(sp)
    80004718:	01813083          	ld	ra,24(sp)
    8000471c:	00048513          	mv	a0,s1
    80004720:	00813483          	ld	s1,8(sp)
    80004724:	02010113          	addi	sp,sp,32
    80004728:	ffffe317          	auipc	t1,0xffffe
    8000472c:	6d430067          	jr	1748(t1) # 80002dfc <plic_complete>
    80004730:	fffff097          	auipc	ra,0xfffff
    80004734:	3e0080e7          	jalr	992(ra) # 80003b10 <uartintr>
    80004738:	fddff06f          	j	80004714 <console_handler+0x74>
    8000473c:	00001517          	auipc	a0,0x1
    80004740:	b8450513          	addi	a0,a0,-1148 # 800052c0 <digits+0x78>
    80004744:	fffff097          	auipc	ra,0xfffff
    80004748:	a68080e7          	jalr	-1432(ra) # 800031ac <panic>
	...
