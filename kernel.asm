
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	c3813103          	ld	sp,-968(sp) # 80005c38 <_GLOBAL_OFFSET_TABLE_+0x40>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	215020ef          	jal	ra,80002a30 <start>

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
    80001094:	66c010ef          	jal	ra,80002700 <set_sp>

    call trap_dispatch
    80001098:	694010ef          	jal	ra,8000272c <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	624010ef          	jal	ra,800026c0 <get_sp>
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
    80001158:	00001097          	auipc	ra,0x1
    8000115c:	a9c080e7          	jalr	-1380(ra) # 80001bf4 <_ZN15MemoryAllocator8blockifyEm>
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

        Scheduler::put(t);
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
    80001530:	7947b783          	ld	a5,1940(a5) # 80005cc0 <_ZN7KThread12sleepingHeadE>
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
    8000155c:	77073703          	ld	a4,1904(a4) # 80005cc8 <_ZN7KThread7runningE>
    80001560:	02e6b823          	sd	a4,48(a3)
    running->nextSleeping = tek;
    80001564:	00004717          	auipc	a4,0x4
    80001568:	76473703          	ld	a4,1892(a4) # 80005cc8 <_ZN7KThread7runningE>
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
    8000158c:	7407b023          	sd	zero,1856(a5) # 80005cc8 <_ZN7KThread7runningE>
    Scheduler::yield();
    80001590:	00000097          	auipc	ra,0x0
    80001594:	35c080e7          	jalr	860(ra) # 800018ec <_ZN9Scheduler5yieldEv>
    return 0;
    80001598:	00000513          	li	a0,0
}
    8000159c:	00813083          	ld	ra,8(sp)
    800015a0:	00013403          	ld	s0,0(sp)
    800015a4:	01010113          	addi	sp,sp,16
    800015a8:	00008067          	ret
    if (!ptek) sleepingHead = running;
    800015ac:	00004717          	auipc	a4,0x4
    800015b0:	71470713          	addi	a4,a4,1812 # 80005cc0 <_ZN7KThread12sleepingHeadE>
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
    800015cc:	6f87b783          	ld	a5,1784(a5) # 80005cc0 <_ZN7KThread12sleepingHeadE>
    800015d0:	06078a63          	beqz	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    sleepingHead->sleepTime--;
    800015d4:	0387a703          	lw	a4,56(a5)
    800015d8:	fff7071b          	addiw	a4,a4,-1
    800015dc:	02e7ac23          	sw	a4,56(a5)
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    800015e0:	00004517          	auipc	a0,0x4
    800015e4:	6e053503          	ld	a0,1760(a0) # 80005cc0 <_ZN7KThread12sleepingHeadE>
    800015e8:	04050e63          	beqz	a0,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    800015ec:	03852783          	lw	a5,56(a0)
    800015f0:	04079a63          	bnez	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
void KThread::tryWake() {
    800015f4:	ff010113          	addi	sp,sp,-16
    800015f8:	00113423          	sd	ra,8(sp)
    800015fc:	00813023          	sd	s0,0(sp)
    80001600:	01010413          	addi	s0,sp,16
    80001604:	00c0006f          	j	80001610 <_ZN7KThread7tryWakeEv+0x48>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001608:	03852783          	lw	a5,56(a0)
    8000160c:	02079463          	bnez	a5,80001634 <_ZN7KThread7tryWakeEv+0x6c>
        sleepingHead = sleepingHead->nextSleeping;
    80001610:	03053783          	ld	a5,48(a0)
    80001614:	00004717          	auipc	a4,0x4
    80001618:	6af73623          	sd	a5,1708(a4) # 80005cc0 <_ZN7KThread12sleepingHeadE>
        t->nextSleeping = nullptr;
    8000161c:	02053823          	sd	zero,48(a0)
        Scheduler::put(t);
    80001620:	00000097          	auipc	ra,0x0
    80001624:	248080e7          	jalr	584(ra) # 80001868 <_ZN9Scheduler3putEP7KThread>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001628:	00004517          	auipc	a0,0x4
    8000162c:	69853503          	ld	a0,1688(a0) # 80005cc0 <_ZN7KThread12sleepingHeadE>
    80001630:	fc051ce3          	bnez	a0,80001608 <_ZN7KThread7tryWakeEv+0x40>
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
    80001660:	66c7b783          	ld	a5,1644(a5) # 80005cc8 <_ZN7KThread7runningE>
    80001664:	0087b503          	ld	a0,8(a5)
    80001668:	00000097          	auipc	ra,0x0
    8000166c:	7a0080e7          	jalr	1952(ra) # 80001e08 <_ZN15MemoryAllocator7memFreeEPv>
    80001670:	04051263          	bnez	a0,800016b4 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001674:	00004517          	auipc	a0,0x4
    80001678:	65453503          	ld	a0,1620(a0) # 80005cc8 <_ZN7KThread7runningE>
    8000167c:	00000097          	auipc	ra,0x0
    80001680:	78c080e7          	jalr	1932(ra) # 80001e08 <_ZN15MemoryAllocator7memFreeEPv>
    80001684:	00050493          	mv	s1,a0
    80001688:	02051a63          	bnez	a0,800016bc <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    8000168c:	00004797          	auipc	a5,0x4
    80001690:	6207be23          	sd	zero,1596(a5) # 80005cc8 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001694:	00000097          	auipc	ra,0x0
    80001698:	258080e7          	jalr	600(ra) # 800018ec <_ZN9Scheduler5yieldEv>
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
    800016fc:	4fc080e7          	jalr	1276(ra) # 80001bf4 <_ZN15MemoryAllocator8blockifyEm>
    80001700:	00000097          	auipc	ra,0x0
    80001704:	598080e7          	jalr	1432(ra) # 80001c98 <_ZN15MemoryAllocator8memAllocEm>
    80001708:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    8000170c:	08050a63          	beqz	a0,800017a0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xdc>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    80001710:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    80001714:	fffff7b7          	lui	a5,0xfffff
    80001718:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff8030>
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
    80001778:	0f4080e7          	jalr	244(ra) # 80001868 <_ZN9Scheduler3putEP7KThread>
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

00000000800017a8 <_ZN8KConsole4initEv>:

BoundedBuffer* KConsole::in = nullptr;
BoundedBuffer* KConsole::out = nullptr;
sem_t KConsole::consoleReady = nullptr;

void KConsole::init() {
    800017a8:	fe010113          	addi	sp,sp,-32
    800017ac:	00113c23          	sd	ra,24(sp)
    800017b0:	00813823          	sd	s0,16(sp)
    800017b4:	00913423          	sd	s1,8(sp)
    800017b8:	02010413          	addi	s0,sp,32
    in = BoundedBuffer::create();
    800017bc:	00000097          	auipc	ra,0x0
    800017c0:	1f8080e7          	jalr	504(ra) # 800019b4 <_ZN13BoundedBuffer6createEv>
    800017c4:	00004497          	auipc	s1,0x4
    800017c8:	52448493          	addi	s1,s1,1316 # 80005ce8 <_ZN8KConsole2inE>
    800017cc:	00a4b023          	sd	a0,0(s1)
    out = BoundedBuffer::create();
    800017d0:	00000097          	auipc	ra,0x0
    800017d4:	1e4080e7          	jalr	484(ra) # 800019b4 <_ZN13BoundedBuffer6createEv>
    800017d8:	00a4b423          	sd	a0,8(s1)

    KSemaphore::semOpen(&consoleReady, 0);
    800017dc:	00000593          	li	a1,0
    800017e0:	00004517          	auipc	a0,0x4
    800017e4:	51850513          	addi	a0,a0,1304 # 80005cf8 <_ZN8KConsole12consoleReadyE>
    800017e8:	00000097          	auipc	ra,0x0
    800017ec:	6fc080e7          	jalr	1788(ra) # 80001ee4 <_ZN10KSemaphore7semOpenEPP4_semj>
}
    800017f0:	01813083          	ld	ra,24(sp)
    800017f4:	01013403          	ld	s0,16(sp)
    800017f8:	00813483          	ld	s1,8(sp)
    800017fc:	02010113          	addi	sp,sp,32
    80001800:	00008067          	ret

0000000080001804 <_ZN8KConsole4putcEc>:

void KConsole::putc(char c) {
    80001804:	ff010113          	addi	sp,sp,-16
    80001808:	00113423          	sd	ra,8(sp)
    8000180c:	00813023          	sd	s0,0(sp)
    80001810:	01010413          	addi	s0,sp,16
    80001814:	00050593          	mv	a1,a0
    out->add(c);
    80001818:	00004517          	auipc	a0,0x4
    8000181c:	4d853503          	ld	a0,1240(a0) # 80005cf0 <_ZN8KConsole3outE>
    80001820:	00000097          	auipc	ra,0x0
    80001824:	2b4080e7          	jalr	692(ra) # 80001ad4 <_ZN13BoundedBuffer3addEh>
}
    80001828:	00813083          	ld	ra,8(sp)
    8000182c:	00013403          	ld	s0,0(sp)
    80001830:	01010113          	addi	sp,sp,16
    80001834:	00008067          	ret

0000000080001838 <_ZN8KConsole4getcEv>:

char KConsole::getc() {
    80001838:	ff010113          	addi	sp,sp,-16
    8000183c:	00113423          	sd	ra,8(sp)
    80001840:	00813023          	sd	s0,0(sp)
    80001844:	01010413          	addi	s0,sp,16
    return in->take();
    80001848:	00004517          	auipc	a0,0x4
    8000184c:	4a053503          	ld	a0,1184(a0) # 80005ce8 <_ZN8KConsole2inE>
    80001850:	00000097          	auipc	ra,0x0
    80001854:	314080e7          	jalr	788(ra) # 80001b64 <_ZN13BoundedBuffer4takeEv>
}
    80001858:	00813083          	ld	ra,8(sp)
    8000185c:	00013403          	ld	s0,0(sp)
    80001860:	01010113          	addi	sp,sp,16
    80001864:	00008067          	ret

0000000080001868 <_ZN9Scheduler3putEP7KThread>:
        else KThread::running = KThread::idle;
    }
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    80001868:	ff010113          	addi	sp,sp,-16
    8000186c:	00813423          	sd	s0,8(sp)
    80001870:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    80001874:	02050263          	beqz	a0,80001898 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    80001878:	00004797          	auipc	a5,0x4
    8000187c:	4887b783          	ld	a5,1160(a5) # 80005d00 <_ZN9Scheduler9readyHeadE>
    80001880:	02078263          	beqz	a5,800018a4 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    80001884:	00004797          	auipc	a5,0x4
    80001888:	47c78793          	addi	a5,a5,1148 # 80005d00 <_ZN9Scheduler9readyHeadE>
    8000188c:	0087b703          	ld	a4,8(a5)
    80001890:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    80001894:	00a7b423          	sd	a0,8(a5)
    }
}
    80001898:	00813403          	ld	s0,8(sp)
    8000189c:	01010113          	addi	sp,sp,16
    800018a0:	00008067          	ret
        readyHead = readyTail = t;
    800018a4:	00004797          	auipc	a5,0x4
    800018a8:	45c78793          	addi	a5,a5,1116 # 80005d00 <_ZN9Scheduler9readyHeadE>
    800018ac:	00a7b423          	sd	a0,8(a5)
    800018b0:	00a7b023          	sd	a0,0(a5)
    800018b4:	fe5ff06f          	j	80001898 <_ZN9Scheduler3putEP7KThread+0x30>

00000000800018b8 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800018b8:	ff010113          	addi	sp,sp,-16
    800018bc:	00813423          	sd	s0,8(sp)
    800018c0:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    800018c4:	00004517          	auipc	a0,0x4
    800018c8:	43c53503          	ld	a0,1084(a0) # 80005d00 <_ZN9Scheduler9readyHeadE>
    800018cc:	00050a63          	beqz	a0,800018e0 <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    800018d0:	02053783          	ld	a5,32(a0)
    800018d4:	00004717          	auipc	a4,0x4
    800018d8:	42f73623          	sd	a5,1068(a4) # 80005d00 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    800018dc:	02053023          	sd	zero,32(a0)
    return ret;
}
    800018e0:	00813403          	ld	s0,8(sp)
    800018e4:	01010113          	addi	sp,sp,16
    800018e8:	00008067          	ret

00000000800018ec <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    800018ec:	ff010113          	addi	sp,sp,-16
    800018f0:	00113423          	sd	ra,8(sp)
    800018f4:	00813023          	sd	s0,0(sp)
    800018f8:	01010413          	addi	s0,sp,16
    if (KThread::running != KThread::idle) put(KThread::running);
    800018fc:	00004797          	auipc	a5,0x4
    80001900:	36c7b783          	ld	a5,876(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80001904:	0007b503          	ld	a0,0(a5)
    80001908:	00004797          	auipc	a5,0x4
    8000190c:	3487b783          	ld	a5,840(a5) # 80005c50 <_GLOBAL_OFFSET_TABLE_+0x58>
    80001910:	0007b783          	ld	a5,0(a5)
    80001914:	00f50663          	beq	a0,a5,80001920 <_ZN9Scheduler5yieldEv+0x34>
    80001918:	00000097          	auipc	ra,0x0
    8000191c:	f50080e7          	jalr	-176(ra) # 80001868 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001920:	00000097          	auipc	ra,0x0
    80001924:	f98080e7          	jalr	-104(ra) # 800018b8 <_ZN9Scheduler3getEv>
    80001928:	00004797          	auipc	a5,0x4
    8000192c:	3407b783          	ld	a5,832(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80001930:	00a7b023          	sd	a0,0(a5)
    if (!KThread::running || (KThread::running == KThread::console && !readyHead)) {
    80001934:	04050063          	beqz	a0,80001974 <_ZN9Scheduler5yieldEv+0x88>
    80001938:	00004797          	auipc	a5,0x4
    8000193c:	2e07b783          	ld	a5,736(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x20>
    80001940:	0007b783          	ld	a5,0(a5)
    80001944:	02f50263          	beq	a0,a5,80001968 <_ZN9Scheduler5yieldEv+0x7c>
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001948:	00004797          	auipc	a5,0x4
    8000194c:	3187b783          	ld	a5,792(a5) # 80005c60 <_GLOBAL_OFFSET_TABLE_+0x68>
    80001950:	00200713          	li	a4,2
    80001954:	00e7b023          	sd	a4,0(a5)
}
    80001958:	00813083          	ld	ra,8(sp)
    8000195c:	00013403          	ld	s0,0(sp)
    80001960:	01010113          	addi	sp,sp,16
    80001964:	00008067          	ret
    if (!KThread::running || (KThread::running == KThread::console && !readyHead)) {
    80001968:	00004797          	auipc	a5,0x4
    8000196c:	3987b783          	ld	a5,920(a5) # 80005d00 <_ZN9Scheduler9readyHeadE>
    80001970:	fc079ce3          	bnez	a5,80001948 <_ZN9Scheduler5yieldEv+0x5c>
        if (!KThread::sleepingHead) {
    80001974:	00004797          	auipc	a5,0x4
    80001978:	2d47b783          	ld	a5,724(a5) # 80005c48 <_GLOBAL_OFFSET_TABLE_+0x50>
    8000197c:	0007b783          	ld	a5,0(a5)
    80001980:	02078063          	beqz	a5,800019a0 <_ZN9Scheduler5yieldEv+0xb4>
        else KThread::running = KThread::idle;
    80001984:	00004797          	auipc	a5,0x4
    80001988:	2cc7b783          	ld	a5,716(a5) # 80005c50 <_GLOBAL_OFFSET_TABLE_+0x58>
    8000198c:	0007b703          	ld	a4,0(a5)
    80001990:	00004797          	auipc	a5,0x4
    80001994:	2d87b783          	ld	a5,728(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80001998:	00e7b023          	sd	a4,0(a5)
    8000199c:	fadff06f          	j	80001948 <_ZN9Scheduler5yieldEv+0x5c>
                         "sw t1, (t0)");
    800019a0:	001002b7          	lui	t0,0x100
    800019a4:	00005337          	lui	t1,0x5
    800019a8:	5553031b          	addiw	t1,t1,1365
    800019ac:	0062a023          	sw	t1,0(t0) # 100000 <_entry-0x7ff00000>
    800019b0:	f99ff06f          	j	80001948 <_ZN9Scheduler5yieldEv+0x5c>

00000000800019b4 <_ZN13BoundedBuffer6createEv>:
#include "../../h/kernel/BoundedBuffer.h"

BoundedBuffer* BoundedBuffer::create() {
    800019b4:	fe010113          	addi	sp,sp,-32
    800019b8:	00113c23          	sd	ra,24(sp)
    800019bc:	00813823          	sd	s0,16(sp)
    800019c0:	00913423          	sd	s1,8(sp)
    800019c4:	02010413          	addi	s0,sp,32
    BoundedBuffer* bb = (BoundedBuffer*)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(BoundedBuffer)));
    800019c8:	12000513          	li	a0,288
    800019cc:	00000097          	auipc	ra,0x0
    800019d0:	228080e7          	jalr	552(ra) # 80001bf4 <_ZN15MemoryAllocator8blockifyEm>
    800019d4:	00000097          	auipc	ra,0x0
    800019d8:	2c4080e7          	jalr	708(ra) # 80001c98 <_ZN15MemoryAllocator8memAllocEm>
    800019dc:	00050493          	mv	s1,a0

    if (bb) {
    800019e0:	04050a63          	beqz	a0,80001a34 <_ZN13BoundedBuffer6createEv+0x80>
        bb->head = 0;
    800019e4:	10052c23          	sw	zero,280(a0)
        bb->tail = 0;
    800019e8:	10052e23          	sw	zero,284(a0)
        if (KSemaphore::semOpen(&bb->mutex, 1) ||
    800019ec:	00100593          	li	a1,1
    800019f0:	00000097          	auipc	ra,0x0
    800019f4:	4f4080e7          	jalr	1268(ra) # 80001ee4 <_ZN10KSemaphore7semOpenEPP4_semj>
        KSemaphore::semOpen(&bb->itemAvailable, 0) ||
    800019f8:	02051663          	bnez	a0,80001a24 <_ZN13BoundedBuffer6createEv+0x70>
    800019fc:	00000593          	li	a1,0
    80001a00:	00848513          	addi	a0,s1,8
    80001a04:	00000097          	auipc	ra,0x0
    80001a08:	4e0080e7          	jalr	1248(ra) # 80001ee4 <_ZN10KSemaphore7semOpenEPP4_semj>
        if (KSemaphore::semOpen(&bb->mutex, 1) ||
    80001a0c:	00051c63          	bnez	a0,80001a24 <_ZN13BoundedBuffer6createEv+0x70>
        KSemaphore::semOpen(&bb->spaceAvailable, BUFFER_SIZE)) {
    80001a10:	10000593          	li	a1,256
    80001a14:	01048513          	addi	a0,s1,16
    80001a18:	00000097          	auipc	ra,0x0
    80001a1c:	4cc080e7          	jalr	1228(ra) # 80001ee4 <_ZN10KSemaphore7semOpenEPP4_semj>
        KSemaphore::semOpen(&bb->itemAvailable, 0) ||
    80001a20:	00050a63          	beqz	a0,80001a34 <_ZN13BoundedBuffer6createEv+0x80>
            MemoryAllocator::memFree(bb);
    80001a24:	00048513          	mv	a0,s1
    80001a28:	00000097          	auipc	ra,0x0
    80001a2c:	3e0080e7          	jalr	992(ra) # 80001e08 <_ZN15MemoryAllocator7memFreeEPv>
            bb = nullptr;
    80001a30:	00000493          	li	s1,0
        }
    }
    return bb;
}
    80001a34:	00048513          	mv	a0,s1
    80001a38:	01813083          	ld	ra,24(sp)
    80001a3c:	01013403          	ld	s0,16(sp)
    80001a40:	00813483          	ld	s1,8(sp)
    80001a44:	02010113          	addi	sp,sp,32
    80001a48:	00008067          	ret

0000000080001a4c <_ZN13BoundedBuffer7destroyEPS_>:

int BoundedBuffer::destroy(BoundedBuffer* bb) {
    if (!bb) return -1;
    80001a4c:	06050c63          	beqz	a0,80001ac4 <_ZN13BoundedBuffer7destroyEPS_+0x78>
int BoundedBuffer::destroy(BoundedBuffer* bb) {
    80001a50:	fe010113          	addi	sp,sp,-32
    80001a54:	00113c23          	sd	ra,24(sp)
    80001a58:	00813823          	sd	s0,16(sp)
    80001a5c:	00913423          	sd	s1,8(sp)
    80001a60:	02010413          	addi	s0,sp,32
    80001a64:	00050493          	mv	s1,a0
    if (KSemaphore::semClose(bb->mutex) || KSemaphore::semClose(bb->itemAvailable) || KSemaphore::semClose(bb->spaceAvailable)) return -3;
    80001a68:	00053503          	ld	a0,0(a0)
    80001a6c:	00000097          	auipc	ra,0x0
    80001a70:	4e4080e7          	jalr	1252(ra) # 80001f50 <_ZN10KSemaphore8semCloseEP4_sem>
    80001a74:	04051463          	bnez	a0,80001abc <_ZN13BoundedBuffer7destroyEPS_+0x70>
    80001a78:	0084b503          	ld	a0,8(s1)
    80001a7c:	00000097          	auipc	ra,0x0
    80001a80:	4d4080e7          	jalr	1236(ra) # 80001f50 <_ZN10KSemaphore8semCloseEP4_sem>
    80001a84:	02051c63          	bnez	a0,80001abc <_ZN13BoundedBuffer7destroyEPS_+0x70>
    80001a88:	0104b503          	ld	a0,16(s1)
    80001a8c:	00000097          	auipc	ra,0x0
    80001a90:	4c4080e7          	jalr	1220(ra) # 80001f50 <_ZN10KSemaphore8semCloseEP4_sem>
    80001a94:	02051463          	bnez	a0,80001abc <_ZN13BoundedBuffer7destroyEPS_+0x70>

    if (MemoryAllocator::memFree(bb)) return -2;
    80001a98:	00048513          	mv	a0,s1
    80001a9c:	00000097          	auipc	ra,0x0
    80001aa0:	36c080e7          	jalr	876(ra) # 80001e08 <_ZN15MemoryAllocator7memFreeEPv>
    80001aa4:	02051463          	bnez	a0,80001acc <_ZN13BoundedBuffer7destroyEPS_+0x80>
    return 0;
}
    80001aa8:	01813083          	ld	ra,24(sp)
    80001aac:	01013403          	ld	s0,16(sp)
    80001ab0:	00813483          	ld	s1,8(sp)
    80001ab4:	02010113          	addi	sp,sp,32
    80001ab8:	00008067          	ret
    if (KSemaphore::semClose(bb->mutex) || KSemaphore::semClose(bb->itemAvailable) || KSemaphore::semClose(bb->spaceAvailable)) return -3;
    80001abc:	ffd00513          	li	a0,-3
    80001ac0:	fe9ff06f          	j	80001aa8 <_ZN13BoundedBuffer7destroyEPS_+0x5c>
    if (!bb) return -1;
    80001ac4:	fff00513          	li	a0,-1
}
    80001ac8:	00008067          	ret
    if (MemoryAllocator::memFree(bb)) return -2;
    80001acc:	ffe00513          	li	a0,-2
    80001ad0:	fd9ff06f          	j	80001aa8 <_ZN13BoundedBuffer7destroyEPS_+0x5c>

0000000080001ad4 <_ZN13BoundedBuffer3addEh>:

void BoundedBuffer::add(uint8 data) {
    80001ad4:	fe010113          	addi	sp,sp,-32
    80001ad8:	00113c23          	sd	ra,24(sp)
    80001adc:	00813823          	sd	s0,16(sp)
    80001ae0:	00913423          	sd	s1,8(sp)
    80001ae4:	01213023          	sd	s2,0(sp)
    80001ae8:	02010413          	addi	s0,sp,32
    80001aec:	00050493          	mv	s1,a0
    80001af0:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    80001af4:	01053503          	ld	a0,16(a0)
    80001af8:	00000097          	auipc	ra,0x0
    80001afc:	868080e7          	jalr	-1944(ra) # 80001360 <sem_wait>
    sem_wait(mutex);
    80001b00:	0004b503          	ld	a0,0(s1)
    80001b04:	00000097          	auipc	ra,0x0
    80001b08:	85c080e7          	jalr	-1956(ra) # 80001360 <sem_wait>
    buffer[tail] = data;
    80001b0c:	11c4a783          	lw	a5,284(s1)
    80001b10:	00f48733          	add	a4,s1,a5
    80001b14:	01270c23          	sb	s2,24(a4)
    tail = (tail+1)%BUFFER_SIZE;
    80001b18:	0017879b          	addiw	a5,a5,1
    80001b1c:	41f7d71b          	sraiw	a4,a5,0x1f
    80001b20:	0187571b          	srliw	a4,a4,0x18
    80001b24:	00e787bb          	addw	a5,a5,a4
    80001b28:	0ff7f793          	andi	a5,a5,255
    80001b2c:	40e787bb          	subw	a5,a5,a4
    80001b30:	10f4ae23          	sw	a5,284(s1)
    sem_signal(mutex);
    80001b34:	0004b503          	ld	a0,0(s1)
    80001b38:	00000097          	auipc	ra,0x0
    80001b3c:	874080e7          	jalr	-1932(ra) # 800013ac <sem_signal>
    sem_signal(itemAvailable);
    80001b40:	0084b503          	ld	a0,8(s1)
    80001b44:	00000097          	auipc	ra,0x0
    80001b48:	868080e7          	jalr	-1944(ra) # 800013ac <sem_signal>
}
    80001b4c:	01813083          	ld	ra,24(sp)
    80001b50:	01013403          	ld	s0,16(sp)
    80001b54:	00813483          	ld	s1,8(sp)
    80001b58:	00013903          	ld	s2,0(sp)
    80001b5c:	02010113          	addi	sp,sp,32
    80001b60:	00008067          	ret

0000000080001b64 <_ZN13BoundedBuffer4takeEv>:

uint8 BoundedBuffer::take() {
    80001b64:	fe010113          	addi	sp,sp,-32
    80001b68:	00113c23          	sd	ra,24(sp)
    80001b6c:	00813823          	sd	s0,16(sp)
    80001b70:	00913423          	sd	s1,8(sp)
    80001b74:	01213023          	sd	s2,0(sp)
    80001b78:	02010413          	addi	s0,sp,32
    80001b7c:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    80001b80:	00853503          	ld	a0,8(a0)
    80001b84:	fffff097          	auipc	ra,0xfffff
    80001b88:	7dc080e7          	jalr	2012(ra) # 80001360 <sem_wait>
    sem_wait(mutex);
    80001b8c:	0004b503          	ld	a0,0(s1)
    80001b90:	fffff097          	auipc	ra,0xfffff
    80001b94:	7d0080e7          	jalr	2000(ra) # 80001360 <sem_wait>
    uint8 d = buffer[head];
    80001b98:	1184a783          	lw	a5,280(s1)
    80001b9c:	00f48733          	add	a4,s1,a5
    80001ba0:	01874903          	lbu	s2,24(a4)
    head = (head+1)%BUFFER_SIZE;
    80001ba4:	0017879b          	addiw	a5,a5,1
    80001ba8:	41f7d71b          	sraiw	a4,a5,0x1f
    80001bac:	0187571b          	srliw	a4,a4,0x18
    80001bb0:	00e787bb          	addw	a5,a5,a4
    80001bb4:	0ff7f793          	andi	a5,a5,255
    80001bb8:	40e787bb          	subw	a5,a5,a4
    80001bbc:	10f4ac23          	sw	a5,280(s1)
    sem_signal(mutex);
    80001bc0:	0004b503          	ld	a0,0(s1)
    80001bc4:	fffff097          	auipc	ra,0xfffff
    80001bc8:	7e8080e7          	jalr	2024(ra) # 800013ac <sem_signal>
    sem_signal(spaceAvailable);
    80001bcc:	0104b503          	ld	a0,16(s1)
    80001bd0:	fffff097          	auipc	ra,0xfffff
    80001bd4:	7dc080e7          	jalr	2012(ra) # 800013ac <sem_signal>
    return d;
}
    80001bd8:	00090513          	mv	a0,s2
    80001bdc:	01813083          	ld	ra,24(sp)
    80001be0:	01013403          	ld	s0,16(sp)
    80001be4:	00813483          	ld	s1,8(sp)
    80001be8:	00013903          	ld	s2,0(sp)
    80001bec:	02010113          	addi	sp,sp,32
    80001bf0:	00008067          	ret

0000000080001bf4 <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001bf4:	ff010113          	addi	sp,sp,-16
    80001bf8:	00813423          	sd	s0,8(sp)
    80001bfc:	01010413          	addi	s0,sp,16
    return (size + 16 + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE; // 16 bajtova dodatnih za header
    80001c00:	04f50513          	addi	a0,a0,79
}
    80001c04:	00655513          	srli	a0,a0,0x6
    80001c08:	00813403          	ld	s0,8(sp)
    80001c0c:	01010113          	addi	sp,sp,16
    80001c10:	00008067          	ret

0000000080001c14 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    80001c14:	ff010113          	addi	sp,sp,-16
    80001c18:	00813423          	sd	s0,8(sp)
    80001c1c:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001c20:	00004797          	auipc	a5,0x4
    80001c24:	ff07b783          	ld	a5,-16(a5) # 80005c10 <_GLOBAL_OFFSET_TABLE_+0x18>
    80001c28:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001c2c:	00004717          	auipc	a4,0x4
    80001c30:	02c73703          	ld	a4,44(a4) # 80005c58 <_GLOBAL_OFFSET_TABLE_+0x60>
    80001c34:	00073703          	ld	a4,0(a4)
    80001c38:	40f70733          	sub	a4,a4,a5
    80001c3c:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    80001c40:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    80001c44:	00004717          	auipc	a4,0x4
    80001c48:	0cf73623          	sd	a5,204(a4) # 80005d10 <_ZN15MemoryAllocator6fmHeadE>
}
    80001c4c:	00813403          	ld	s0,8(sp)
    80001c50:	01010113          	addi	sp,sp,16
    80001c54:	00008067          	ret

0000000080001c58 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    80001c58:	ff010113          	addi	sp,sp,-16
    80001c5c:	00813423          	sd	s0,8(sp)
    80001c60:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    80001c64:	02050463          	beqz	a0,80001c8c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    80001c68:	02058263          	beqz	a1,80001c8c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    80001c6c:	00053783          	ld	a5,0(a0)
    80001c70:	00f50733          	add	a4,a0,a5
    80001c74:	00b71c63          	bne	a4,a1,80001c8c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    80001c78:	0085b703          	ld	a4,8(a1)
    80001c7c:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    80001c80:	0005b703          	ld	a4,0(a1)
    80001c84:	00e787b3          	add	a5,a5,a4
    80001c88:	00f53023          	sd	a5,0(a0)
}
    80001c8c:	00813403          	ld	s0,8(sp)
    80001c90:	01010113          	addi	sp,sp,16
    80001c94:	00008067          	ret

0000000080001c98 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    80001c98:	fd010113          	addi	sp,sp,-48
    80001c9c:	02113423          	sd	ra,40(sp)
    80001ca0:	02813023          	sd	s0,32(sp)
    80001ca4:	00913c23          	sd	s1,24(sp)
    80001ca8:	01213823          	sd	s2,16(sp)
    80001cac:	01313423          	sd	s3,8(sp)
    80001cb0:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001cb4:	10050663          	beqz	a0,80001dc0 <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001cb8:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    80001cbc:	00004797          	auipc	a5,0x4
    80001cc0:	0547b783          	ld	a5,84(a5) # 80005d10 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001cc4:	00004717          	auipc	a4,0x4
    80001cc8:	f9473703          	ld	a4,-108(a4) # 80005c58 <_GLOBAL_OFFSET_TABLE_+0x60>
    80001ccc:	00073683          	ld	a3,0(a4)
    80001cd0:	00004717          	auipc	a4,0x4
    80001cd4:	f4073703          	ld	a4,-192(a4) # 80005c10 <_GLOBAL_OFFSET_TABLE_+0x18>
    80001cd8:	00073703          	ld	a4,0(a4)
    80001cdc:	40e686b3          	sub	a3,a3,a4
    80001ce0:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001ce4:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    80001ce8:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001cec:	00000613          	li	a2,0
    80001cf0:	00c0006f          	j	80001cfc <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001cf4:	00078613          	mv	a2,a5
        fm = fm->next;
    80001cf8:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001cfc:	02078263          	beqz	a5,80001d20 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001d00:	0007b703          	ld	a4,0(a5)
    80001d04:	fe9768e3          	bltu	a4,s1,80001cf4 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    80001d08:	40970733          	sub	a4,a4,s1
    80001d0c:	fed774e3          	bgeu	a4,a3,80001cf4 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    80001d10:	00060513          	mv	a0,a2
            best_fit = fm;
    80001d14:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    80001d18:	00070693          	mv	a3,a4
    80001d1c:	fd9ff06f          	j	80001cf4 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    80001d20:	06090a63          	beqz	s2,80001d94 <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001d24:	00f00793          	li	a5,15
    80001d28:	02d7e263          	bltu	a5,a3,80001d4c <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    80001d2c:	00050863          	beqz	a0,80001d3c <_ZN15MemoryAllocator8memAllocEm+0xa4>
    80001d30:	00893783          	ld	a5,8(s2)
    80001d34:	00f53423          	sd	a5,8(a0)
    80001d38:	0480006f          	j	80001d80 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    80001d3c:	00893783          	ld	a5,8(s2)
    80001d40:	00004717          	auipc	a4,0x4
    80001d44:	fcf73823          	sd	a5,-48(a4) # 80005d10 <_ZN15MemoryAllocator6fmHeadE>
    80001d48:	0380006f          	j	80001d80 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    80001d4c:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    80001d50:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    80001d54:	06050063          	beqz	a0,80001db4 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    80001d58:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    80001d5c:	00893783          	ld	a5,8(s2)
    80001d60:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    80001d64:	00098593          	mv	a1,s3
    80001d68:	00000097          	auipc	ra,0x0
    80001d6c:	ef0080e7          	jalr	-272(ra) # 80001c58 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    80001d70:	0089b583          	ld	a1,8(s3)
    80001d74:	00098513          	mv	a0,s3
    80001d78:	00000097          	auipc	ra,0x0
    80001d7c:	ee0080e7          	jalr	-288(ra) # 80001c58 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    80001d80:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    80001d84:	00003797          	auipc	a5,0x3
    80001d88:	29c7b783          	ld	a5,668(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001d8c:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    80001d90:	01090913          	addi	s2,s2,16
    return alloc;
}
    80001d94:	00090513          	mv	a0,s2
    80001d98:	02813083          	ld	ra,40(sp)
    80001d9c:	02013403          	ld	s0,32(sp)
    80001da0:	01813483          	ld	s1,24(sp)
    80001da4:	01013903          	ld	s2,16(sp)
    80001da8:	00813983          	ld	s3,8(sp)
    80001dac:	03010113          	addi	sp,sp,48
    80001db0:	00008067          	ret
        else fmHead = remainder;
    80001db4:	00004797          	auipc	a5,0x4
    80001db8:	f537be23          	sd	s3,-164(a5) # 80005d10 <_ZN15MemoryAllocator6fmHeadE>
    80001dbc:	fa1ff06f          	j	80001d5c <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001dc0:	00000913          	li	s2,0
    80001dc4:	fd1ff06f          	j	80001d94 <_ZN15MemoryAllocator8memAllocEm+0xfc>

0000000080001dc8 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001dc8:	ff010113          	addi	sp,sp,-16
    80001dcc:	00113423          	sd	ra,8(sp)
    80001dd0:	00813023          	sd	s0,0(sp)
    80001dd4:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    80001dd8:	00001537          	lui	a0,0x1
    80001ddc:	00000097          	auipc	ra,0x0
    80001de0:	e18080e7          	jalr	-488(ra) # 80001bf4 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001de4:	00000097          	auipc	ra,0x0
    80001de8:	eb4080e7          	jalr	-332(ra) # 80001c98 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    80001dec:	ff053783          	ld	a5,-16(a0) # ff0 <_entry-0x7ffff010>
    80001df0:	00f50533          	add	a0,a0,a5
}
    80001df4:	ff050513          	addi	a0,a0,-16
    80001df8:	00813083          	ld	ra,8(sp)
    80001dfc:	00013403          	ld	s0,0(sp)
    80001e00:	01010113          	addi	sp,sp,16
    80001e04:	00008067          	ret

0000000080001e08 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001e08:	0a050e63          	beqz	a0,80001ec4 <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    80001e0c:	ff853703          	ld	a4,-8(a0)
    80001e10:	00003797          	auipc	a5,0x3
    80001e14:	2107b783          	ld	a5,528(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001e18:	0af71a63          	bne	a4,a5,80001ecc <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    80001e1c:	fe010113          	addi	sp,sp,-32
    80001e20:	00113c23          	sd	ra,24(sp)
    80001e24:	00813823          	sd	s0,16(sp)
    80001e28:	00913423          	sd	s1,8(sp)
    80001e2c:	01213023          	sd	s2,0(sp)
    80001e30:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    80001e34:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    80001e38:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    80001e3c:	00004597          	auipc	a1,0x4
    80001e40:	ed45b583          	ld	a1,-300(a1) # 80005d10 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001e44:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    80001e48:	00058a63          	beqz	a1,80001e5c <_ZN15MemoryAllocator7memFreeEPv+0x54>
    80001e4c:	0095f863          	bgeu	a1,s1,80001e5c <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    80001e50:	00058913          	mv	s2,a1
        fm = fm->next;
    80001e54:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    80001e58:	ff1ff06f          	j	80001e48 <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001e5c:	00f487b3          	add	a5,s1,a5
    80001e60:	00004717          	auipc	a4,0x4
    80001e64:	df873703          	ld	a4,-520(a4) # 80005c58 <_GLOBAL_OFFSET_TABLE_+0x60>
    80001e68:	00073703          	ld	a4,0(a4)
    80001e6c:	06f76463          	bltu	a4,a5,80001ed4 <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    80001e70:	06f5e663          	bltu	a1,a5,80001edc <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    80001e74:	04090263          	beqz	s2,80001eb8 <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    80001e78:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    80001e7c:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    80001e80:	00048513          	mv	a0,s1
    80001e84:	00000097          	auipc	ra,0x0
    80001e88:	dd4080e7          	jalr	-556(ra) # 80001c58 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    80001e8c:	00048593          	mv	a1,s1
    80001e90:	00090513          	mv	a0,s2
    80001e94:	00000097          	auipc	ra,0x0
    80001e98:	dc4080e7          	jalr	-572(ra) # 80001c58 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001e9c:	00000513          	li	a0,0
    80001ea0:	01813083          	ld	ra,24(sp)
    80001ea4:	01013403          	ld	s0,16(sp)
    80001ea8:	00813483          	ld	s1,8(sp)
    80001eac:	00013903          	ld	s2,0(sp)
    80001eb0:	02010113          	addi	sp,sp,32
    80001eb4:	00008067          	ret
    else fmHead = new_fm;
    80001eb8:	00004797          	auipc	a5,0x4
    80001ebc:	e497bc23          	sd	s1,-424(a5) # 80005d10 <_ZN15MemoryAllocator6fmHeadE>
    80001ec0:	fbdff06f          	j	80001e7c <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    80001ec4:	fff00513          	li	a0,-1
    80001ec8:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001ecc:	ffe00513          	li	a0,-2
    80001ed0:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001ed4:	ffd00513          	li	a0,-3
    80001ed8:	fc9ff06f          	j	80001ea0 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001edc:	ffd00513          	li	a0,-3
    80001ee0:	fc1ff06f          	j	80001ea0 <_ZN15MemoryAllocator7memFreeEPv+0x98>

0000000080001ee4 <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001ee4:	fe010113          	addi	sp,sp,-32
    80001ee8:	00113c23          	sd	ra,24(sp)
    80001eec:	00813823          	sd	s0,16(sp)
    80001ef0:	00913423          	sd	s1,8(sp)
    80001ef4:	01213023          	sd	s2,0(sp)
    80001ef8:	02010413          	addi	s0,sp,32
    80001efc:	00050493          	mv	s1,a0
    80001f00:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    80001f04:	01800513          	li	a0,24
    80001f08:	00000097          	auipc	ra,0x0
    80001f0c:	cec080e7          	jalr	-788(ra) # 80001bf4 <_ZN15MemoryAllocator8blockifyEm>
    80001f10:	00000097          	auipc	ra,0x0
    80001f14:	d88080e7          	jalr	-632(ra) # 80001c98 <_ZN15MemoryAllocator8memAllocEm>
    80001f18:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001f1c:	02050663          	beqz	a0,80001f48 <_ZN10KSemaphore7semOpenEPP4_semj+0x64>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001f20:	01252023          	sw	s2,0(a0)
    s->blockedHead = nullptr;
    80001f24:	00053423          	sd	zero,8(a0)
    s->blockedTail = nullptr;
    80001f28:	00053823          	sd	zero,16(a0)
    return 0;
    80001f2c:	00000513          	li	a0,0
}
    80001f30:	01813083          	ld	ra,24(sp)
    80001f34:	01013403          	ld	s0,16(sp)
    80001f38:	00813483          	ld	s1,8(sp)
    80001f3c:	00013903          	ld	s2,0(sp)
    80001f40:	02010113          	addi	sp,sp,32
    80001f44:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001f48:	fff00513          	li	a0,-1
    80001f4c:	fe5ff06f          	j	80001f30 <_ZN10KSemaphore7semOpenEPP4_semj+0x4c>

0000000080001f50 <_ZN10KSemaphore8semCloseEP4_sem>:

int KSemaphore::semClose(sem_t handle) {
    80001f50:	fe010113          	addi	sp,sp,-32
    80001f54:	00113c23          	sd	ra,24(sp)
    80001f58:	00813823          	sd	s0,16(sp)
    80001f5c:	00913423          	sd	s1,8(sp)
    80001f60:	02010413          	addi	s0,sp,32
    80001f64:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001f68:	00000097          	auipc	ra,0x0
    80001f6c:	ea0080e7          	jalr	-352(ra) # 80001e08 <_ZN15MemoryAllocator7memFreeEPv>
    80001f70:	02051263          	bnez	a0,80001f94 <_ZN10KSemaphore8semCloseEP4_sem+0x44>
    *(uint64*)handle = 0xDEAD;
    80001f74:	0000e7b7          	lui	a5,0xe
    80001f78:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80001f7c:	00f4b023          	sd	a5,0(s1)
    return 0;
}
    80001f80:	01813083          	ld	ra,24(sp)
    80001f84:	01013403          	ld	s0,16(sp)
    80001f88:	00813483          	ld	s1,8(sp)
    80001f8c:	02010113          	addi	sp,sp,32
    80001f90:	00008067          	ret
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001f94:	fff00513          	li	a0,-1
    80001f98:	fe9ff06f          	j	80001f80 <_ZN10KSemaphore8semCloseEP4_sem+0x30>

0000000080001f9c <_ZN10KSemaphore5blockEv>:
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    80001f9c:	ff010113          	addi	sp,sp,-16
    80001fa0:	00113423          	sd	ra,8(sp)
    80001fa4:	00813023          	sd	s0,0(sp)
    80001fa8:	01010413          	addi	s0,sp,16
    if (blockedHead == nullptr) {
    80001fac:	00853783          	ld	a5,8(a0)
    80001fb0:	04078463          	beqz	a5,80001ff8 <_ZN10KSemaphore5blockEv+0x5c>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001fb4:	01053783          	ld	a5,16(a0)
    80001fb8:	00004717          	auipc	a4,0x4
    80001fbc:	cb073703          	ld	a4,-848(a4) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80001fc0:	00073703          	ld	a4,0(a4)
    80001fc4:	02e7b423          	sd	a4,40(a5)
        blockedTail = blockedTail->nextBlocked;
    80001fc8:	01053783          	ld	a5,16(a0)
    80001fcc:	0287b783          	ld	a5,40(a5)
    80001fd0:	00f53823          	sd	a5,16(a0)
    }
    KThread::running = nullptr;
    80001fd4:	00004797          	auipc	a5,0x4
    80001fd8:	c947b783          	ld	a5,-876(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80001fdc:	0007b023          	sd	zero,0(a5)
    Scheduler::yield();
    80001fe0:	00000097          	auipc	ra,0x0
    80001fe4:	90c080e7          	jalr	-1780(ra) # 800018ec <_ZN9Scheduler5yieldEv>
}
    80001fe8:	00813083          	ld	ra,8(sp)
    80001fec:	00013403          	ld	s0,0(sp)
    80001ff0:	01010113          	addi	sp,sp,16
    80001ff4:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001ff8:	00004797          	auipc	a5,0x4
    80001ffc:	c707b783          	ld	a5,-912(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80002000:	0007b783          	ld	a5,0(a5)
    80002004:	00f53423          	sd	a5,8(a0)
    80002008:	00f53823          	sd	a5,16(a0)
    8000200c:	fc9ff06f          	j	80001fd4 <_ZN10KSemaphore5blockEv+0x38>

0000000080002010 <_ZN10KSemaphore4waitEv>:
    if (val <= 0) {
    80002010:	00052783          	lw	a5,0(a0)
    80002014:	00f05a63          	blez	a5,80002028 <_ZN10KSemaphore4waitEv+0x18>
    else val--;
    80002018:	fff7879b          	addiw	a5,a5,-1
    8000201c:	00f52023          	sw	a5,0(a0)
}
    80002020:	00000513          	li	a0,0
    80002024:	00008067          	ret
int KSemaphore::wait() {
    80002028:	ff010113          	addi	sp,sp,-16
    8000202c:	00113423          	sd	ra,8(sp)
    80002030:	00813023          	sd	s0,0(sp)
    80002034:	01010413          	addi	s0,sp,16
        KThread::running->blockedWaiting = 1;
    80002038:	00004797          	auipc	a5,0x4
    8000203c:	c307b783          	ld	a5,-976(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80002040:	0007b783          	ld	a5,0(a5)
    80002044:	00100713          	li	a4,1
    80002048:	02e7ae23          	sw	a4,60(a5)
        block();
    8000204c:	00000097          	auipc	ra,0x0
    80002050:	f50080e7          	jalr	-176(ra) # 80001f9c <_ZN10KSemaphore5blockEv>
}
    80002054:	00000513          	li	a0,0
    80002058:	00813083          	ld	ra,8(sp)
    8000205c:	00013403          	ld	s0,0(sp)
    80002060:	01010113          	addi	sp,sp,16
    80002064:	00008067          	ret

0000000080002068 <_ZN10KSemaphore5waitNEj>:
    if (val < (int)n) {
    80002068:	00052783          	lw	a5,0(a0)
    8000206c:	0005871b          	sext.w	a4,a1
    80002070:	00e7ca63          	blt	a5,a4,80002084 <_ZN10KSemaphore5waitNEj+0x1c>
    else val -= n;
    80002074:	40b785bb          	subw	a1,a5,a1
    80002078:	00b52023          	sw	a1,0(a0)
}
    8000207c:	00000513          	li	a0,0
    80002080:	00008067          	ret
int KSemaphore::waitN(unsigned n) {
    80002084:	ff010113          	addi	sp,sp,-16
    80002088:	00113423          	sd	ra,8(sp)
    8000208c:	00813023          	sd	s0,0(sp)
    80002090:	01010413          	addi	s0,sp,16
        KThread::running->blockedWaiting = n;
    80002094:	00004797          	auipc	a5,0x4
    80002098:	bd47b783          	ld	a5,-1068(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    8000209c:	0007b783          	ld	a5,0(a5)
    800020a0:	02b7ae23          	sw	a1,60(a5)
        block();
    800020a4:	00000097          	auipc	ra,0x0
    800020a8:	ef8080e7          	jalr	-264(ra) # 80001f9c <_ZN10KSemaphore5blockEv>
}
    800020ac:	00000513          	li	a0,0
    800020b0:	00813083          	ld	ra,8(sp)
    800020b4:	00013403          	ld	s0,0(sp)
    800020b8:	01010113          	addi	sp,sp,16
    800020bc:	00008067          	ret

00000000800020c0 <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    800020c0:	fd010113          	addi	sp,sp,-48
    800020c4:	02113423          	sd	ra,40(sp)
    800020c8:	02813023          	sd	s0,32(sp)
    800020cc:	00913c23          	sd	s1,24(sp)
    800020d0:	01213823          	sd	s2,16(sp)
    800020d4:	01313423          	sd	s3,8(sp)
    800020d8:	03010413          	addi	s0,sp,48
    800020dc:	00050913          	mv	s2,a0
    KThread* tek = blockedHead;
    800020e0:	00853483          	ld	s1,8(a0)
    KThread* ptek = nullptr;
    800020e4:	00000993          	li	s3,0
    800020e8:	0340006f          	j	8000211c <_ZN10KSemaphore7unblockEv+0x5c>
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
    800020ec:	40e787bb          	subw	a5,a5,a4
    800020f0:	00f92023          	sw	a5,0(s2)
            Scheduler::put(tek);
    800020f4:	00048513          	mv	a0,s1
    800020f8:	fffff097          	auipc	ra,0xfffff
    800020fc:	770080e7          	jalr	1904(ra) # 80001868 <_ZN9Scheduler3putEP7KThread>
            if (!ptek) blockedHead = tek->nextBlocked;
    80002100:	04098063          	beqz	s3,80002140 <_ZN10KSemaphore7unblockEv+0x80>
            else ptek->nextBlocked = tek->nextBlocked;
    80002104:	0284b783          	ld	a5,40(s1)
    80002108:	02f9b423          	sd	a5,40(s3)
            KThread* t = tek;
            tek = tek->nextBlocked;
    8000210c:	0284b783          	ld	a5,40(s1)
            t->nextBlocked = nullptr;
    80002110:	0204b423          	sd	zero,40(s1)
            t->blockedWaiting = 0;
    80002114:	0204ae23          	sw	zero,60(s1)
            tek = tek->nextBlocked;
    80002118:	00078493          	mv	s1,a5
    while (tek && val > 0) {
    8000211c:	02048863          	beqz	s1,8000214c <_ZN10KSemaphore7unblockEv+0x8c>
    80002120:	00092783          	lw	a5,0(s2)
    80002124:	02f05463          	blez	a5,8000214c <_ZN10KSemaphore7unblockEv+0x8c>
        if ((int)tek->blockedWaiting <= val) {
    80002128:	03c4a703          	lw	a4,60(s1)
    8000212c:	0007069b          	sext.w	a3,a4
    80002130:	fad7dee3          	bge	a5,a3,800020ec <_ZN10KSemaphore7unblockEv+0x2c>
        }
        else {
            ptek = tek;
    80002134:	00048993          	mv	s3,s1
            tek = tek->nextBlocked;
    80002138:	0284b483          	ld	s1,40(s1)
    8000213c:	fe1ff06f          	j	8000211c <_ZN10KSemaphore7unblockEv+0x5c>
            if (!ptek) blockedHead = tek->nextBlocked;
    80002140:	0284b783          	ld	a5,40(s1)
    80002144:	00f93423          	sd	a5,8(s2)
    80002148:	fc5ff06f          	j	8000210c <_ZN10KSemaphore7unblockEv+0x4c>
        }
    }
}
    8000214c:	02813083          	ld	ra,40(sp)
    80002150:	02013403          	ld	s0,32(sp)
    80002154:	01813483          	ld	s1,24(sp)
    80002158:	01013903          	ld	s2,16(sp)
    8000215c:	00813983          	ld	s3,8(sp)
    80002160:	03010113          	addi	sp,sp,48
    80002164:	00008067          	ret

0000000080002168 <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80002168:	ff010113          	addi	sp,sp,-16
    8000216c:	00113423          	sd	ra,8(sp)
    80002170:	00813023          	sd	s0,0(sp)
    80002174:	01010413          	addi	s0,sp,16
    val++;
    80002178:	00052703          	lw	a4,0(a0)
    8000217c:	0017071b          	addiw	a4,a4,1
    80002180:	00e52023          	sw	a4,0(a0)
    unblock();
    80002184:	00000097          	auipc	ra,0x0
    80002188:	f3c080e7          	jalr	-196(ra) # 800020c0 <_ZN10KSemaphore7unblockEv>
}
    8000218c:	00000513          	li	a0,0
    80002190:	00813083          	ld	ra,8(sp)
    80002194:	00013403          	ld	s0,0(sp)
    80002198:	01010113          	addi	sp,sp,16
    8000219c:	00008067          	ret

00000000800021a0 <_ZN10KSemaphore7signalNEj>:
int KSemaphore::signalN(unsigned n) {
    800021a0:	ff010113          	addi	sp,sp,-16
    800021a4:	00113423          	sd	ra,8(sp)
    800021a8:	00813023          	sd	s0,0(sp)
    800021ac:	01010413          	addi	s0,sp,16
    val += n;
    800021b0:	00052703          	lw	a4,0(a0)
    800021b4:	00b7073b          	addw	a4,a4,a1
    800021b8:	00e52023          	sw	a4,0(a0)
    unblock();
    800021bc:	00000097          	auipc	ra,0x0
    800021c0:	f04080e7          	jalr	-252(ra) # 800020c0 <_ZN10KSemaphore7unblockEv>
}
    800021c4:	00000513          	li	a0,0
    800021c8:	00813083          	ld	ra,8(sp)
    800021cc:	00013403          	ld	s0,0(sp)
    800021d0:	01010113          	addi	sp,sp,16
    800021d4:	00008067          	ret

00000000800021d8 <_Z1aPv>:
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    800021d8:	fe010113          	addi	sp,sp,-32
    800021dc:	00113c23          	sd	ra,24(sp)
    800021e0:	00813823          	sd	s0,16(sp)
    800021e4:	00913423          	sd	s1,8(sp)
    800021e8:	01213023          	sd	s2,0(sp)
    800021ec:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    800021f0:	00000913          	li	s2,0
    800021f4:	00400793          	li	a5,4
    800021f8:	0927c463          	blt	a5,s2,80002280 <_Z1aPv+0xa8>
        sem_wait(zReady);
    800021fc:	00004497          	auipc	s1,0x4
    80002200:	b1c48493          	addi	s1,s1,-1252 # 80005d18 <_ZL6zReady>
    80002204:	0004b503          	ld	a0,0(s1)
    80002208:	fffff097          	auipc	ra,0xfffff
    8000220c:	158080e7          	jalr	344(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    80002210:	0084b503          	ld	a0,8(s1)
    80002214:	fffff097          	auipc	ra,0xfffff
    80002218:	14c080e7          	jalr	332(ra) # 80001360 <sem_wait>
        x = i;
    8000221c:	0124a823          	sw	s2,16(s1)
        y = 10;
    80002220:	00a00793          	li	a5,10
    80002224:	00f4aa23          	sw	a5,20(s1)
        __putc('x');
    80002228:	07800513          	li	a0,120
    8000222c:	00003097          	auipc	ra,0x3
    80002230:	8c0080e7          	jalr	-1856(ra) # 80004aec <__putc>
        __putc(x+48);
    80002234:	0104a503          	lw	a0,16(s1)
    80002238:	0305051b          	addiw	a0,a0,48
    8000223c:	0ff57513          	andi	a0,a0,255
    80002240:	00003097          	auipc	ra,0x3
    80002244:	8ac080e7          	jalr	-1876(ra) # 80004aec <__putc>
        __putc('\n');
    80002248:	00a00513          	li	a0,10
    8000224c:	00003097          	auipc	ra,0x3
    80002250:	8a0080e7          	jalr	-1888(ra) # 80004aec <__putc>
        time_sleep(2);
    80002254:	00200513          	li	a0,2
    80002258:	fffff097          	auipc	ra,0xfffff
    8000225c:	240080e7          	jalr	576(ra) # 80001498 <time_sleep>
        sem_signal(mutex);
    80002260:	0084b503          	ld	a0,8(s1)
    80002264:	fffff097          	auipc	ra,0xfffff
    80002268:	148080e7          	jalr	328(ra) # 800013ac <sem_signal>
        sem_signal(xyReady);
    8000226c:	0184b503          	ld	a0,24(s1)
    80002270:	fffff097          	auipc	ra,0xfffff
    80002274:	13c080e7          	jalr	316(ra) # 800013ac <sem_signal>
    for (int i = 0; i < 5; i++) {
    80002278:	0019091b          	addiw	s2,s2,1
    8000227c:	f79ff06f          	j	800021f4 <_Z1aPv+0x1c>
    }
    sem_signal_n(finished, 2);
    80002280:	00200593          	li	a1,2
    80002284:	00004517          	auipc	a0,0x4
    80002288:	ab453503          	ld	a0,-1356(a0) # 80005d38 <_ZL8finished>
    8000228c:	fffff097          	auipc	ra,0xfffff
    80002290:	1bc080e7          	jalr	444(ra) # 80001448 <sem_signal_n>
}
    80002294:	01813083          	ld	ra,24(sp)
    80002298:	01013403          	ld	s0,16(sp)
    8000229c:	00813483          	ld	s1,8(sp)
    800022a0:	00013903          	ld	s2,0(sp)
    800022a4:	02010113          	addi	sp,sp,32
    800022a8:	00008067          	ret

00000000800022ac <_Z1bPv>:

void b(void*) {
    800022ac:	fe010113          	addi	sp,sp,-32
    800022b0:	00113c23          	sd	ra,24(sp)
    800022b4:	00813823          	sd	s0,16(sp)
    800022b8:	00913423          	sd	s1,8(sp)
    800022bc:	01213023          	sd	s2,0(sp)
    800022c0:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    800022c4:	00000913          	li	s2,0
    800022c8:	0500006f          	j	80002318 <_Z1bPv+0x6c>
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
    800022cc:	0305051b          	addiw	a0,a0,48
    800022d0:	0ff57513          	andi	a0,a0,255
    800022d4:	00003097          	auipc	ra,0x3
    800022d8:	818080e7          	jalr	-2024(ra) # 80004aec <__putc>
        __putc('\n');
    800022dc:	00a00513          	li	a0,10
    800022e0:	00003097          	auipc	ra,0x3
    800022e4:	80c080e7          	jalr	-2036(ra) # 80004aec <__putc>
        time_sleep(2);
    800022e8:	00200513          	li	a0,2
    800022ec:	fffff097          	auipc	ra,0xfffff
    800022f0:	1ac080e7          	jalr	428(ra) # 80001498 <time_sleep>
        sem_signal(mutex);
    800022f4:	00004497          	auipc	s1,0x4
    800022f8:	a2448493          	addi	s1,s1,-1500 # 80005d18 <_ZL6zReady>
    800022fc:	0084b503          	ld	a0,8(s1)
    80002300:	fffff097          	auipc	ra,0xfffff
    80002304:	0ac080e7          	jalr	172(ra) # 800013ac <sem_signal>
        sem_signal(zReady);
    80002308:	0004b503          	ld	a0,0(s1)
    8000230c:	fffff097          	auipc	ra,0xfffff
    80002310:	0a0080e7          	jalr	160(ra) # 800013ac <sem_signal>
    for (int i = 0; i < 5; i++) {
    80002314:	0019091b          	addiw	s2,s2,1
    80002318:	00400793          	li	a5,4
    8000231c:	0927c263          	blt	a5,s2,800023a0 <_Z1bPv+0xf4>
        sem_wait(xyReady);
    80002320:	00004497          	auipc	s1,0x4
    80002324:	9f848493          	addi	s1,s1,-1544 # 80005d18 <_ZL6zReady>
    80002328:	0184b503          	ld	a0,24(s1)
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	034080e7          	jalr	52(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    80002334:	0084b503          	ld	a0,8(s1)
    80002338:	fffff097          	auipc	ra,0xfffff
    8000233c:	028080e7          	jalr	40(ra) # 80001360 <sem_wait>
        z = x + y;
    80002340:	0104a783          	lw	a5,16(s1)
    80002344:	0144a703          	lw	a4,20(s1)
    80002348:	00e787bb          	addw	a5,a5,a4
    8000234c:	02f4a423          	sw	a5,40(s1)
        __putc('z');
    80002350:	07a00513          	li	a0,122
    80002354:	00002097          	auipc	ra,0x2
    80002358:	798080e7          	jalr	1944(ra) # 80004aec <__putc>
        if (z >= 10) {
    8000235c:	0284a503          	lw	a0,40(s1)
    80002360:	00900793          	li	a5,9
    80002364:	f6a7d4e3          	bge	a5,a0,800022cc <_Z1bPv+0x20>
            __putc(z/10+48);
    80002368:	00a00493          	li	s1,10
    8000236c:	0295453b          	divw	a0,a0,s1
    80002370:	0305051b          	addiw	a0,a0,48
    80002374:	0ff57513          	andi	a0,a0,255
    80002378:	00002097          	auipc	ra,0x2
    8000237c:	774080e7          	jalr	1908(ra) # 80004aec <__putc>
            __putc(z%10+48);
    80002380:	00004517          	auipc	a0,0x4
    80002384:	9c052503          	lw	a0,-1600(a0) # 80005d40 <_ZL1z>
    80002388:	0295653b          	remw	a0,a0,s1
    8000238c:	0305051b          	addiw	a0,a0,48
    80002390:	0ff57513          	andi	a0,a0,255
    80002394:	00002097          	auipc	ra,0x2
    80002398:	758080e7          	jalr	1880(ra) # 80004aec <__putc>
    8000239c:	f41ff06f          	j	800022dc <_Z1bPv+0x30>
    }
    sem_signal_n(finished, 2);
    800023a0:	00200593          	li	a1,2
    800023a4:	00004517          	auipc	a0,0x4
    800023a8:	99453503          	ld	a0,-1644(a0) # 80005d38 <_ZL8finished>
    800023ac:	fffff097          	auipc	ra,0xfffff
    800023b0:	09c080e7          	jalr	156(ra) # 80001448 <sem_signal_n>
}
    800023b4:	01813083          	ld	ra,24(sp)
    800023b8:	01013403          	ld	s0,16(sp)
    800023bc:	00813483          	ld	s1,8(sp)
    800023c0:	00013903          	ld	s2,0(sp)
    800023c4:	02010113          	addi	sp,sp,32
    800023c8:	00008067          	ret

00000000800023cc <userMain>:

extern "C" void userMain() {
    800023cc:	fd010113          	addi	sp,sp,-48
    800023d0:	02113423          	sd	ra,40(sp)
    800023d4:	02813023          	sd	s0,32(sp)
    800023d8:	00913c23          	sd	s1,24(sp)
    800023dc:	03010413          	addi	s0,sp,48
    sem_open(&mutex, 1);
    800023e0:	00004497          	auipc	s1,0x4
    800023e4:	93848493          	addi	s1,s1,-1736 # 80005d18 <_ZL6zReady>
    800023e8:	00100593          	li	a1,1
    800023ec:	00004517          	auipc	a0,0x4
    800023f0:	93450513          	addi	a0,a0,-1740 # 80005d20 <_ZL5mutex>
    800023f4:	fffff097          	auipc	ra,0xfffff
    800023f8:	ed0080e7          	jalr	-304(ra) # 800012c4 <sem_open>
    sem_open(&xyReady, 0);
    800023fc:	00000593          	li	a1,0
    80002400:	00004517          	auipc	a0,0x4
    80002404:	93050513          	addi	a0,a0,-1744 # 80005d30 <_ZL7xyReady>
    80002408:	fffff097          	auipc	ra,0xfffff
    8000240c:	ebc080e7          	jalr	-324(ra) # 800012c4 <sem_open>
    sem_open(&zReady, 1);
    80002410:	00100593          	li	a1,1
    80002414:	00048513          	mv	a0,s1
    80002418:	fffff097          	auipc	ra,0xfffff
    8000241c:	eac080e7          	jalr	-340(ra) # 800012c4 <sem_open>
    sem_open(&finished, 0);
    80002420:	00000593          	li	a1,0
    80002424:	00004517          	auipc	a0,0x4
    80002428:	91450513          	addi	a0,a0,-1772 # 80005d38 <_ZL8finished>
    8000242c:	fffff097          	auipc	ra,0xfffff
    80002430:	e98080e7          	jalr	-360(ra) # 800012c4 <sem_open>

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    80002434:	00000613          	li	a2,0
    80002438:	00000597          	auipc	a1,0x0
    8000243c:	da058593          	addi	a1,a1,-608 # 800021d8 <_Z1aPv>
    80002440:	fd840513          	addi	a0,s0,-40
    80002444:	fffff097          	auipc	ra,0xfffff
    80002448:	da0080e7          	jalr	-608(ra) # 800011e4 <thread_create>
    thread_create(&t2, &b, 0);
    8000244c:	00000613          	li	a2,0
    80002450:	00000597          	auipc	a1,0x0
    80002454:	e5c58593          	addi	a1,a1,-420 # 800022ac <_Z1bPv>
    80002458:	fd040513          	addi	a0,s0,-48
    8000245c:	fffff097          	auipc	ra,0xfffff
    80002460:	d88080e7          	jalr	-632(ra) # 800011e4 <thread_create>

    sem_wait_n(finished, 4);
    80002464:	00400593          	li	a1,4
    80002468:	0204b503          	ld	a0,32(s1)
    8000246c:	fffff097          	auipc	ra,0xfffff
    80002470:	f8c080e7          	jalr	-116(ra) # 800013f8 <sem_wait_n>
    __putc('f');
    80002474:	06600513          	li	a0,102
    80002478:	00002097          	auipc	ra,0x2
    8000247c:	674080e7          	jalr	1652(ra) # 80004aec <__putc>
    __putc('i');
    80002480:	06900513          	li	a0,105
    80002484:	00002097          	auipc	ra,0x2
    80002488:	668080e7          	jalr	1640(ra) # 80004aec <__putc>
    __putc('n');
    8000248c:	06e00513          	li	a0,110
    80002490:	00002097          	auipc	ra,0x2
    80002494:	65c080e7          	jalr	1628(ra) # 80004aec <__putc>
    __putc('\n');
    80002498:	00a00513          	li	a0,10
    8000249c:	00002097          	auipc	ra,0x2
    800024a0:	650080e7          	jalr	1616(ra) # 80004aec <__putc>

    sem_close(mutex);
    800024a4:	0084b503          	ld	a0,8(s1)
    800024a8:	fffff097          	auipc	ra,0xfffff
    800024ac:	e6c080e7          	jalr	-404(ra) # 80001314 <sem_close>
    sem_close(xyReady);
    800024b0:	0184b503          	ld	a0,24(s1)
    800024b4:	fffff097          	auipc	ra,0xfffff
    800024b8:	e60080e7          	jalr	-416(ra) # 80001314 <sem_close>
    sem_close(zReady);
    800024bc:	0004b503          	ld	a0,0(s1)
    800024c0:	fffff097          	auipc	ra,0xfffff
    800024c4:	e54080e7          	jalr	-428(ra) # 80001314 <sem_close>
}
    800024c8:	02813083          	ld	ra,40(sp)
    800024cc:	02013403          	ld	s0,32(sp)
    800024d0:	01813483          	ld	s1,24(sp)
    800024d4:	03010113          	addi	sp,sp,48
    800024d8:	00008067          	ret

00000000800024dc <idle>:
    __putc('\n');

    userMain();
}

extern "C" void idle(void*) {
    800024dc:	ff010113          	addi	sp,sp,-16
    800024e0:	00813423          	sd	s0,8(sp)
    800024e4:	01010413          	addi	s0,sp,16
    while (1);
    800024e8:	0000006f          	j	800024e8 <idle+0xc>

00000000800024ec <user_entry>:
extern "C" void user_entry(void*) {
    800024ec:	ff010113          	addi	sp,sp,-16
    800024f0:	00113423          	sd	ra,8(sp)
    800024f4:	00813023          	sd	s0,0(sp)
    800024f8:	01010413          	addi	s0,sp,16
    __putc('h');
    800024fc:	06800513          	li	a0,104
    80002500:	00002097          	auipc	ra,0x2
    80002504:	5ec080e7          	jalr	1516(ra) # 80004aec <__putc>
    __putc('i');
    80002508:	06900513          	li	a0,105
    8000250c:	00002097          	auipc	ra,0x2
    80002510:	5e0080e7          	jalr	1504(ra) # 80004aec <__putc>
    __putc('\n');
    80002514:	00a00513          	li	a0,10
    80002518:	00002097          	auipc	ra,0x2
    8000251c:	5d4080e7          	jalr	1492(ra) # 80004aec <__putc>
    userMain();
    80002520:	00000097          	auipc	ra,0x0
    80002524:	eac080e7          	jalr	-340(ra) # 800023cc <userMain>
}
    80002528:	00813083          	ld	ra,8(sp)
    8000252c:	00013403          	ld	s0,0(sp)
    80002530:	01010113          	addi	sp,sp,16
    80002534:	00008067          	ret

0000000080002538 <console_writer>:
}

extern "C" void console_writer(void*) {
    80002538:	fe010113          	addi	sp,sp,-32
    8000253c:	00113c23          	sd	ra,24(sp)
    80002540:	00813823          	sd	s0,16(sp)
    80002544:	00913423          	sd	s1,8(sp)
    80002548:	01213023          	sd	s2,0(sp)
    8000254c:	02010413          	addi	s0,sp,32
    80002550:	0340006f          	j	80002584 <console_writer+0x4c>
            *(uint8*)CONSOLE_RX_DATA = KConsole::out->take();
            cstatus = *(uint8*)CONSOLE_STATUS;
        }

        while (cstatus & CONSOLE_TX_STATUS_BIT) {
            KConsole::in->add(*(uint8*)CONSOLE_TX_DATA);
    80002554:	00003797          	auipc	a5,0x3
    80002558:	6dc7b783          	ld	a5,1756(a5) # 80005c30 <_GLOBAL_OFFSET_TABLE_+0x38>
    8000255c:	0007b783          	ld	a5,0(a5)
    80002560:	0007c583          	lbu	a1,0(a5)
    80002564:	00003797          	auipc	a5,0x3
    80002568:	6bc7b783          	ld	a5,1724(a5) # 80005c20 <_GLOBAL_OFFSET_TABLE_+0x28>
    8000256c:	0007b503          	ld	a0,0(a5)
    80002570:	fffff097          	auipc	ra,0xfffff
    80002574:	564080e7          	jalr	1380(ra) # 80001ad4 <_ZN13BoundedBuffer3addEh>
            cstatus = *(uint8*)CONSOLE_STATUS;
    80002578:	0004c783          	lbu	a5,0(s1)
        while (cstatus & CONSOLE_TX_STATUS_BIT) {
    8000257c:	0207f793          	andi	a5,a5,32
    80002580:	fc079ae3          	bnez	a5,80002554 <console_writer+0x1c>
        sem_wait(KConsole::consoleReady);
    80002584:	00003797          	auipc	a5,0x3
    80002588:	6a47b783          	ld	a5,1700(a5) # 80005c28 <_GLOBAL_OFFSET_TABLE_+0x30>
    8000258c:	0007b503          	ld	a0,0(a5)
    80002590:	fffff097          	auipc	ra,0xfffff
    80002594:	dd0080e7          	jalr	-560(ra) # 80001360 <sem_wait>
        uint8 cstatus = *(uint8*)CONSOLE_STATUS;
    80002598:	00003797          	auipc	a5,0x3
    8000259c:	6707b783          	ld	a5,1648(a5) # 80005c08 <_GLOBAL_OFFSET_TABLE_+0x10>
    800025a0:	0007b483          	ld	s1,0(a5)
    800025a4:	0004c783          	lbu	a5,0(s1)
        while (cstatus & CONSOLE_RX_STATUS_BIT) {
    800025a8:	0017f713          	andi	a4,a5,1
    800025ac:	fc0708e3          	beqz	a4,8000257c <console_writer+0x44>
            *(uint8*)CONSOLE_RX_DATA = KConsole::out->take();
    800025b0:	00003797          	auipc	a5,0x3
    800025b4:	6507b783          	ld	a5,1616(a5) # 80005c00 <_GLOBAL_OFFSET_TABLE_+0x8>
    800025b8:	0007b903          	ld	s2,0(a5)
    800025bc:	00003797          	auipc	a5,0x3
    800025c0:	6b47b783          	ld	a5,1716(a5) # 80005c70 <_GLOBAL_OFFSET_TABLE_+0x78>
    800025c4:	0007b503          	ld	a0,0(a5)
    800025c8:	fffff097          	auipc	ra,0xfffff
    800025cc:	59c080e7          	jalr	1436(ra) # 80001b64 <_ZN13BoundedBuffer4takeEv>
    800025d0:	00a90023          	sb	a0,0(s2)
            cstatus = *(uint8*)CONSOLE_STATUS;
    800025d4:	0004c783          	lbu	a5,0(s1)
        while (cstatus & CONSOLE_RX_STATUS_BIT) {
    800025d8:	fd1ff06f          	j	800025a8 <console_writer+0x70>

00000000800025dc <main>:
        }
    }
}

extern "C" void main() {
    800025dc:	fd010113          	addi	sp,sp,-48
    800025e0:	02113423          	sd	ra,40(sp)
    800025e4:	02813023          	sd	s0,32(sp)
    800025e8:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    800025ec:	fffff097          	auipc	ra,0xfffff
    800025f0:	628080e7          	jalr	1576(ra) # 80001c14 <_ZN15MemoryAllocator10initMemoryEv>
    KConsole::init();
    800025f4:	fffff097          	auipc	ra,0xfffff
    800025f8:	1b4080e7          	jalr	436(ra) # 800017a8 <_ZN8KConsole4initEv>

    thread_t idleThread;
    KThread::threadCreate(&idleThread, &idle, nullptr, MemoryAllocator::allocateStack());
    800025fc:	fffff097          	auipc	ra,0xfffff
    80002600:	7cc080e7          	jalr	1996(ra) # 80001dc8 <_ZN15MemoryAllocator13allocateStackEv>
    80002604:	00050693          	mv	a3,a0
    80002608:	00000613          	li	a2,0
    8000260c:	00000597          	auipc	a1,0x0
    80002610:	ed058593          	addi	a1,a1,-304 # 800024dc <idle>
    80002614:	fe840513          	addi	a0,s0,-24
    80002618:	fffff097          	auipc	ra,0xfffff
    8000261c:	0ac080e7          	jalr	172(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    KThread::idle = Scheduler::get();
    80002620:	fffff097          	auipc	ra,0xfffff
    80002624:	298080e7          	jalr	664(ra) # 800018b8 <_ZN9Scheduler3getEv>
    80002628:	00003797          	auipc	a5,0x3
    8000262c:	6287b783          	ld	a5,1576(a5) # 80005c50 <_GLOBAL_OFFSET_TABLE_+0x58>
    80002630:	00a7b023          	sd	a0,0(a5)

    thread_t consoleThread;
    KThread::threadCreate(&consoleThread, &console_writer, nullptr, MemoryAllocator::allocateStack());
    80002634:	fffff097          	auipc	ra,0xfffff
    80002638:	794080e7          	jalr	1940(ra) # 80001dc8 <_ZN15MemoryAllocator13allocateStackEv>
    8000263c:	00050693          	mv	a3,a0
    80002640:	00000613          	li	a2,0
    80002644:	00000597          	auipc	a1,0x0
    80002648:	ef458593          	addi	a1,a1,-268 # 80002538 <console_writer>
    8000264c:	fe040513          	addi	a0,s0,-32
    80002650:	fffff097          	auipc	ra,0xfffff
    80002654:	074080e7          	jalr	116(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    KThread::console = (KThread*)consoleThread;
    80002658:	fe043783          	ld	a5,-32(s0)
    8000265c:	00003717          	auipc	a4,0x3
    80002660:	5bc73703          	ld	a4,1468(a4) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x20>
    80002664:	00f73023          	sd	a5,0(a4)
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static int sleep(time_t time);
    static void tryWake();
    uint64 getSp() { return sp; }
    80002668:	0007b783          	ld	a5,0(a5)
    asm volatile("mv t0, %0" : : "r"(KThread::console->getSp()));
    8000266c:	00078293          	mv	t0,a5
    asm volatile("li t1, 0x100");
    80002670:	10000313          	li	t1,256
    asm volatile("sd t1, 232(t0)");
    80002674:	0e62b423          	sd	t1,232(t0)

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    80002678:	00003297          	auipc	t0,0x3
    8000267c:	5c82b283          	ld	t0,1480(t0) # 80005c40 <_GLOBAL_OFFSET_TABLE_+0x48>
    asm volatile("csrw stvec, t0");
    80002680:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    KThread::threadCreate(&t, &user_entry, nullptr, MemoryAllocator::allocateStack());
    80002684:	fffff097          	auipc	ra,0xfffff
    80002688:	744080e7          	jalr	1860(ra) # 80001dc8 <_ZN15MemoryAllocator13allocateStackEv>
    8000268c:	00050693          	mv	a3,a0
    80002690:	00000613          	li	a2,0
    80002694:	00000597          	auipc	a1,0x0
    80002698:	e5858593          	addi	a1,a1,-424 # 800024ec <user_entry>
    8000269c:	fd840513          	addi	a0,s0,-40
    800026a0:	fffff097          	auipc	ra,0xfffff
    800026a4:	024080e7          	jalr	36(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>

    // poziv za promenu konteksta
    thread_dispatch();
    800026a8:	fffff097          	auipc	ra,0xfffff
    800026ac:	bd4080e7          	jalr	-1068(ra) # 8000127c <thread_dispatch>
    800026b0:	02813083          	ld	ra,40(sp)
    800026b4:	02013403          	ld	s0,32(sp)
    800026b8:	03010113          	addi	sp,sp,48
    800026bc:	00008067          	ret

00000000800026c0 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    800026c0:	ff010113          	addi	sp,sp,-16
    800026c4:	00813423          	sd	s0,8(sp)
    800026c8:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    800026cc:	00003797          	auipc	a5,0x3
    800026d0:	59c7b783          	ld	a5,1436(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    800026d4:	0007b783          	ld	a5,0(a5)
    800026d8:	00078a63          	beqz	a5,800026ec <get_sp+0x2c>
    800026dc:	0007b503          	ld	a0,0(a5)
    else return KThread::idle->getSp();
}
    800026e0:	00813403          	ld	s0,8(sp)
    800026e4:	01010113          	addi	sp,sp,16
    800026e8:	00008067          	ret
    else return KThread::idle->getSp();
    800026ec:	00003797          	auipc	a5,0x3
    800026f0:	5647b783          	ld	a5,1380(a5) # 80005c50 <_GLOBAL_OFFSET_TABLE_+0x58>
    800026f4:	0007b783          	ld	a5,0(a5)
    800026f8:	0007b503          	ld	a0,0(a5)
    800026fc:	fe5ff06f          	j	800026e0 <get_sp+0x20>

0000000080002700 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    80002700:	ff010113          	addi	sp,sp,-16
    80002704:	00813423          	sd	s0,8(sp)
    80002708:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    8000270c:	00003797          	auipc	a5,0x3
    80002710:	55c7b783          	ld	a5,1372(a5) # 80005c68 <_GLOBAL_OFFSET_TABLE_+0x70>
    80002714:	0007b783          	ld	a5,0(a5)
    80002718:	00078463          	beqz	a5,80002720 <set_sp+0x20>
    void setSp(uint64 new_sp) { sp = new_sp; }
    8000271c:	00a7b023          	sd	a0,0(a5)
}
    80002720:	00813403          	ld	s0,8(sp)
    80002724:	01010113          	addi	sp,sp,16
    80002728:	00008067          	ret

000000008000272c <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    8000272c:	fd010113          	addi	sp,sp,-48
    80002730:	02113423          	sd	ra,40(sp)
    80002734:	02813023          	sd	s0,32(sp)
    80002738:	00913c23          	sd	s1,24(sp)
    8000273c:	01213823          	sd	s2,16(sp)
    80002740:	01313423          	sd	s3,8(sp)
    80002744:	01413023          	sd	s4,0(sp)
    80002748:	03010413          	addi	s0,sp,48
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    8000274c:	00053783          	ld	a5,0(a0)
    80002750:	fff00493          	li	s1,-1
    80002754:	0014d493          	srli	s1,s1,0x1
    80002758:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    8000275c:	2207c463          	bltz	a5,80002984 <trap_dispatch+0x258>
    80002760:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    80002764:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    80002768:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    8000276c:	00000097          	auipc	ra,0x0
    80002770:	f54080e7          	jalr	-172(ra) # 800026c0 <get_sp>
    80002774:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    80002778:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    8000277c:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    80002780:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    80002784:	00700793          	li	a5,7
    80002788:	00f48c63          	beq	s1,a5,800027a0 <trap_dispatch+0x74>
    8000278c:	0297e263          	bltu	a5,s1,800027b0 <trap_dispatch+0x84>
    80002790:	00200793          	li	a5,2
    80002794:	1cf48863          	beq	s1,a5,80002964 <trap_dispatch+0x238>
    80002798:	00500793          	li	a5,5
    8000279c:	1cf49c63          	bne	s1,a5,80002974 <trap_dispatch+0x248>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    800027a0:	06e00513          	li	a0,110
    800027a4:	00002097          	auipc	ra,0x2
    800027a8:	348080e7          	jalr	840(ra) # 80004aec <__putc>
                break;
    800027ac:	1e80006f          	j	80002994 <trap_dispatch+0x268>
        switch (cause) {
    800027b0:	ff848493          	addi	s1,s1,-8
    800027b4:	00100793          	li	a5,1
    800027b8:	1a97ee63          	bltu	a5,s1,80002974 <trap_dispatch+0x248>
                switch (tf->a0) {
    800027bc:	00893783          	ld	a5,8(s2)
    800027c0:	03100713          	li	a4,49
    800027c4:	1cf76863          	bltu	a4,a5,80002994 <trap_dispatch+0x268>
    800027c8:	00279793          	slli	a5,a5,0x2
    800027cc:	00003717          	auipc	a4,0x3
    800027d0:	85c70713          	addi	a4,a4,-1956 # 80005028 <CONSOLE_STATUS+0x18>
    800027d4:	00e787b3          	add	a5,a5,a4
    800027d8:	0007a783          	lw	a5,0(a5)
    800027dc:	00e787b3          	add	a5,a5,a4
    800027e0:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    800027e4:	01093503          	ld	a0,16(s2)
    800027e8:	fffff097          	auipc	ra,0xfffff
    800027ec:	4b0080e7          	jalr	1200(ra) # 80001c98 <_ZN15MemoryAllocator8memAllocEm>
    800027f0:	00a93423          	sd	a0,8(s2)
                        break;
    800027f4:	1a00006f          	j	80002994 <trap_dispatch+0x268>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    800027f8:	01093503          	ld	a0,16(s2)
    800027fc:	fffff097          	auipc	ra,0xfffff
    80002800:	60c080e7          	jalr	1548(ra) # 80001e08 <_ZN15MemoryAllocator7memFreeEPv>
    80002804:	00a93423          	sd	a0,8(s2)
                        break;
    80002808:	18c0006f          	j	80002994 <trap_dispatch+0x268>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, MemoryAllocator::allocateStack());
    8000280c:	01093483          	ld	s1,16(s2)
    80002810:	01893983          	ld	s3,24(s2)
    80002814:	02093a03          	ld	s4,32(s2)
    80002818:	fffff097          	auipc	ra,0xfffff
    8000281c:	5b0080e7          	jalr	1456(ra) # 80001dc8 <_ZN15MemoryAllocator13allocateStackEv>
    80002820:	00050693          	mv	a3,a0
    80002824:	000a0613          	mv	a2,s4
    80002828:	00098593          	mv	a1,s3
    8000282c:	00048513          	mv	a0,s1
    80002830:	fffff097          	auipc	ra,0xfffff
    80002834:	e94080e7          	jalr	-364(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002838:	00a93423          	sd	a0,8(s2)
                        break;
    8000283c:	1580006f          	j	80002994 <trap_dispatch+0x268>
                        tf->a0 = KThread::threadExit();
    80002840:	fffff097          	auipc	ra,0xfffff
    80002844:	e08080e7          	jalr	-504(ra) # 80001648 <_ZN7KThread10threadExitEv>
    80002848:	00a93423          	sd	a0,8(s2)
                        break;
    8000284c:	1480006f          	j	80002994 <trap_dispatch+0x268>
                        Scheduler::yield();
    80002850:	fffff097          	auipc	ra,0xfffff
    80002854:	09c080e7          	jalr	156(ra) # 800018ec <_ZN9Scheduler5yieldEv>
                        break;
    80002858:	13c0006f          	j	80002994 <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
    8000285c:	01892583          	lw	a1,24(s2)
    80002860:	01093503          	ld	a0,16(s2)
    80002864:	fffff097          	auipc	ra,0xfffff
    80002868:	680080e7          	jalr	1664(ra) # 80001ee4 <_ZN10KSemaphore7semOpenEPP4_semj>
    8000286c:	00a93423          	sd	a0,8(s2)
                        break;
    80002870:	1240006f          	j	80002994 <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
    80002874:	01093503          	ld	a0,16(s2)
    80002878:	fffff097          	auipc	ra,0xfffff
    8000287c:	6d8080e7          	jalr	1752(ra) # 80001f50 <_ZN10KSemaphore8semCloseEP4_sem>
    80002880:	00a93423          	sd	a0,8(s2)
                        break;
    80002884:	1100006f          	j	80002994 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002888:	01093503          	ld	a0,16(s2)
    8000288c:	00053703          	ld	a4,0(a0)
    80002890:	0000e7b7          	lui	a5,0xe
    80002894:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002898:	00f71863          	bne	a4,a5,800028a8 <trap_dispatch+0x17c>
    8000289c:	fff00793          	li	a5,-1
    800028a0:	00f93423          	sd	a5,8(s2)
    800028a4:	0f00006f          	j	80002994 <trap_dispatch+0x268>
                            tf->a0 = sem->wait();
    800028a8:	fffff097          	auipc	ra,0xfffff
    800028ac:	768080e7          	jalr	1896(ra) # 80002010 <_ZN10KSemaphore4waitEv>
    800028b0:	00a93423          	sd	a0,8(s2)
    800028b4:	0e00006f          	j	80002994 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800028b8:	01093503          	ld	a0,16(s2)
    800028bc:	00053703          	ld	a4,0(a0)
    800028c0:	0000e7b7          	lui	a5,0xe
    800028c4:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800028c8:	00f71863          	bne	a4,a5,800028d8 <trap_dispatch+0x1ac>
    800028cc:	fff00793          	li	a5,-1
    800028d0:	00f93423          	sd	a5,8(s2)
    800028d4:	0c00006f          	j	80002994 <trap_dispatch+0x268>
                            tf->a0 = sem->signal();
    800028d8:	00000097          	auipc	ra,0x0
    800028dc:	890080e7          	jalr	-1904(ra) # 80002168 <_ZN10KSemaphore6signalEv>
    800028e0:	00a93423          	sd	a0,8(s2)
    800028e4:	0b00006f          	j	80002994 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800028e8:	01093503          	ld	a0,16(s2)
    800028ec:	00053703          	ld	a4,0(a0)
    800028f0:	0000e7b7          	lui	a5,0xe
    800028f4:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800028f8:	00f71863          	bne	a4,a5,80002908 <trap_dispatch+0x1dc>
    800028fc:	fff00793          	li	a5,-1
    80002900:	00f93423          	sd	a5,8(s2)
    80002904:	0900006f          	j	80002994 <trap_dispatch+0x268>
                            tf->a0 = sem->waitN(tf->a2);
    80002908:	01892583          	lw	a1,24(s2)
    8000290c:	fffff097          	auipc	ra,0xfffff
    80002910:	75c080e7          	jalr	1884(ra) # 80002068 <_ZN10KSemaphore5waitNEj>
    80002914:	00a93423          	sd	a0,8(s2)
    80002918:	07c0006f          	j	80002994 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    8000291c:	01093503          	ld	a0,16(s2)
    80002920:	00053703          	ld	a4,0(a0)
    80002924:	0000e7b7          	lui	a5,0xe
    80002928:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    8000292c:	00f71863          	bne	a4,a5,8000293c <trap_dispatch+0x210>
    80002930:	fff00793          	li	a5,-1
    80002934:	00f93423          	sd	a5,8(s2)
    80002938:	05c0006f          	j	80002994 <trap_dispatch+0x268>
                            tf->a0 = sem->signalN(tf->a2);
    8000293c:	01892583          	lw	a1,24(s2)
    80002940:	00000097          	auipc	ra,0x0
    80002944:	860080e7          	jalr	-1952(ra) # 800021a0 <_ZN10KSemaphore7signalNEj>
    80002948:	00a93423          	sd	a0,8(s2)
    8000294c:	0480006f          	j	80002994 <trap_dispatch+0x268>
                        tf->a0 = KThread::sleep(tf->a1);
    80002950:	01093503          	ld	a0,16(s2)
    80002954:	fffff097          	auipc	ra,0xfffff
    80002958:	bc4080e7          	jalr	-1084(ra) # 80001518 <_ZN7KThread5sleepEm>
    8000295c:	00a93423          	sd	a0,8(s2)
                        break;
    80002960:	0340006f          	j	80002994 <trap_dispatch+0x268>
                __putc('f');
    80002964:	06600513          	li	a0,102
    80002968:	00002097          	auipc	ra,0x2
    8000296c:	184080e7          	jalr	388(ra) # 80004aec <__putc>
                break;
    80002970:	0240006f          	j	80002994 <trap_dispatch+0x268>
            default:
                __putc('d');
    80002974:	06400513          	li	a0,100
    80002978:	00002097          	auipc	ra,0x2
    8000297c:	174080e7          	jalr	372(ra) # 80004aec <__putc>
    80002980:	0140006f          	j	80002994 <trap_dispatch+0x268>
        }
    } else {
        if (cause == 1) {
    80002984:	00100793          	li	a5,1
    80002988:	02f48663          	beq	s1,a5,800029b4 <trap_dispatch+0x288>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
            KThread::tryWake();
        }
        if (cause == 9) {
    8000298c:	00900793          	li	a5,9
    80002990:	04f48e63          	beq	s1,a5,800029ec <trap_dispatch+0x2c0>
                cr->signal();
            }
            plic_complete(id);
        }
    }
    80002994:	02813083          	ld	ra,40(sp)
    80002998:	02013403          	ld	s0,32(sp)
    8000299c:	01813483          	ld	s1,24(sp)
    800029a0:	01013903          	ld	s2,16(sp)
    800029a4:	00813983          	ld	s3,8(sp)
    800029a8:	00013a03          	ld	s4,0(sp)
    800029ac:	03010113          	addi	sp,sp,48
    800029b0:	00008067          	ret
            asm volatile("li t0, 0x2");
    800029b4:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    800029b8:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    800029bc:	00003717          	auipc	a4,0x3
    800029c0:	2a473703          	ld	a4,676(a4) # 80005c60 <_GLOBAL_OFFSET_TABLE_+0x68>
    800029c4:	00073783          	ld	a5,0(a4)
    800029c8:	fff78793          	addi	a5,a5,-1
    800029cc:	00f73023          	sd	a5,0(a4)
    800029d0:	00078863          	beqz	a5,800029e0 <trap_dispatch+0x2b4>
            KThread::tryWake();
    800029d4:	fffff097          	auipc	ra,0xfffff
    800029d8:	bf4080e7          	jalr	-1036(ra) # 800015c8 <_ZN7KThread7tryWakeEv>
    800029dc:	fb1ff06f          	j	8000298c <trap_dispatch+0x260>
            if (--KThread::timeLeft == 0) Scheduler::yield();
    800029e0:	fffff097          	auipc	ra,0xfffff
    800029e4:	f0c080e7          	jalr	-244(ra) # 800018ec <_ZN9Scheduler5yieldEv>
    800029e8:	fedff06f          	j	800029d4 <trap_dispatch+0x2a8>
            asm volatile("li t0, 0x200");
    800029ec:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    800029f0:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    800029f4:	00001097          	auipc	ra,0x1
    800029f8:	890080e7          	jalr	-1904(ra) # 80003284 <plic_claim>
    800029fc:	00050493          	mv	s1,a0
            if (id == CONSOLE_IRQ) {
    80002a00:	00a00793          	li	a5,10
    80002a04:	00f50a63          	beq	a0,a5,80002a18 <trap_dispatch+0x2ec>
            plic_complete(id);
    80002a08:	00048513          	mv	a0,s1
    80002a0c:	00001097          	auipc	ra,0x1
    80002a10:	8b0080e7          	jalr	-1872(ra) # 800032bc <plic_complete>
    80002a14:	f81ff06f          	j	80002994 <trap_dispatch+0x268>
                cr->signal();
    80002a18:	00003797          	auipc	a5,0x3
    80002a1c:	2107b783          	ld	a5,528(a5) # 80005c28 <_GLOBAL_OFFSET_TABLE_+0x30>
    80002a20:	0007b503          	ld	a0,0(a5)
    80002a24:	fffff097          	auipc	ra,0xfffff
    80002a28:	744080e7          	jalr	1860(ra) # 80002168 <_ZN10KSemaphore6signalEv>
    80002a2c:	fddff06f          	j	80002a08 <trap_dispatch+0x2dc>

0000000080002a30 <start>:
    80002a30:	ff010113          	addi	sp,sp,-16
    80002a34:	00813423          	sd	s0,8(sp)
    80002a38:	01010413          	addi	s0,sp,16
    80002a3c:	300027f3          	csrr	a5,mstatus
    80002a40:	ffffe737          	lui	a4,0xffffe
    80002a44:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff785f>
    80002a48:	00e7f7b3          	and	a5,a5,a4
    80002a4c:	00001737          	lui	a4,0x1
    80002a50:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80002a54:	00e7e7b3          	or	a5,a5,a4
    80002a58:	30079073          	csrw	mstatus,a5
    80002a5c:	00000797          	auipc	a5,0x0
    80002a60:	16078793          	addi	a5,a5,352 # 80002bbc <system_main>
    80002a64:	34179073          	csrw	mepc,a5
    80002a68:	00000793          	li	a5,0
    80002a6c:	18079073          	csrw	satp,a5
    80002a70:	000107b7          	lui	a5,0x10
    80002a74:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80002a78:	30279073          	csrw	medeleg,a5
    80002a7c:	30379073          	csrw	mideleg,a5
    80002a80:	104027f3          	csrr	a5,sie
    80002a84:	2227e793          	ori	a5,a5,546
    80002a88:	10479073          	csrw	sie,a5
    80002a8c:	fff00793          	li	a5,-1
    80002a90:	00a7d793          	srli	a5,a5,0xa
    80002a94:	3b079073          	csrw	pmpaddr0,a5
    80002a98:	00f00793          	li	a5,15
    80002a9c:	3a079073          	csrw	pmpcfg0,a5
    80002aa0:	f14027f3          	csrr	a5,mhartid
    80002aa4:	0200c737          	lui	a4,0x200c
    80002aa8:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002aac:	0007869b          	sext.w	a3,a5
    80002ab0:	00269713          	slli	a4,a3,0x2
    80002ab4:	000f4637          	lui	a2,0xf4
    80002ab8:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002abc:	00d70733          	add	a4,a4,a3
    80002ac0:	0037979b          	slliw	a5,a5,0x3
    80002ac4:	020046b7          	lui	a3,0x2004
    80002ac8:	00d787b3          	add	a5,a5,a3
    80002acc:	00c585b3          	add	a1,a1,a2
    80002ad0:	00371693          	slli	a3,a4,0x3
    80002ad4:	00003717          	auipc	a4,0x3
    80002ad8:	27c70713          	addi	a4,a4,636 # 80005d50 <timer_scratch>
    80002adc:	00b7b023          	sd	a1,0(a5)
    80002ae0:	00d70733          	add	a4,a4,a3
    80002ae4:	00f73c23          	sd	a5,24(a4)
    80002ae8:	02c73023          	sd	a2,32(a4)
    80002aec:	34071073          	csrw	mscratch,a4
    80002af0:	00000797          	auipc	a5,0x0
    80002af4:	6e078793          	addi	a5,a5,1760 # 800031d0 <timervec>
    80002af8:	30579073          	csrw	mtvec,a5
    80002afc:	300027f3          	csrr	a5,mstatus
    80002b00:	0087e793          	ori	a5,a5,8
    80002b04:	30079073          	csrw	mstatus,a5
    80002b08:	304027f3          	csrr	a5,mie
    80002b0c:	0807e793          	ori	a5,a5,128
    80002b10:	30479073          	csrw	mie,a5
    80002b14:	f14027f3          	csrr	a5,mhartid
    80002b18:	0007879b          	sext.w	a5,a5
    80002b1c:	00078213          	mv	tp,a5
    80002b20:	30200073          	mret
    80002b24:	00813403          	ld	s0,8(sp)
    80002b28:	01010113          	addi	sp,sp,16
    80002b2c:	00008067          	ret

0000000080002b30 <timerinit>:
    80002b30:	ff010113          	addi	sp,sp,-16
    80002b34:	00813423          	sd	s0,8(sp)
    80002b38:	01010413          	addi	s0,sp,16
    80002b3c:	f14027f3          	csrr	a5,mhartid
    80002b40:	0200c737          	lui	a4,0x200c
    80002b44:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002b48:	0007869b          	sext.w	a3,a5
    80002b4c:	00269713          	slli	a4,a3,0x2
    80002b50:	000f4637          	lui	a2,0xf4
    80002b54:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002b58:	00d70733          	add	a4,a4,a3
    80002b5c:	0037979b          	slliw	a5,a5,0x3
    80002b60:	020046b7          	lui	a3,0x2004
    80002b64:	00d787b3          	add	a5,a5,a3
    80002b68:	00c585b3          	add	a1,a1,a2
    80002b6c:	00371693          	slli	a3,a4,0x3
    80002b70:	00003717          	auipc	a4,0x3
    80002b74:	1e070713          	addi	a4,a4,480 # 80005d50 <timer_scratch>
    80002b78:	00b7b023          	sd	a1,0(a5)
    80002b7c:	00d70733          	add	a4,a4,a3
    80002b80:	00f73c23          	sd	a5,24(a4)
    80002b84:	02c73023          	sd	a2,32(a4)
    80002b88:	34071073          	csrw	mscratch,a4
    80002b8c:	00000797          	auipc	a5,0x0
    80002b90:	64478793          	addi	a5,a5,1604 # 800031d0 <timervec>
    80002b94:	30579073          	csrw	mtvec,a5
    80002b98:	300027f3          	csrr	a5,mstatus
    80002b9c:	0087e793          	ori	a5,a5,8
    80002ba0:	30079073          	csrw	mstatus,a5
    80002ba4:	304027f3          	csrr	a5,mie
    80002ba8:	0807e793          	ori	a5,a5,128
    80002bac:	30479073          	csrw	mie,a5
    80002bb0:	00813403          	ld	s0,8(sp)
    80002bb4:	01010113          	addi	sp,sp,16
    80002bb8:	00008067          	ret

0000000080002bbc <system_main>:
    80002bbc:	fe010113          	addi	sp,sp,-32
    80002bc0:	00813823          	sd	s0,16(sp)
    80002bc4:	00913423          	sd	s1,8(sp)
    80002bc8:	00113c23          	sd	ra,24(sp)
    80002bcc:	02010413          	addi	s0,sp,32
    80002bd0:	00000097          	auipc	ra,0x0
    80002bd4:	0c4080e7          	jalr	196(ra) # 80002c94 <cpuid>
    80002bd8:	00003497          	auipc	s1,0x3
    80002bdc:	0b848493          	addi	s1,s1,184 # 80005c90 <started>
    80002be0:	02050263          	beqz	a0,80002c04 <system_main+0x48>
    80002be4:	0004a783          	lw	a5,0(s1)
    80002be8:	0007879b          	sext.w	a5,a5
    80002bec:	fe078ce3          	beqz	a5,80002be4 <system_main+0x28>
    80002bf0:	0ff0000f          	fence
    80002bf4:	00002517          	auipc	a0,0x2
    80002bf8:	52c50513          	addi	a0,a0,1324 # 80005120 <CONSOLE_STATUS+0x110>
    80002bfc:	00001097          	auipc	ra,0x1
    80002c00:	a70080e7          	jalr	-1424(ra) # 8000366c <panic>
    80002c04:	00001097          	auipc	ra,0x1
    80002c08:	9c4080e7          	jalr	-1596(ra) # 800035c8 <consoleinit>
    80002c0c:	00001097          	auipc	ra,0x1
    80002c10:	150080e7          	jalr	336(ra) # 80003d5c <printfinit>
    80002c14:	00002517          	auipc	a0,0x2
    80002c18:	5ec50513          	addi	a0,a0,1516 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002c1c:	00001097          	auipc	ra,0x1
    80002c20:	aac080e7          	jalr	-1364(ra) # 800036c8 <__printf>
    80002c24:	00002517          	auipc	a0,0x2
    80002c28:	4cc50513          	addi	a0,a0,1228 # 800050f0 <CONSOLE_STATUS+0xe0>
    80002c2c:	00001097          	auipc	ra,0x1
    80002c30:	a9c080e7          	jalr	-1380(ra) # 800036c8 <__printf>
    80002c34:	00002517          	auipc	a0,0x2
    80002c38:	5cc50513          	addi	a0,a0,1484 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002c3c:	00001097          	auipc	ra,0x1
    80002c40:	a8c080e7          	jalr	-1396(ra) # 800036c8 <__printf>
    80002c44:	00001097          	auipc	ra,0x1
    80002c48:	4a4080e7          	jalr	1188(ra) # 800040e8 <kinit>
    80002c4c:	00000097          	auipc	ra,0x0
    80002c50:	148080e7          	jalr	328(ra) # 80002d94 <trapinit>
    80002c54:	00000097          	auipc	ra,0x0
    80002c58:	16c080e7          	jalr	364(ra) # 80002dc0 <trapinithart>
    80002c5c:	00000097          	auipc	ra,0x0
    80002c60:	5b4080e7          	jalr	1460(ra) # 80003210 <plicinit>
    80002c64:	00000097          	auipc	ra,0x0
    80002c68:	5d4080e7          	jalr	1492(ra) # 80003238 <plicinithart>
    80002c6c:	00000097          	auipc	ra,0x0
    80002c70:	078080e7          	jalr	120(ra) # 80002ce4 <userinit>
    80002c74:	0ff0000f          	fence
    80002c78:	00100793          	li	a5,1
    80002c7c:	00002517          	auipc	a0,0x2
    80002c80:	48c50513          	addi	a0,a0,1164 # 80005108 <CONSOLE_STATUS+0xf8>
    80002c84:	00f4a023          	sw	a5,0(s1)
    80002c88:	00001097          	auipc	ra,0x1
    80002c8c:	a40080e7          	jalr	-1472(ra) # 800036c8 <__printf>
    80002c90:	0000006f          	j	80002c90 <system_main+0xd4>

0000000080002c94 <cpuid>:
    80002c94:	ff010113          	addi	sp,sp,-16
    80002c98:	00813423          	sd	s0,8(sp)
    80002c9c:	01010413          	addi	s0,sp,16
    80002ca0:	00020513          	mv	a0,tp
    80002ca4:	00813403          	ld	s0,8(sp)
    80002ca8:	0005051b          	sext.w	a0,a0
    80002cac:	01010113          	addi	sp,sp,16
    80002cb0:	00008067          	ret

0000000080002cb4 <mycpu>:
    80002cb4:	ff010113          	addi	sp,sp,-16
    80002cb8:	00813423          	sd	s0,8(sp)
    80002cbc:	01010413          	addi	s0,sp,16
    80002cc0:	00020793          	mv	a5,tp
    80002cc4:	00813403          	ld	s0,8(sp)
    80002cc8:	0007879b          	sext.w	a5,a5
    80002ccc:	00779793          	slli	a5,a5,0x7
    80002cd0:	00004517          	auipc	a0,0x4
    80002cd4:	0b050513          	addi	a0,a0,176 # 80006d80 <cpus>
    80002cd8:	00f50533          	add	a0,a0,a5
    80002cdc:	01010113          	addi	sp,sp,16
    80002ce0:	00008067          	ret

0000000080002ce4 <userinit>:
    80002ce4:	ff010113          	addi	sp,sp,-16
    80002ce8:	00813423          	sd	s0,8(sp)
    80002cec:	01010413          	addi	s0,sp,16
    80002cf0:	00813403          	ld	s0,8(sp)
    80002cf4:	01010113          	addi	sp,sp,16
    80002cf8:	00000317          	auipc	t1,0x0
    80002cfc:	8e430067          	jr	-1820(t1) # 800025dc <main>

0000000080002d00 <either_copyout>:
    80002d00:	ff010113          	addi	sp,sp,-16
    80002d04:	00813023          	sd	s0,0(sp)
    80002d08:	00113423          	sd	ra,8(sp)
    80002d0c:	01010413          	addi	s0,sp,16
    80002d10:	02051663          	bnez	a0,80002d3c <either_copyout+0x3c>
    80002d14:	00058513          	mv	a0,a1
    80002d18:	00060593          	mv	a1,a2
    80002d1c:	0006861b          	sext.w	a2,a3
    80002d20:	00002097          	auipc	ra,0x2
    80002d24:	c54080e7          	jalr	-940(ra) # 80004974 <__memmove>
    80002d28:	00813083          	ld	ra,8(sp)
    80002d2c:	00013403          	ld	s0,0(sp)
    80002d30:	00000513          	li	a0,0
    80002d34:	01010113          	addi	sp,sp,16
    80002d38:	00008067          	ret
    80002d3c:	00002517          	auipc	a0,0x2
    80002d40:	40c50513          	addi	a0,a0,1036 # 80005148 <CONSOLE_STATUS+0x138>
    80002d44:	00001097          	auipc	ra,0x1
    80002d48:	928080e7          	jalr	-1752(ra) # 8000366c <panic>

0000000080002d4c <either_copyin>:
    80002d4c:	ff010113          	addi	sp,sp,-16
    80002d50:	00813023          	sd	s0,0(sp)
    80002d54:	00113423          	sd	ra,8(sp)
    80002d58:	01010413          	addi	s0,sp,16
    80002d5c:	02059463          	bnez	a1,80002d84 <either_copyin+0x38>
    80002d60:	00060593          	mv	a1,a2
    80002d64:	0006861b          	sext.w	a2,a3
    80002d68:	00002097          	auipc	ra,0x2
    80002d6c:	c0c080e7          	jalr	-1012(ra) # 80004974 <__memmove>
    80002d70:	00813083          	ld	ra,8(sp)
    80002d74:	00013403          	ld	s0,0(sp)
    80002d78:	00000513          	li	a0,0
    80002d7c:	01010113          	addi	sp,sp,16
    80002d80:	00008067          	ret
    80002d84:	00002517          	auipc	a0,0x2
    80002d88:	3ec50513          	addi	a0,a0,1004 # 80005170 <CONSOLE_STATUS+0x160>
    80002d8c:	00001097          	auipc	ra,0x1
    80002d90:	8e0080e7          	jalr	-1824(ra) # 8000366c <panic>

0000000080002d94 <trapinit>:
    80002d94:	ff010113          	addi	sp,sp,-16
    80002d98:	00813423          	sd	s0,8(sp)
    80002d9c:	01010413          	addi	s0,sp,16
    80002da0:	00813403          	ld	s0,8(sp)
    80002da4:	00002597          	auipc	a1,0x2
    80002da8:	3f458593          	addi	a1,a1,1012 # 80005198 <CONSOLE_STATUS+0x188>
    80002dac:	00004517          	auipc	a0,0x4
    80002db0:	05450513          	addi	a0,a0,84 # 80006e00 <tickslock>
    80002db4:	01010113          	addi	sp,sp,16
    80002db8:	00001317          	auipc	t1,0x1
    80002dbc:	5c030067          	jr	1472(t1) # 80004378 <initlock>

0000000080002dc0 <trapinithart>:
    80002dc0:	ff010113          	addi	sp,sp,-16
    80002dc4:	00813423          	sd	s0,8(sp)
    80002dc8:	01010413          	addi	s0,sp,16
    80002dcc:	00000797          	auipc	a5,0x0
    80002dd0:	2f478793          	addi	a5,a5,756 # 800030c0 <kernelvec>
    80002dd4:	10579073          	csrw	stvec,a5
    80002dd8:	00813403          	ld	s0,8(sp)
    80002ddc:	01010113          	addi	sp,sp,16
    80002de0:	00008067          	ret

0000000080002de4 <usertrap>:
    80002de4:	ff010113          	addi	sp,sp,-16
    80002de8:	00813423          	sd	s0,8(sp)
    80002dec:	01010413          	addi	s0,sp,16
    80002df0:	00813403          	ld	s0,8(sp)
    80002df4:	01010113          	addi	sp,sp,16
    80002df8:	00008067          	ret

0000000080002dfc <usertrapret>:
    80002dfc:	ff010113          	addi	sp,sp,-16
    80002e00:	00813423          	sd	s0,8(sp)
    80002e04:	01010413          	addi	s0,sp,16
    80002e08:	00813403          	ld	s0,8(sp)
    80002e0c:	01010113          	addi	sp,sp,16
    80002e10:	00008067          	ret

0000000080002e14 <kerneltrap>:
    80002e14:	fe010113          	addi	sp,sp,-32
    80002e18:	00813823          	sd	s0,16(sp)
    80002e1c:	00113c23          	sd	ra,24(sp)
    80002e20:	00913423          	sd	s1,8(sp)
    80002e24:	02010413          	addi	s0,sp,32
    80002e28:	142025f3          	csrr	a1,scause
    80002e2c:	100027f3          	csrr	a5,sstatus
    80002e30:	0027f793          	andi	a5,a5,2
    80002e34:	10079c63          	bnez	a5,80002f4c <kerneltrap+0x138>
    80002e38:	142027f3          	csrr	a5,scause
    80002e3c:	0207ce63          	bltz	a5,80002e78 <kerneltrap+0x64>
    80002e40:	00002517          	auipc	a0,0x2
    80002e44:	3a050513          	addi	a0,a0,928 # 800051e0 <CONSOLE_STATUS+0x1d0>
    80002e48:	00001097          	auipc	ra,0x1
    80002e4c:	880080e7          	jalr	-1920(ra) # 800036c8 <__printf>
    80002e50:	141025f3          	csrr	a1,sepc
    80002e54:	14302673          	csrr	a2,stval
    80002e58:	00002517          	auipc	a0,0x2
    80002e5c:	39850513          	addi	a0,a0,920 # 800051f0 <CONSOLE_STATUS+0x1e0>
    80002e60:	00001097          	auipc	ra,0x1
    80002e64:	868080e7          	jalr	-1944(ra) # 800036c8 <__printf>
    80002e68:	00002517          	auipc	a0,0x2
    80002e6c:	3a050513          	addi	a0,a0,928 # 80005208 <CONSOLE_STATUS+0x1f8>
    80002e70:	00000097          	auipc	ra,0x0
    80002e74:	7fc080e7          	jalr	2044(ra) # 8000366c <panic>
    80002e78:	0ff7f713          	andi	a4,a5,255
    80002e7c:	00900693          	li	a3,9
    80002e80:	04d70063          	beq	a4,a3,80002ec0 <kerneltrap+0xac>
    80002e84:	fff00713          	li	a4,-1
    80002e88:	03f71713          	slli	a4,a4,0x3f
    80002e8c:	00170713          	addi	a4,a4,1
    80002e90:	fae798e3          	bne	a5,a4,80002e40 <kerneltrap+0x2c>
    80002e94:	00000097          	auipc	ra,0x0
    80002e98:	e00080e7          	jalr	-512(ra) # 80002c94 <cpuid>
    80002e9c:	06050663          	beqz	a0,80002f08 <kerneltrap+0xf4>
    80002ea0:	144027f3          	csrr	a5,sip
    80002ea4:	ffd7f793          	andi	a5,a5,-3
    80002ea8:	14479073          	csrw	sip,a5
    80002eac:	01813083          	ld	ra,24(sp)
    80002eb0:	01013403          	ld	s0,16(sp)
    80002eb4:	00813483          	ld	s1,8(sp)
    80002eb8:	02010113          	addi	sp,sp,32
    80002ebc:	00008067          	ret
    80002ec0:	00000097          	auipc	ra,0x0
    80002ec4:	3c4080e7          	jalr	964(ra) # 80003284 <plic_claim>
    80002ec8:	00a00793          	li	a5,10
    80002ecc:	00050493          	mv	s1,a0
    80002ed0:	06f50863          	beq	a0,a5,80002f40 <kerneltrap+0x12c>
    80002ed4:	fc050ce3          	beqz	a0,80002eac <kerneltrap+0x98>
    80002ed8:	00050593          	mv	a1,a0
    80002edc:	00002517          	auipc	a0,0x2
    80002ee0:	2e450513          	addi	a0,a0,740 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002ee4:	00000097          	auipc	ra,0x0
    80002ee8:	7e4080e7          	jalr	2020(ra) # 800036c8 <__printf>
    80002eec:	01013403          	ld	s0,16(sp)
    80002ef0:	01813083          	ld	ra,24(sp)
    80002ef4:	00048513          	mv	a0,s1
    80002ef8:	00813483          	ld	s1,8(sp)
    80002efc:	02010113          	addi	sp,sp,32
    80002f00:	00000317          	auipc	t1,0x0
    80002f04:	3bc30067          	jr	956(t1) # 800032bc <plic_complete>
    80002f08:	00004517          	auipc	a0,0x4
    80002f0c:	ef850513          	addi	a0,a0,-264 # 80006e00 <tickslock>
    80002f10:	00001097          	auipc	ra,0x1
    80002f14:	48c080e7          	jalr	1164(ra) # 8000439c <acquire>
    80002f18:	00003717          	auipc	a4,0x3
    80002f1c:	d7c70713          	addi	a4,a4,-644 # 80005c94 <ticks>
    80002f20:	00072783          	lw	a5,0(a4)
    80002f24:	00004517          	auipc	a0,0x4
    80002f28:	edc50513          	addi	a0,a0,-292 # 80006e00 <tickslock>
    80002f2c:	0017879b          	addiw	a5,a5,1
    80002f30:	00f72023          	sw	a5,0(a4)
    80002f34:	00001097          	auipc	ra,0x1
    80002f38:	534080e7          	jalr	1332(ra) # 80004468 <release>
    80002f3c:	f65ff06f          	j	80002ea0 <kerneltrap+0x8c>
    80002f40:	00001097          	auipc	ra,0x1
    80002f44:	090080e7          	jalr	144(ra) # 80003fd0 <uartintr>
    80002f48:	fa5ff06f          	j	80002eec <kerneltrap+0xd8>
    80002f4c:	00002517          	auipc	a0,0x2
    80002f50:	25450513          	addi	a0,a0,596 # 800051a0 <CONSOLE_STATUS+0x190>
    80002f54:	00000097          	auipc	ra,0x0
    80002f58:	718080e7          	jalr	1816(ra) # 8000366c <panic>

0000000080002f5c <clockintr>:
    80002f5c:	fe010113          	addi	sp,sp,-32
    80002f60:	00813823          	sd	s0,16(sp)
    80002f64:	00913423          	sd	s1,8(sp)
    80002f68:	00113c23          	sd	ra,24(sp)
    80002f6c:	02010413          	addi	s0,sp,32
    80002f70:	00004497          	auipc	s1,0x4
    80002f74:	e9048493          	addi	s1,s1,-368 # 80006e00 <tickslock>
    80002f78:	00048513          	mv	a0,s1
    80002f7c:	00001097          	auipc	ra,0x1
    80002f80:	420080e7          	jalr	1056(ra) # 8000439c <acquire>
    80002f84:	00003717          	auipc	a4,0x3
    80002f88:	d1070713          	addi	a4,a4,-752 # 80005c94 <ticks>
    80002f8c:	00072783          	lw	a5,0(a4)
    80002f90:	01013403          	ld	s0,16(sp)
    80002f94:	01813083          	ld	ra,24(sp)
    80002f98:	00048513          	mv	a0,s1
    80002f9c:	0017879b          	addiw	a5,a5,1
    80002fa0:	00813483          	ld	s1,8(sp)
    80002fa4:	00f72023          	sw	a5,0(a4)
    80002fa8:	02010113          	addi	sp,sp,32
    80002fac:	00001317          	auipc	t1,0x1
    80002fb0:	4bc30067          	jr	1212(t1) # 80004468 <release>

0000000080002fb4 <devintr>:
    80002fb4:	142027f3          	csrr	a5,scause
    80002fb8:	00000513          	li	a0,0
    80002fbc:	0007c463          	bltz	a5,80002fc4 <devintr+0x10>
    80002fc0:	00008067          	ret
    80002fc4:	fe010113          	addi	sp,sp,-32
    80002fc8:	00813823          	sd	s0,16(sp)
    80002fcc:	00113c23          	sd	ra,24(sp)
    80002fd0:	00913423          	sd	s1,8(sp)
    80002fd4:	02010413          	addi	s0,sp,32
    80002fd8:	0ff7f713          	andi	a4,a5,255
    80002fdc:	00900693          	li	a3,9
    80002fe0:	04d70c63          	beq	a4,a3,80003038 <devintr+0x84>
    80002fe4:	fff00713          	li	a4,-1
    80002fe8:	03f71713          	slli	a4,a4,0x3f
    80002fec:	00170713          	addi	a4,a4,1
    80002ff0:	00e78c63          	beq	a5,a4,80003008 <devintr+0x54>
    80002ff4:	01813083          	ld	ra,24(sp)
    80002ff8:	01013403          	ld	s0,16(sp)
    80002ffc:	00813483          	ld	s1,8(sp)
    80003000:	02010113          	addi	sp,sp,32
    80003004:	00008067          	ret
    80003008:	00000097          	auipc	ra,0x0
    8000300c:	c8c080e7          	jalr	-884(ra) # 80002c94 <cpuid>
    80003010:	06050663          	beqz	a0,8000307c <devintr+0xc8>
    80003014:	144027f3          	csrr	a5,sip
    80003018:	ffd7f793          	andi	a5,a5,-3
    8000301c:	14479073          	csrw	sip,a5
    80003020:	01813083          	ld	ra,24(sp)
    80003024:	01013403          	ld	s0,16(sp)
    80003028:	00813483          	ld	s1,8(sp)
    8000302c:	00200513          	li	a0,2
    80003030:	02010113          	addi	sp,sp,32
    80003034:	00008067          	ret
    80003038:	00000097          	auipc	ra,0x0
    8000303c:	24c080e7          	jalr	588(ra) # 80003284 <plic_claim>
    80003040:	00a00793          	li	a5,10
    80003044:	00050493          	mv	s1,a0
    80003048:	06f50663          	beq	a0,a5,800030b4 <devintr+0x100>
    8000304c:	00100513          	li	a0,1
    80003050:	fa0482e3          	beqz	s1,80002ff4 <devintr+0x40>
    80003054:	00048593          	mv	a1,s1
    80003058:	00002517          	auipc	a0,0x2
    8000305c:	16850513          	addi	a0,a0,360 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80003060:	00000097          	auipc	ra,0x0
    80003064:	668080e7          	jalr	1640(ra) # 800036c8 <__printf>
    80003068:	00048513          	mv	a0,s1
    8000306c:	00000097          	auipc	ra,0x0
    80003070:	250080e7          	jalr	592(ra) # 800032bc <plic_complete>
    80003074:	00100513          	li	a0,1
    80003078:	f7dff06f          	j	80002ff4 <devintr+0x40>
    8000307c:	00004517          	auipc	a0,0x4
    80003080:	d8450513          	addi	a0,a0,-636 # 80006e00 <tickslock>
    80003084:	00001097          	auipc	ra,0x1
    80003088:	318080e7          	jalr	792(ra) # 8000439c <acquire>
    8000308c:	00003717          	auipc	a4,0x3
    80003090:	c0870713          	addi	a4,a4,-1016 # 80005c94 <ticks>
    80003094:	00072783          	lw	a5,0(a4)
    80003098:	00004517          	auipc	a0,0x4
    8000309c:	d6850513          	addi	a0,a0,-664 # 80006e00 <tickslock>
    800030a0:	0017879b          	addiw	a5,a5,1
    800030a4:	00f72023          	sw	a5,0(a4)
    800030a8:	00001097          	auipc	ra,0x1
    800030ac:	3c0080e7          	jalr	960(ra) # 80004468 <release>
    800030b0:	f65ff06f          	j	80003014 <devintr+0x60>
    800030b4:	00001097          	auipc	ra,0x1
    800030b8:	f1c080e7          	jalr	-228(ra) # 80003fd0 <uartintr>
    800030bc:	fadff06f          	j	80003068 <devintr+0xb4>

00000000800030c0 <kernelvec>:
    800030c0:	f0010113          	addi	sp,sp,-256
    800030c4:	00113023          	sd	ra,0(sp)
    800030c8:	00213423          	sd	sp,8(sp)
    800030cc:	00313823          	sd	gp,16(sp)
    800030d0:	00413c23          	sd	tp,24(sp)
    800030d4:	02513023          	sd	t0,32(sp)
    800030d8:	02613423          	sd	t1,40(sp)
    800030dc:	02713823          	sd	t2,48(sp)
    800030e0:	02813c23          	sd	s0,56(sp)
    800030e4:	04913023          	sd	s1,64(sp)
    800030e8:	04a13423          	sd	a0,72(sp)
    800030ec:	04b13823          	sd	a1,80(sp)
    800030f0:	04c13c23          	sd	a2,88(sp)
    800030f4:	06d13023          	sd	a3,96(sp)
    800030f8:	06e13423          	sd	a4,104(sp)
    800030fc:	06f13823          	sd	a5,112(sp)
    80003100:	07013c23          	sd	a6,120(sp)
    80003104:	09113023          	sd	a7,128(sp)
    80003108:	09213423          	sd	s2,136(sp)
    8000310c:	09313823          	sd	s3,144(sp)
    80003110:	09413c23          	sd	s4,152(sp)
    80003114:	0b513023          	sd	s5,160(sp)
    80003118:	0b613423          	sd	s6,168(sp)
    8000311c:	0b713823          	sd	s7,176(sp)
    80003120:	0b813c23          	sd	s8,184(sp)
    80003124:	0d913023          	sd	s9,192(sp)
    80003128:	0da13423          	sd	s10,200(sp)
    8000312c:	0db13823          	sd	s11,208(sp)
    80003130:	0dc13c23          	sd	t3,216(sp)
    80003134:	0fd13023          	sd	t4,224(sp)
    80003138:	0fe13423          	sd	t5,232(sp)
    8000313c:	0ff13823          	sd	t6,240(sp)
    80003140:	cd5ff0ef          	jal	ra,80002e14 <kerneltrap>
    80003144:	00013083          	ld	ra,0(sp)
    80003148:	00813103          	ld	sp,8(sp)
    8000314c:	01013183          	ld	gp,16(sp)
    80003150:	02013283          	ld	t0,32(sp)
    80003154:	02813303          	ld	t1,40(sp)
    80003158:	03013383          	ld	t2,48(sp)
    8000315c:	03813403          	ld	s0,56(sp)
    80003160:	04013483          	ld	s1,64(sp)
    80003164:	04813503          	ld	a0,72(sp)
    80003168:	05013583          	ld	a1,80(sp)
    8000316c:	05813603          	ld	a2,88(sp)
    80003170:	06013683          	ld	a3,96(sp)
    80003174:	06813703          	ld	a4,104(sp)
    80003178:	07013783          	ld	a5,112(sp)
    8000317c:	07813803          	ld	a6,120(sp)
    80003180:	08013883          	ld	a7,128(sp)
    80003184:	08813903          	ld	s2,136(sp)
    80003188:	09013983          	ld	s3,144(sp)
    8000318c:	09813a03          	ld	s4,152(sp)
    80003190:	0a013a83          	ld	s5,160(sp)
    80003194:	0a813b03          	ld	s6,168(sp)
    80003198:	0b013b83          	ld	s7,176(sp)
    8000319c:	0b813c03          	ld	s8,184(sp)
    800031a0:	0c013c83          	ld	s9,192(sp)
    800031a4:	0c813d03          	ld	s10,200(sp)
    800031a8:	0d013d83          	ld	s11,208(sp)
    800031ac:	0d813e03          	ld	t3,216(sp)
    800031b0:	0e013e83          	ld	t4,224(sp)
    800031b4:	0e813f03          	ld	t5,232(sp)
    800031b8:	0f013f83          	ld	t6,240(sp)
    800031bc:	10010113          	addi	sp,sp,256
    800031c0:	10200073          	sret
    800031c4:	00000013          	nop
    800031c8:	00000013          	nop
    800031cc:	00000013          	nop

00000000800031d0 <timervec>:
    800031d0:	34051573          	csrrw	a0,mscratch,a0
    800031d4:	00b53023          	sd	a1,0(a0)
    800031d8:	00c53423          	sd	a2,8(a0)
    800031dc:	00d53823          	sd	a3,16(a0)
    800031e0:	01853583          	ld	a1,24(a0)
    800031e4:	02053603          	ld	a2,32(a0)
    800031e8:	0005b683          	ld	a3,0(a1)
    800031ec:	00c686b3          	add	a3,a3,a2
    800031f0:	00d5b023          	sd	a3,0(a1)
    800031f4:	00200593          	li	a1,2
    800031f8:	14459073          	csrw	sip,a1
    800031fc:	01053683          	ld	a3,16(a0)
    80003200:	00853603          	ld	a2,8(a0)
    80003204:	00053583          	ld	a1,0(a0)
    80003208:	34051573          	csrrw	a0,mscratch,a0
    8000320c:	30200073          	mret

0000000080003210 <plicinit>:
    80003210:	ff010113          	addi	sp,sp,-16
    80003214:	00813423          	sd	s0,8(sp)
    80003218:	01010413          	addi	s0,sp,16
    8000321c:	00813403          	ld	s0,8(sp)
    80003220:	0c0007b7          	lui	a5,0xc000
    80003224:	00100713          	li	a4,1
    80003228:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000322c:	00e7a223          	sw	a4,4(a5)
    80003230:	01010113          	addi	sp,sp,16
    80003234:	00008067          	ret

0000000080003238 <plicinithart>:
    80003238:	ff010113          	addi	sp,sp,-16
    8000323c:	00813023          	sd	s0,0(sp)
    80003240:	00113423          	sd	ra,8(sp)
    80003244:	01010413          	addi	s0,sp,16
    80003248:	00000097          	auipc	ra,0x0
    8000324c:	a4c080e7          	jalr	-1460(ra) # 80002c94 <cpuid>
    80003250:	0085171b          	slliw	a4,a0,0x8
    80003254:	0c0027b7          	lui	a5,0xc002
    80003258:	00e787b3          	add	a5,a5,a4
    8000325c:	40200713          	li	a4,1026
    80003260:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80003264:	00813083          	ld	ra,8(sp)
    80003268:	00013403          	ld	s0,0(sp)
    8000326c:	00d5151b          	slliw	a0,a0,0xd
    80003270:	0c2017b7          	lui	a5,0xc201
    80003274:	00a78533          	add	a0,a5,a0
    80003278:	00052023          	sw	zero,0(a0)
    8000327c:	01010113          	addi	sp,sp,16
    80003280:	00008067          	ret

0000000080003284 <plic_claim>:
    80003284:	ff010113          	addi	sp,sp,-16
    80003288:	00813023          	sd	s0,0(sp)
    8000328c:	00113423          	sd	ra,8(sp)
    80003290:	01010413          	addi	s0,sp,16
    80003294:	00000097          	auipc	ra,0x0
    80003298:	a00080e7          	jalr	-1536(ra) # 80002c94 <cpuid>
    8000329c:	00813083          	ld	ra,8(sp)
    800032a0:	00013403          	ld	s0,0(sp)
    800032a4:	00d5151b          	slliw	a0,a0,0xd
    800032a8:	0c2017b7          	lui	a5,0xc201
    800032ac:	00a78533          	add	a0,a5,a0
    800032b0:	00452503          	lw	a0,4(a0)
    800032b4:	01010113          	addi	sp,sp,16
    800032b8:	00008067          	ret

00000000800032bc <plic_complete>:
    800032bc:	fe010113          	addi	sp,sp,-32
    800032c0:	00813823          	sd	s0,16(sp)
    800032c4:	00913423          	sd	s1,8(sp)
    800032c8:	00113c23          	sd	ra,24(sp)
    800032cc:	02010413          	addi	s0,sp,32
    800032d0:	00050493          	mv	s1,a0
    800032d4:	00000097          	auipc	ra,0x0
    800032d8:	9c0080e7          	jalr	-1600(ra) # 80002c94 <cpuid>
    800032dc:	01813083          	ld	ra,24(sp)
    800032e0:	01013403          	ld	s0,16(sp)
    800032e4:	00d5179b          	slliw	a5,a0,0xd
    800032e8:	0c201737          	lui	a4,0xc201
    800032ec:	00f707b3          	add	a5,a4,a5
    800032f0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800032f4:	00813483          	ld	s1,8(sp)
    800032f8:	02010113          	addi	sp,sp,32
    800032fc:	00008067          	ret

0000000080003300 <consolewrite>:
    80003300:	fb010113          	addi	sp,sp,-80
    80003304:	04813023          	sd	s0,64(sp)
    80003308:	04113423          	sd	ra,72(sp)
    8000330c:	02913c23          	sd	s1,56(sp)
    80003310:	03213823          	sd	s2,48(sp)
    80003314:	03313423          	sd	s3,40(sp)
    80003318:	03413023          	sd	s4,32(sp)
    8000331c:	01513c23          	sd	s5,24(sp)
    80003320:	05010413          	addi	s0,sp,80
    80003324:	06c05c63          	blez	a2,8000339c <consolewrite+0x9c>
    80003328:	00060993          	mv	s3,a2
    8000332c:	00050a13          	mv	s4,a0
    80003330:	00058493          	mv	s1,a1
    80003334:	00000913          	li	s2,0
    80003338:	fff00a93          	li	s5,-1
    8000333c:	01c0006f          	j	80003358 <consolewrite+0x58>
    80003340:	fbf44503          	lbu	a0,-65(s0)
    80003344:	0019091b          	addiw	s2,s2,1
    80003348:	00148493          	addi	s1,s1,1
    8000334c:	00001097          	auipc	ra,0x1
    80003350:	a9c080e7          	jalr	-1380(ra) # 80003de8 <uartputc>
    80003354:	03298063          	beq	s3,s2,80003374 <consolewrite+0x74>
    80003358:	00048613          	mv	a2,s1
    8000335c:	00100693          	li	a3,1
    80003360:	000a0593          	mv	a1,s4
    80003364:	fbf40513          	addi	a0,s0,-65
    80003368:	00000097          	auipc	ra,0x0
    8000336c:	9e4080e7          	jalr	-1564(ra) # 80002d4c <either_copyin>
    80003370:	fd5518e3          	bne	a0,s5,80003340 <consolewrite+0x40>
    80003374:	04813083          	ld	ra,72(sp)
    80003378:	04013403          	ld	s0,64(sp)
    8000337c:	03813483          	ld	s1,56(sp)
    80003380:	02813983          	ld	s3,40(sp)
    80003384:	02013a03          	ld	s4,32(sp)
    80003388:	01813a83          	ld	s5,24(sp)
    8000338c:	00090513          	mv	a0,s2
    80003390:	03013903          	ld	s2,48(sp)
    80003394:	05010113          	addi	sp,sp,80
    80003398:	00008067          	ret
    8000339c:	00000913          	li	s2,0
    800033a0:	fd5ff06f          	j	80003374 <consolewrite+0x74>

00000000800033a4 <consoleread>:
    800033a4:	f9010113          	addi	sp,sp,-112
    800033a8:	06813023          	sd	s0,96(sp)
    800033ac:	04913c23          	sd	s1,88(sp)
    800033b0:	05213823          	sd	s2,80(sp)
    800033b4:	05313423          	sd	s3,72(sp)
    800033b8:	05413023          	sd	s4,64(sp)
    800033bc:	03513c23          	sd	s5,56(sp)
    800033c0:	03613823          	sd	s6,48(sp)
    800033c4:	03713423          	sd	s7,40(sp)
    800033c8:	03813023          	sd	s8,32(sp)
    800033cc:	06113423          	sd	ra,104(sp)
    800033d0:	01913c23          	sd	s9,24(sp)
    800033d4:	07010413          	addi	s0,sp,112
    800033d8:	00060b93          	mv	s7,a2
    800033dc:	00050913          	mv	s2,a0
    800033e0:	00058c13          	mv	s8,a1
    800033e4:	00060b1b          	sext.w	s6,a2
    800033e8:	00004497          	auipc	s1,0x4
    800033ec:	a3048493          	addi	s1,s1,-1488 # 80006e18 <cons>
    800033f0:	00400993          	li	s3,4
    800033f4:	fff00a13          	li	s4,-1
    800033f8:	00a00a93          	li	s5,10
    800033fc:	05705e63          	blez	s7,80003458 <consoleread+0xb4>
    80003400:	09c4a703          	lw	a4,156(s1)
    80003404:	0984a783          	lw	a5,152(s1)
    80003408:	0007071b          	sext.w	a4,a4
    8000340c:	08e78463          	beq	a5,a4,80003494 <consoleread+0xf0>
    80003410:	07f7f713          	andi	a4,a5,127
    80003414:	00e48733          	add	a4,s1,a4
    80003418:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000341c:	0017869b          	addiw	a3,a5,1
    80003420:	08d4ac23          	sw	a3,152(s1)
    80003424:	00070c9b          	sext.w	s9,a4
    80003428:	0b370663          	beq	a4,s3,800034d4 <consoleread+0x130>
    8000342c:	00100693          	li	a3,1
    80003430:	f9f40613          	addi	a2,s0,-97
    80003434:	000c0593          	mv	a1,s8
    80003438:	00090513          	mv	a0,s2
    8000343c:	f8e40fa3          	sb	a4,-97(s0)
    80003440:	00000097          	auipc	ra,0x0
    80003444:	8c0080e7          	jalr	-1856(ra) # 80002d00 <either_copyout>
    80003448:	01450863          	beq	a0,s4,80003458 <consoleread+0xb4>
    8000344c:	001c0c13          	addi	s8,s8,1
    80003450:	fffb8b9b          	addiw	s7,s7,-1
    80003454:	fb5c94e3          	bne	s9,s5,800033fc <consoleread+0x58>
    80003458:	000b851b          	sext.w	a0,s7
    8000345c:	06813083          	ld	ra,104(sp)
    80003460:	06013403          	ld	s0,96(sp)
    80003464:	05813483          	ld	s1,88(sp)
    80003468:	05013903          	ld	s2,80(sp)
    8000346c:	04813983          	ld	s3,72(sp)
    80003470:	04013a03          	ld	s4,64(sp)
    80003474:	03813a83          	ld	s5,56(sp)
    80003478:	02813b83          	ld	s7,40(sp)
    8000347c:	02013c03          	ld	s8,32(sp)
    80003480:	01813c83          	ld	s9,24(sp)
    80003484:	40ab053b          	subw	a0,s6,a0
    80003488:	03013b03          	ld	s6,48(sp)
    8000348c:	07010113          	addi	sp,sp,112
    80003490:	00008067          	ret
    80003494:	00001097          	auipc	ra,0x1
    80003498:	1d8080e7          	jalr	472(ra) # 8000466c <push_on>
    8000349c:	0984a703          	lw	a4,152(s1)
    800034a0:	09c4a783          	lw	a5,156(s1)
    800034a4:	0007879b          	sext.w	a5,a5
    800034a8:	fef70ce3          	beq	a4,a5,800034a0 <consoleread+0xfc>
    800034ac:	00001097          	auipc	ra,0x1
    800034b0:	234080e7          	jalr	564(ra) # 800046e0 <pop_on>
    800034b4:	0984a783          	lw	a5,152(s1)
    800034b8:	07f7f713          	andi	a4,a5,127
    800034bc:	00e48733          	add	a4,s1,a4
    800034c0:	01874703          	lbu	a4,24(a4)
    800034c4:	0017869b          	addiw	a3,a5,1
    800034c8:	08d4ac23          	sw	a3,152(s1)
    800034cc:	00070c9b          	sext.w	s9,a4
    800034d0:	f5371ee3          	bne	a4,s3,8000342c <consoleread+0x88>
    800034d4:	000b851b          	sext.w	a0,s7
    800034d8:	f96bf2e3          	bgeu	s7,s6,8000345c <consoleread+0xb8>
    800034dc:	08f4ac23          	sw	a5,152(s1)
    800034e0:	f7dff06f          	j	8000345c <consoleread+0xb8>

00000000800034e4 <consputc>:
    800034e4:	10000793          	li	a5,256
    800034e8:	00f50663          	beq	a0,a5,800034f4 <consputc+0x10>
    800034ec:	00001317          	auipc	t1,0x1
    800034f0:	9f430067          	jr	-1548(t1) # 80003ee0 <uartputc_sync>
    800034f4:	ff010113          	addi	sp,sp,-16
    800034f8:	00113423          	sd	ra,8(sp)
    800034fc:	00813023          	sd	s0,0(sp)
    80003500:	01010413          	addi	s0,sp,16
    80003504:	00800513          	li	a0,8
    80003508:	00001097          	auipc	ra,0x1
    8000350c:	9d8080e7          	jalr	-1576(ra) # 80003ee0 <uartputc_sync>
    80003510:	02000513          	li	a0,32
    80003514:	00001097          	auipc	ra,0x1
    80003518:	9cc080e7          	jalr	-1588(ra) # 80003ee0 <uartputc_sync>
    8000351c:	00013403          	ld	s0,0(sp)
    80003520:	00813083          	ld	ra,8(sp)
    80003524:	00800513          	li	a0,8
    80003528:	01010113          	addi	sp,sp,16
    8000352c:	00001317          	auipc	t1,0x1
    80003530:	9b430067          	jr	-1612(t1) # 80003ee0 <uartputc_sync>

0000000080003534 <consoleintr>:
    80003534:	fe010113          	addi	sp,sp,-32
    80003538:	00813823          	sd	s0,16(sp)
    8000353c:	00913423          	sd	s1,8(sp)
    80003540:	01213023          	sd	s2,0(sp)
    80003544:	00113c23          	sd	ra,24(sp)
    80003548:	02010413          	addi	s0,sp,32
    8000354c:	00004917          	auipc	s2,0x4
    80003550:	8cc90913          	addi	s2,s2,-1844 # 80006e18 <cons>
    80003554:	00050493          	mv	s1,a0
    80003558:	00090513          	mv	a0,s2
    8000355c:	00001097          	auipc	ra,0x1
    80003560:	e40080e7          	jalr	-448(ra) # 8000439c <acquire>
    80003564:	02048c63          	beqz	s1,8000359c <consoleintr+0x68>
    80003568:	0a092783          	lw	a5,160(s2)
    8000356c:	09892703          	lw	a4,152(s2)
    80003570:	07f00693          	li	a3,127
    80003574:	40e7873b          	subw	a4,a5,a4
    80003578:	02e6e263          	bltu	a3,a4,8000359c <consoleintr+0x68>
    8000357c:	00d00713          	li	a4,13
    80003580:	04e48063          	beq	s1,a4,800035c0 <consoleintr+0x8c>
    80003584:	07f7f713          	andi	a4,a5,127
    80003588:	00e90733          	add	a4,s2,a4
    8000358c:	0017879b          	addiw	a5,a5,1
    80003590:	0af92023          	sw	a5,160(s2)
    80003594:	00970c23          	sb	s1,24(a4)
    80003598:	08f92e23          	sw	a5,156(s2)
    8000359c:	01013403          	ld	s0,16(sp)
    800035a0:	01813083          	ld	ra,24(sp)
    800035a4:	00813483          	ld	s1,8(sp)
    800035a8:	00013903          	ld	s2,0(sp)
    800035ac:	00004517          	auipc	a0,0x4
    800035b0:	86c50513          	addi	a0,a0,-1940 # 80006e18 <cons>
    800035b4:	02010113          	addi	sp,sp,32
    800035b8:	00001317          	auipc	t1,0x1
    800035bc:	eb030067          	jr	-336(t1) # 80004468 <release>
    800035c0:	00a00493          	li	s1,10
    800035c4:	fc1ff06f          	j	80003584 <consoleintr+0x50>

00000000800035c8 <consoleinit>:
    800035c8:	fe010113          	addi	sp,sp,-32
    800035cc:	00113c23          	sd	ra,24(sp)
    800035d0:	00813823          	sd	s0,16(sp)
    800035d4:	00913423          	sd	s1,8(sp)
    800035d8:	02010413          	addi	s0,sp,32
    800035dc:	00004497          	auipc	s1,0x4
    800035e0:	83c48493          	addi	s1,s1,-1988 # 80006e18 <cons>
    800035e4:	00048513          	mv	a0,s1
    800035e8:	00002597          	auipc	a1,0x2
    800035ec:	c3058593          	addi	a1,a1,-976 # 80005218 <CONSOLE_STATUS+0x208>
    800035f0:	00001097          	auipc	ra,0x1
    800035f4:	d88080e7          	jalr	-632(ra) # 80004378 <initlock>
    800035f8:	00000097          	auipc	ra,0x0
    800035fc:	7ac080e7          	jalr	1964(ra) # 80003da4 <uartinit>
    80003600:	01813083          	ld	ra,24(sp)
    80003604:	01013403          	ld	s0,16(sp)
    80003608:	00000797          	auipc	a5,0x0
    8000360c:	d9c78793          	addi	a5,a5,-612 # 800033a4 <consoleread>
    80003610:	0af4bc23          	sd	a5,184(s1)
    80003614:	00000797          	auipc	a5,0x0
    80003618:	cec78793          	addi	a5,a5,-788 # 80003300 <consolewrite>
    8000361c:	0cf4b023          	sd	a5,192(s1)
    80003620:	00813483          	ld	s1,8(sp)
    80003624:	02010113          	addi	sp,sp,32
    80003628:	00008067          	ret

000000008000362c <console_read>:
    8000362c:	ff010113          	addi	sp,sp,-16
    80003630:	00813423          	sd	s0,8(sp)
    80003634:	01010413          	addi	s0,sp,16
    80003638:	00813403          	ld	s0,8(sp)
    8000363c:	00004317          	auipc	t1,0x4
    80003640:	89433303          	ld	t1,-1900(t1) # 80006ed0 <devsw+0x10>
    80003644:	01010113          	addi	sp,sp,16
    80003648:	00030067          	jr	t1

000000008000364c <console_write>:
    8000364c:	ff010113          	addi	sp,sp,-16
    80003650:	00813423          	sd	s0,8(sp)
    80003654:	01010413          	addi	s0,sp,16
    80003658:	00813403          	ld	s0,8(sp)
    8000365c:	00004317          	auipc	t1,0x4
    80003660:	87c33303          	ld	t1,-1924(t1) # 80006ed8 <devsw+0x18>
    80003664:	01010113          	addi	sp,sp,16
    80003668:	00030067          	jr	t1

000000008000366c <panic>:
    8000366c:	fe010113          	addi	sp,sp,-32
    80003670:	00113c23          	sd	ra,24(sp)
    80003674:	00813823          	sd	s0,16(sp)
    80003678:	00913423          	sd	s1,8(sp)
    8000367c:	02010413          	addi	s0,sp,32
    80003680:	00050493          	mv	s1,a0
    80003684:	00002517          	auipc	a0,0x2
    80003688:	b9c50513          	addi	a0,a0,-1124 # 80005220 <CONSOLE_STATUS+0x210>
    8000368c:	00004797          	auipc	a5,0x4
    80003690:	8e07a623          	sw	zero,-1812(a5) # 80006f78 <pr+0x18>
    80003694:	00000097          	auipc	ra,0x0
    80003698:	034080e7          	jalr	52(ra) # 800036c8 <__printf>
    8000369c:	00048513          	mv	a0,s1
    800036a0:	00000097          	auipc	ra,0x0
    800036a4:	028080e7          	jalr	40(ra) # 800036c8 <__printf>
    800036a8:	00002517          	auipc	a0,0x2
    800036ac:	b5850513          	addi	a0,a0,-1192 # 80005200 <CONSOLE_STATUS+0x1f0>
    800036b0:	00000097          	auipc	ra,0x0
    800036b4:	018080e7          	jalr	24(ra) # 800036c8 <__printf>
    800036b8:	00100793          	li	a5,1
    800036bc:	00002717          	auipc	a4,0x2
    800036c0:	5cf72e23          	sw	a5,1500(a4) # 80005c98 <panicked>
    800036c4:	0000006f          	j	800036c4 <panic+0x58>

00000000800036c8 <__printf>:
    800036c8:	f3010113          	addi	sp,sp,-208
    800036cc:	08813023          	sd	s0,128(sp)
    800036d0:	07313423          	sd	s3,104(sp)
    800036d4:	09010413          	addi	s0,sp,144
    800036d8:	05813023          	sd	s8,64(sp)
    800036dc:	08113423          	sd	ra,136(sp)
    800036e0:	06913c23          	sd	s1,120(sp)
    800036e4:	07213823          	sd	s2,112(sp)
    800036e8:	07413023          	sd	s4,96(sp)
    800036ec:	05513c23          	sd	s5,88(sp)
    800036f0:	05613823          	sd	s6,80(sp)
    800036f4:	05713423          	sd	s7,72(sp)
    800036f8:	03913c23          	sd	s9,56(sp)
    800036fc:	03a13823          	sd	s10,48(sp)
    80003700:	03b13423          	sd	s11,40(sp)
    80003704:	00004317          	auipc	t1,0x4
    80003708:	85c30313          	addi	t1,t1,-1956 # 80006f60 <pr>
    8000370c:	01832c03          	lw	s8,24(t1)
    80003710:	00b43423          	sd	a1,8(s0)
    80003714:	00c43823          	sd	a2,16(s0)
    80003718:	00d43c23          	sd	a3,24(s0)
    8000371c:	02e43023          	sd	a4,32(s0)
    80003720:	02f43423          	sd	a5,40(s0)
    80003724:	03043823          	sd	a6,48(s0)
    80003728:	03143c23          	sd	a7,56(s0)
    8000372c:	00050993          	mv	s3,a0
    80003730:	4a0c1663          	bnez	s8,80003bdc <__printf+0x514>
    80003734:	60098c63          	beqz	s3,80003d4c <__printf+0x684>
    80003738:	0009c503          	lbu	a0,0(s3)
    8000373c:	00840793          	addi	a5,s0,8
    80003740:	f6f43c23          	sd	a5,-136(s0)
    80003744:	00000493          	li	s1,0
    80003748:	22050063          	beqz	a0,80003968 <__printf+0x2a0>
    8000374c:	00002a37          	lui	s4,0x2
    80003750:	00018ab7          	lui	s5,0x18
    80003754:	000f4b37          	lui	s6,0xf4
    80003758:	00989bb7          	lui	s7,0x989
    8000375c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80003760:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80003764:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80003768:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000376c:	00148c9b          	addiw	s9,s1,1
    80003770:	02500793          	li	a5,37
    80003774:	01998933          	add	s2,s3,s9
    80003778:	38f51263          	bne	a0,a5,80003afc <__printf+0x434>
    8000377c:	00094783          	lbu	a5,0(s2)
    80003780:	00078c9b          	sext.w	s9,a5
    80003784:	1e078263          	beqz	a5,80003968 <__printf+0x2a0>
    80003788:	0024849b          	addiw	s1,s1,2
    8000378c:	07000713          	li	a4,112
    80003790:	00998933          	add	s2,s3,s1
    80003794:	38e78a63          	beq	a5,a4,80003b28 <__printf+0x460>
    80003798:	20f76863          	bltu	a4,a5,800039a8 <__printf+0x2e0>
    8000379c:	42a78863          	beq	a5,a0,80003bcc <__printf+0x504>
    800037a0:	06400713          	li	a4,100
    800037a4:	40e79663          	bne	a5,a4,80003bb0 <__printf+0x4e8>
    800037a8:	f7843783          	ld	a5,-136(s0)
    800037ac:	0007a603          	lw	a2,0(a5)
    800037b0:	00878793          	addi	a5,a5,8
    800037b4:	f6f43c23          	sd	a5,-136(s0)
    800037b8:	42064a63          	bltz	a2,80003bec <__printf+0x524>
    800037bc:	00a00713          	li	a4,10
    800037c0:	02e677bb          	remuw	a5,a2,a4
    800037c4:	00002d97          	auipc	s11,0x2
    800037c8:	a84d8d93          	addi	s11,s11,-1404 # 80005248 <digits>
    800037cc:	00900593          	li	a1,9
    800037d0:	0006051b          	sext.w	a0,a2
    800037d4:	00000c93          	li	s9,0
    800037d8:	02079793          	slli	a5,a5,0x20
    800037dc:	0207d793          	srli	a5,a5,0x20
    800037e0:	00fd87b3          	add	a5,s11,a5
    800037e4:	0007c783          	lbu	a5,0(a5)
    800037e8:	02e656bb          	divuw	a3,a2,a4
    800037ec:	f8f40023          	sb	a5,-128(s0)
    800037f0:	14c5d863          	bge	a1,a2,80003940 <__printf+0x278>
    800037f4:	06300593          	li	a1,99
    800037f8:	00100c93          	li	s9,1
    800037fc:	02e6f7bb          	remuw	a5,a3,a4
    80003800:	02079793          	slli	a5,a5,0x20
    80003804:	0207d793          	srli	a5,a5,0x20
    80003808:	00fd87b3          	add	a5,s11,a5
    8000380c:	0007c783          	lbu	a5,0(a5)
    80003810:	02e6d73b          	divuw	a4,a3,a4
    80003814:	f8f400a3          	sb	a5,-127(s0)
    80003818:	12a5f463          	bgeu	a1,a0,80003940 <__printf+0x278>
    8000381c:	00a00693          	li	a3,10
    80003820:	00900593          	li	a1,9
    80003824:	02d777bb          	remuw	a5,a4,a3
    80003828:	02079793          	slli	a5,a5,0x20
    8000382c:	0207d793          	srli	a5,a5,0x20
    80003830:	00fd87b3          	add	a5,s11,a5
    80003834:	0007c503          	lbu	a0,0(a5)
    80003838:	02d757bb          	divuw	a5,a4,a3
    8000383c:	f8a40123          	sb	a0,-126(s0)
    80003840:	48e5f263          	bgeu	a1,a4,80003cc4 <__printf+0x5fc>
    80003844:	06300513          	li	a0,99
    80003848:	02d7f5bb          	remuw	a1,a5,a3
    8000384c:	02059593          	slli	a1,a1,0x20
    80003850:	0205d593          	srli	a1,a1,0x20
    80003854:	00bd85b3          	add	a1,s11,a1
    80003858:	0005c583          	lbu	a1,0(a1)
    8000385c:	02d7d7bb          	divuw	a5,a5,a3
    80003860:	f8b401a3          	sb	a1,-125(s0)
    80003864:	48e57263          	bgeu	a0,a4,80003ce8 <__printf+0x620>
    80003868:	3e700513          	li	a0,999
    8000386c:	02d7f5bb          	remuw	a1,a5,a3
    80003870:	02059593          	slli	a1,a1,0x20
    80003874:	0205d593          	srli	a1,a1,0x20
    80003878:	00bd85b3          	add	a1,s11,a1
    8000387c:	0005c583          	lbu	a1,0(a1)
    80003880:	02d7d7bb          	divuw	a5,a5,a3
    80003884:	f8b40223          	sb	a1,-124(s0)
    80003888:	46e57663          	bgeu	a0,a4,80003cf4 <__printf+0x62c>
    8000388c:	02d7f5bb          	remuw	a1,a5,a3
    80003890:	02059593          	slli	a1,a1,0x20
    80003894:	0205d593          	srli	a1,a1,0x20
    80003898:	00bd85b3          	add	a1,s11,a1
    8000389c:	0005c583          	lbu	a1,0(a1)
    800038a0:	02d7d7bb          	divuw	a5,a5,a3
    800038a4:	f8b402a3          	sb	a1,-123(s0)
    800038a8:	46ea7863          	bgeu	s4,a4,80003d18 <__printf+0x650>
    800038ac:	02d7f5bb          	remuw	a1,a5,a3
    800038b0:	02059593          	slli	a1,a1,0x20
    800038b4:	0205d593          	srli	a1,a1,0x20
    800038b8:	00bd85b3          	add	a1,s11,a1
    800038bc:	0005c583          	lbu	a1,0(a1)
    800038c0:	02d7d7bb          	divuw	a5,a5,a3
    800038c4:	f8b40323          	sb	a1,-122(s0)
    800038c8:	3eeaf863          	bgeu	s5,a4,80003cb8 <__printf+0x5f0>
    800038cc:	02d7f5bb          	remuw	a1,a5,a3
    800038d0:	02059593          	slli	a1,a1,0x20
    800038d4:	0205d593          	srli	a1,a1,0x20
    800038d8:	00bd85b3          	add	a1,s11,a1
    800038dc:	0005c583          	lbu	a1,0(a1)
    800038e0:	02d7d7bb          	divuw	a5,a5,a3
    800038e4:	f8b403a3          	sb	a1,-121(s0)
    800038e8:	42eb7e63          	bgeu	s6,a4,80003d24 <__printf+0x65c>
    800038ec:	02d7f5bb          	remuw	a1,a5,a3
    800038f0:	02059593          	slli	a1,a1,0x20
    800038f4:	0205d593          	srli	a1,a1,0x20
    800038f8:	00bd85b3          	add	a1,s11,a1
    800038fc:	0005c583          	lbu	a1,0(a1)
    80003900:	02d7d7bb          	divuw	a5,a5,a3
    80003904:	f8b40423          	sb	a1,-120(s0)
    80003908:	42ebfc63          	bgeu	s7,a4,80003d40 <__printf+0x678>
    8000390c:	02079793          	slli	a5,a5,0x20
    80003910:	0207d793          	srli	a5,a5,0x20
    80003914:	00fd8db3          	add	s11,s11,a5
    80003918:	000dc703          	lbu	a4,0(s11)
    8000391c:	00a00793          	li	a5,10
    80003920:	00900c93          	li	s9,9
    80003924:	f8e404a3          	sb	a4,-119(s0)
    80003928:	00065c63          	bgez	a2,80003940 <__printf+0x278>
    8000392c:	f9040713          	addi	a4,s0,-112
    80003930:	00f70733          	add	a4,a4,a5
    80003934:	02d00693          	li	a3,45
    80003938:	fed70823          	sb	a3,-16(a4)
    8000393c:	00078c93          	mv	s9,a5
    80003940:	f8040793          	addi	a5,s0,-128
    80003944:	01978cb3          	add	s9,a5,s9
    80003948:	f7f40d13          	addi	s10,s0,-129
    8000394c:	000cc503          	lbu	a0,0(s9)
    80003950:	fffc8c93          	addi	s9,s9,-1
    80003954:	00000097          	auipc	ra,0x0
    80003958:	b90080e7          	jalr	-1136(ra) # 800034e4 <consputc>
    8000395c:	ffac98e3          	bne	s9,s10,8000394c <__printf+0x284>
    80003960:	00094503          	lbu	a0,0(s2)
    80003964:	e00514e3          	bnez	a0,8000376c <__printf+0xa4>
    80003968:	1a0c1663          	bnez	s8,80003b14 <__printf+0x44c>
    8000396c:	08813083          	ld	ra,136(sp)
    80003970:	08013403          	ld	s0,128(sp)
    80003974:	07813483          	ld	s1,120(sp)
    80003978:	07013903          	ld	s2,112(sp)
    8000397c:	06813983          	ld	s3,104(sp)
    80003980:	06013a03          	ld	s4,96(sp)
    80003984:	05813a83          	ld	s5,88(sp)
    80003988:	05013b03          	ld	s6,80(sp)
    8000398c:	04813b83          	ld	s7,72(sp)
    80003990:	04013c03          	ld	s8,64(sp)
    80003994:	03813c83          	ld	s9,56(sp)
    80003998:	03013d03          	ld	s10,48(sp)
    8000399c:	02813d83          	ld	s11,40(sp)
    800039a0:	0d010113          	addi	sp,sp,208
    800039a4:	00008067          	ret
    800039a8:	07300713          	li	a4,115
    800039ac:	1ce78a63          	beq	a5,a4,80003b80 <__printf+0x4b8>
    800039b0:	07800713          	li	a4,120
    800039b4:	1ee79e63          	bne	a5,a4,80003bb0 <__printf+0x4e8>
    800039b8:	f7843783          	ld	a5,-136(s0)
    800039bc:	0007a703          	lw	a4,0(a5)
    800039c0:	00878793          	addi	a5,a5,8
    800039c4:	f6f43c23          	sd	a5,-136(s0)
    800039c8:	28074263          	bltz	a4,80003c4c <__printf+0x584>
    800039cc:	00002d97          	auipc	s11,0x2
    800039d0:	87cd8d93          	addi	s11,s11,-1924 # 80005248 <digits>
    800039d4:	00f77793          	andi	a5,a4,15
    800039d8:	00fd87b3          	add	a5,s11,a5
    800039dc:	0007c683          	lbu	a3,0(a5)
    800039e0:	00f00613          	li	a2,15
    800039e4:	0007079b          	sext.w	a5,a4
    800039e8:	f8d40023          	sb	a3,-128(s0)
    800039ec:	0047559b          	srliw	a1,a4,0x4
    800039f0:	0047569b          	srliw	a3,a4,0x4
    800039f4:	00000c93          	li	s9,0
    800039f8:	0ee65063          	bge	a2,a4,80003ad8 <__printf+0x410>
    800039fc:	00f6f693          	andi	a3,a3,15
    80003a00:	00dd86b3          	add	a3,s11,a3
    80003a04:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80003a08:	0087d79b          	srliw	a5,a5,0x8
    80003a0c:	00100c93          	li	s9,1
    80003a10:	f8d400a3          	sb	a3,-127(s0)
    80003a14:	0cb67263          	bgeu	a2,a1,80003ad8 <__printf+0x410>
    80003a18:	00f7f693          	andi	a3,a5,15
    80003a1c:	00dd86b3          	add	a3,s11,a3
    80003a20:	0006c583          	lbu	a1,0(a3)
    80003a24:	00f00613          	li	a2,15
    80003a28:	0047d69b          	srliw	a3,a5,0x4
    80003a2c:	f8b40123          	sb	a1,-126(s0)
    80003a30:	0047d593          	srli	a1,a5,0x4
    80003a34:	28f67e63          	bgeu	a2,a5,80003cd0 <__printf+0x608>
    80003a38:	00f6f693          	andi	a3,a3,15
    80003a3c:	00dd86b3          	add	a3,s11,a3
    80003a40:	0006c503          	lbu	a0,0(a3)
    80003a44:	0087d813          	srli	a6,a5,0x8
    80003a48:	0087d69b          	srliw	a3,a5,0x8
    80003a4c:	f8a401a3          	sb	a0,-125(s0)
    80003a50:	28b67663          	bgeu	a2,a1,80003cdc <__printf+0x614>
    80003a54:	00f6f693          	andi	a3,a3,15
    80003a58:	00dd86b3          	add	a3,s11,a3
    80003a5c:	0006c583          	lbu	a1,0(a3)
    80003a60:	00c7d513          	srli	a0,a5,0xc
    80003a64:	00c7d69b          	srliw	a3,a5,0xc
    80003a68:	f8b40223          	sb	a1,-124(s0)
    80003a6c:	29067a63          	bgeu	a2,a6,80003d00 <__printf+0x638>
    80003a70:	00f6f693          	andi	a3,a3,15
    80003a74:	00dd86b3          	add	a3,s11,a3
    80003a78:	0006c583          	lbu	a1,0(a3)
    80003a7c:	0107d813          	srli	a6,a5,0x10
    80003a80:	0107d69b          	srliw	a3,a5,0x10
    80003a84:	f8b402a3          	sb	a1,-123(s0)
    80003a88:	28a67263          	bgeu	a2,a0,80003d0c <__printf+0x644>
    80003a8c:	00f6f693          	andi	a3,a3,15
    80003a90:	00dd86b3          	add	a3,s11,a3
    80003a94:	0006c683          	lbu	a3,0(a3)
    80003a98:	0147d79b          	srliw	a5,a5,0x14
    80003a9c:	f8d40323          	sb	a3,-122(s0)
    80003aa0:	21067663          	bgeu	a2,a6,80003cac <__printf+0x5e4>
    80003aa4:	02079793          	slli	a5,a5,0x20
    80003aa8:	0207d793          	srli	a5,a5,0x20
    80003aac:	00fd8db3          	add	s11,s11,a5
    80003ab0:	000dc683          	lbu	a3,0(s11)
    80003ab4:	00800793          	li	a5,8
    80003ab8:	00700c93          	li	s9,7
    80003abc:	f8d403a3          	sb	a3,-121(s0)
    80003ac0:	00075c63          	bgez	a4,80003ad8 <__printf+0x410>
    80003ac4:	f9040713          	addi	a4,s0,-112
    80003ac8:	00f70733          	add	a4,a4,a5
    80003acc:	02d00693          	li	a3,45
    80003ad0:	fed70823          	sb	a3,-16(a4)
    80003ad4:	00078c93          	mv	s9,a5
    80003ad8:	f8040793          	addi	a5,s0,-128
    80003adc:	01978cb3          	add	s9,a5,s9
    80003ae0:	f7f40d13          	addi	s10,s0,-129
    80003ae4:	000cc503          	lbu	a0,0(s9)
    80003ae8:	fffc8c93          	addi	s9,s9,-1
    80003aec:	00000097          	auipc	ra,0x0
    80003af0:	9f8080e7          	jalr	-1544(ra) # 800034e4 <consputc>
    80003af4:	ff9d18e3          	bne	s10,s9,80003ae4 <__printf+0x41c>
    80003af8:	0100006f          	j	80003b08 <__printf+0x440>
    80003afc:	00000097          	auipc	ra,0x0
    80003b00:	9e8080e7          	jalr	-1560(ra) # 800034e4 <consputc>
    80003b04:	000c8493          	mv	s1,s9
    80003b08:	00094503          	lbu	a0,0(s2)
    80003b0c:	c60510e3          	bnez	a0,8000376c <__printf+0xa4>
    80003b10:	e40c0ee3          	beqz	s8,8000396c <__printf+0x2a4>
    80003b14:	00003517          	auipc	a0,0x3
    80003b18:	44c50513          	addi	a0,a0,1100 # 80006f60 <pr>
    80003b1c:	00001097          	auipc	ra,0x1
    80003b20:	94c080e7          	jalr	-1716(ra) # 80004468 <release>
    80003b24:	e49ff06f          	j	8000396c <__printf+0x2a4>
    80003b28:	f7843783          	ld	a5,-136(s0)
    80003b2c:	03000513          	li	a0,48
    80003b30:	01000d13          	li	s10,16
    80003b34:	00878713          	addi	a4,a5,8
    80003b38:	0007bc83          	ld	s9,0(a5)
    80003b3c:	f6e43c23          	sd	a4,-136(s0)
    80003b40:	00000097          	auipc	ra,0x0
    80003b44:	9a4080e7          	jalr	-1628(ra) # 800034e4 <consputc>
    80003b48:	07800513          	li	a0,120
    80003b4c:	00000097          	auipc	ra,0x0
    80003b50:	998080e7          	jalr	-1640(ra) # 800034e4 <consputc>
    80003b54:	00001d97          	auipc	s11,0x1
    80003b58:	6f4d8d93          	addi	s11,s11,1780 # 80005248 <digits>
    80003b5c:	03ccd793          	srli	a5,s9,0x3c
    80003b60:	00fd87b3          	add	a5,s11,a5
    80003b64:	0007c503          	lbu	a0,0(a5)
    80003b68:	fffd0d1b          	addiw	s10,s10,-1
    80003b6c:	004c9c93          	slli	s9,s9,0x4
    80003b70:	00000097          	auipc	ra,0x0
    80003b74:	974080e7          	jalr	-1676(ra) # 800034e4 <consputc>
    80003b78:	fe0d12e3          	bnez	s10,80003b5c <__printf+0x494>
    80003b7c:	f8dff06f          	j	80003b08 <__printf+0x440>
    80003b80:	f7843783          	ld	a5,-136(s0)
    80003b84:	0007bc83          	ld	s9,0(a5)
    80003b88:	00878793          	addi	a5,a5,8
    80003b8c:	f6f43c23          	sd	a5,-136(s0)
    80003b90:	000c9a63          	bnez	s9,80003ba4 <__printf+0x4dc>
    80003b94:	1080006f          	j	80003c9c <__printf+0x5d4>
    80003b98:	001c8c93          	addi	s9,s9,1
    80003b9c:	00000097          	auipc	ra,0x0
    80003ba0:	948080e7          	jalr	-1720(ra) # 800034e4 <consputc>
    80003ba4:	000cc503          	lbu	a0,0(s9)
    80003ba8:	fe0518e3          	bnez	a0,80003b98 <__printf+0x4d0>
    80003bac:	f5dff06f          	j	80003b08 <__printf+0x440>
    80003bb0:	02500513          	li	a0,37
    80003bb4:	00000097          	auipc	ra,0x0
    80003bb8:	930080e7          	jalr	-1744(ra) # 800034e4 <consputc>
    80003bbc:	000c8513          	mv	a0,s9
    80003bc0:	00000097          	auipc	ra,0x0
    80003bc4:	924080e7          	jalr	-1756(ra) # 800034e4 <consputc>
    80003bc8:	f41ff06f          	j	80003b08 <__printf+0x440>
    80003bcc:	02500513          	li	a0,37
    80003bd0:	00000097          	auipc	ra,0x0
    80003bd4:	914080e7          	jalr	-1772(ra) # 800034e4 <consputc>
    80003bd8:	f31ff06f          	j	80003b08 <__printf+0x440>
    80003bdc:	00030513          	mv	a0,t1
    80003be0:	00000097          	auipc	ra,0x0
    80003be4:	7bc080e7          	jalr	1980(ra) # 8000439c <acquire>
    80003be8:	b4dff06f          	j	80003734 <__printf+0x6c>
    80003bec:	40c0053b          	negw	a0,a2
    80003bf0:	00a00713          	li	a4,10
    80003bf4:	02e576bb          	remuw	a3,a0,a4
    80003bf8:	00001d97          	auipc	s11,0x1
    80003bfc:	650d8d93          	addi	s11,s11,1616 # 80005248 <digits>
    80003c00:	ff700593          	li	a1,-9
    80003c04:	02069693          	slli	a3,a3,0x20
    80003c08:	0206d693          	srli	a3,a3,0x20
    80003c0c:	00dd86b3          	add	a3,s11,a3
    80003c10:	0006c683          	lbu	a3,0(a3)
    80003c14:	02e557bb          	divuw	a5,a0,a4
    80003c18:	f8d40023          	sb	a3,-128(s0)
    80003c1c:	10b65e63          	bge	a2,a1,80003d38 <__printf+0x670>
    80003c20:	06300593          	li	a1,99
    80003c24:	02e7f6bb          	remuw	a3,a5,a4
    80003c28:	02069693          	slli	a3,a3,0x20
    80003c2c:	0206d693          	srli	a3,a3,0x20
    80003c30:	00dd86b3          	add	a3,s11,a3
    80003c34:	0006c683          	lbu	a3,0(a3)
    80003c38:	02e7d73b          	divuw	a4,a5,a4
    80003c3c:	00200793          	li	a5,2
    80003c40:	f8d400a3          	sb	a3,-127(s0)
    80003c44:	bca5ece3          	bltu	a1,a0,8000381c <__printf+0x154>
    80003c48:	ce5ff06f          	j	8000392c <__printf+0x264>
    80003c4c:	40e007bb          	negw	a5,a4
    80003c50:	00001d97          	auipc	s11,0x1
    80003c54:	5f8d8d93          	addi	s11,s11,1528 # 80005248 <digits>
    80003c58:	00f7f693          	andi	a3,a5,15
    80003c5c:	00dd86b3          	add	a3,s11,a3
    80003c60:	0006c583          	lbu	a1,0(a3)
    80003c64:	ff100613          	li	a2,-15
    80003c68:	0047d69b          	srliw	a3,a5,0x4
    80003c6c:	f8b40023          	sb	a1,-128(s0)
    80003c70:	0047d59b          	srliw	a1,a5,0x4
    80003c74:	0ac75e63          	bge	a4,a2,80003d30 <__printf+0x668>
    80003c78:	00f6f693          	andi	a3,a3,15
    80003c7c:	00dd86b3          	add	a3,s11,a3
    80003c80:	0006c603          	lbu	a2,0(a3)
    80003c84:	00f00693          	li	a3,15
    80003c88:	0087d79b          	srliw	a5,a5,0x8
    80003c8c:	f8c400a3          	sb	a2,-127(s0)
    80003c90:	d8b6e4e3          	bltu	a3,a1,80003a18 <__printf+0x350>
    80003c94:	00200793          	li	a5,2
    80003c98:	e2dff06f          	j	80003ac4 <__printf+0x3fc>
    80003c9c:	00001c97          	auipc	s9,0x1
    80003ca0:	58cc8c93          	addi	s9,s9,1420 # 80005228 <CONSOLE_STATUS+0x218>
    80003ca4:	02800513          	li	a0,40
    80003ca8:	ef1ff06f          	j	80003b98 <__printf+0x4d0>
    80003cac:	00700793          	li	a5,7
    80003cb0:	00600c93          	li	s9,6
    80003cb4:	e0dff06f          	j	80003ac0 <__printf+0x3f8>
    80003cb8:	00700793          	li	a5,7
    80003cbc:	00600c93          	li	s9,6
    80003cc0:	c69ff06f          	j	80003928 <__printf+0x260>
    80003cc4:	00300793          	li	a5,3
    80003cc8:	00200c93          	li	s9,2
    80003ccc:	c5dff06f          	j	80003928 <__printf+0x260>
    80003cd0:	00300793          	li	a5,3
    80003cd4:	00200c93          	li	s9,2
    80003cd8:	de9ff06f          	j	80003ac0 <__printf+0x3f8>
    80003cdc:	00400793          	li	a5,4
    80003ce0:	00300c93          	li	s9,3
    80003ce4:	dddff06f          	j	80003ac0 <__printf+0x3f8>
    80003ce8:	00400793          	li	a5,4
    80003cec:	00300c93          	li	s9,3
    80003cf0:	c39ff06f          	j	80003928 <__printf+0x260>
    80003cf4:	00500793          	li	a5,5
    80003cf8:	00400c93          	li	s9,4
    80003cfc:	c2dff06f          	j	80003928 <__printf+0x260>
    80003d00:	00500793          	li	a5,5
    80003d04:	00400c93          	li	s9,4
    80003d08:	db9ff06f          	j	80003ac0 <__printf+0x3f8>
    80003d0c:	00600793          	li	a5,6
    80003d10:	00500c93          	li	s9,5
    80003d14:	dadff06f          	j	80003ac0 <__printf+0x3f8>
    80003d18:	00600793          	li	a5,6
    80003d1c:	00500c93          	li	s9,5
    80003d20:	c09ff06f          	j	80003928 <__printf+0x260>
    80003d24:	00800793          	li	a5,8
    80003d28:	00700c93          	li	s9,7
    80003d2c:	bfdff06f          	j	80003928 <__printf+0x260>
    80003d30:	00100793          	li	a5,1
    80003d34:	d91ff06f          	j	80003ac4 <__printf+0x3fc>
    80003d38:	00100793          	li	a5,1
    80003d3c:	bf1ff06f          	j	8000392c <__printf+0x264>
    80003d40:	00900793          	li	a5,9
    80003d44:	00800c93          	li	s9,8
    80003d48:	be1ff06f          	j	80003928 <__printf+0x260>
    80003d4c:	00001517          	auipc	a0,0x1
    80003d50:	4e450513          	addi	a0,a0,1252 # 80005230 <CONSOLE_STATUS+0x220>
    80003d54:	00000097          	auipc	ra,0x0
    80003d58:	918080e7          	jalr	-1768(ra) # 8000366c <panic>

0000000080003d5c <printfinit>:
    80003d5c:	fe010113          	addi	sp,sp,-32
    80003d60:	00813823          	sd	s0,16(sp)
    80003d64:	00913423          	sd	s1,8(sp)
    80003d68:	00113c23          	sd	ra,24(sp)
    80003d6c:	02010413          	addi	s0,sp,32
    80003d70:	00003497          	auipc	s1,0x3
    80003d74:	1f048493          	addi	s1,s1,496 # 80006f60 <pr>
    80003d78:	00048513          	mv	a0,s1
    80003d7c:	00001597          	auipc	a1,0x1
    80003d80:	4c458593          	addi	a1,a1,1220 # 80005240 <CONSOLE_STATUS+0x230>
    80003d84:	00000097          	auipc	ra,0x0
    80003d88:	5f4080e7          	jalr	1524(ra) # 80004378 <initlock>
    80003d8c:	01813083          	ld	ra,24(sp)
    80003d90:	01013403          	ld	s0,16(sp)
    80003d94:	0004ac23          	sw	zero,24(s1)
    80003d98:	00813483          	ld	s1,8(sp)
    80003d9c:	02010113          	addi	sp,sp,32
    80003da0:	00008067          	ret

0000000080003da4 <uartinit>:
    80003da4:	ff010113          	addi	sp,sp,-16
    80003da8:	00813423          	sd	s0,8(sp)
    80003dac:	01010413          	addi	s0,sp,16
    80003db0:	100007b7          	lui	a5,0x10000
    80003db4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003db8:	f8000713          	li	a4,-128
    80003dbc:	00e781a3          	sb	a4,3(a5)
    80003dc0:	00300713          	li	a4,3
    80003dc4:	00e78023          	sb	a4,0(a5)
    80003dc8:	000780a3          	sb	zero,1(a5)
    80003dcc:	00e781a3          	sb	a4,3(a5)
    80003dd0:	00700693          	li	a3,7
    80003dd4:	00d78123          	sb	a3,2(a5)
    80003dd8:	00e780a3          	sb	a4,1(a5)
    80003ddc:	00813403          	ld	s0,8(sp)
    80003de0:	01010113          	addi	sp,sp,16
    80003de4:	00008067          	ret

0000000080003de8 <uartputc>:
    80003de8:	00002797          	auipc	a5,0x2
    80003dec:	eb07a783          	lw	a5,-336(a5) # 80005c98 <panicked>
    80003df0:	00078463          	beqz	a5,80003df8 <uartputc+0x10>
    80003df4:	0000006f          	j	80003df4 <uartputc+0xc>
    80003df8:	fd010113          	addi	sp,sp,-48
    80003dfc:	02813023          	sd	s0,32(sp)
    80003e00:	00913c23          	sd	s1,24(sp)
    80003e04:	01213823          	sd	s2,16(sp)
    80003e08:	01313423          	sd	s3,8(sp)
    80003e0c:	02113423          	sd	ra,40(sp)
    80003e10:	03010413          	addi	s0,sp,48
    80003e14:	00002917          	auipc	s2,0x2
    80003e18:	e8c90913          	addi	s2,s2,-372 # 80005ca0 <uart_tx_r>
    80003e1c:	00093783          	ld	a5,0(s2)
    80003e20:	00002497          	auipc	s1,0x2
    80003e24:	e8848493          	addi	s1,s1,-376 # 80005ca8 <uart_tx_w>
    80003e28:	0004b703          	ld	a4,0(s1)
    80003e2c:	02078693          	addi	a3,a5,32
    80003e30:	00050993          	mv	s3,a0
    80003e34:	02e69c63          	bne	a3,a4,80003e6c <uartputc+0x84>
    80003e38:	00001097          	auipc	ra,0x1
    80003e3c:	834080e7          	jalr	-1996(ra) # 8000466c <push_on>
    80003e40:	00093783          	ld	a5,0(s2)
    80003e44:	0004b703          	ld	a4,0(s1)
    80003e48:	02078793          	addi	a5,a5,32
    80003e4c:	00e79463          	bne	a5,a4,80003e54 <uartputc+0x6c>
    80003e50:	0000006f          	j	80003e50 <uartputc+0x68>
    80003e54:	00001097          	auipc	ra,0x1
    80003e58:	88c080e7          	jalr	-1908(ra) # 800046e0 <pop_on>
    80003e5c:	00093783          	ld	a5,0(s2)
    80003e60:	0004b703          	ld	a4,0(s1)
    80003e64:	02078693          	addi	a3,a5,32
    80003e68:	fce688e3          	beq	a3,a4,80003e38 <uartputc+0x50>
    80003e6c:	01f77693          	andi	a3,a4,31
    80003e70:	00003597          	auipc	a1,0x3
    80003e74:	11058593          	addi	a1,a1,272 # 80006f80 <uart_tx_buf>
    80003e78:	00d586b3          	add	a3,a1,a3
    80003e7c:	00170713          	addi	a4,a4,1
    80003e80:	01368023          	sb	s3,0(a3)
    80003e84:	00e4b023          	sd	a4,0(s1)
    80003e88:	10000637          	lui	a2,0x10000
    80003e8c:	02f71063          	bne	a4,a5,80003eac <uartputc+0xc4>
    80003e90:	0340006f          	j	80003ec4 <uartputc+0xdc>
    80003e94:	00074703          	lbu	a4,0(a4)
    80003e98:	00f93023          	sd	a5,0(s2)
    80003e9c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003ea0:	00093783          	ld	a5,0(s2)
    80003ea4:	0004b703          	ld	a4,0(s1)
    80003ea8:	00f70e63          	beq	a4,a5,80003ec4 <uartputc+0xdc>
    80003eac:	00564683          	lbu	a3,5(a2)
    80003eb0:	01f7f713          	andi	a4,a5,31
    80003eb4:	00e58733          	add	a4,a1,a4
    80003eb8:	0206f693          	andi	a3,a3,32
    80003ebc:	00178793          	addi	a5,a5,1
    80003ec0:	fc069ae3          	bnez	a3,80003e94 <uartputc+0xac>
    80003ec4:	02813083          	ld	ra,40(sp)
    80003ec8:	02013403          	ld	s0,32(sp)
    80003ecc:	01813483          	ld	s1,24(sp)
    80003ed0:	01013903          	ld	s2,16(sp)
    80003ed4:	00813983          	ld	s3,8(sp)
    80003ed8:	03010113          	addi	sp,sp,48
    80003edc:	00008067          	ret

0000000080003ee0 <uartputc_sync>:
    80003ee0:	ff010113          	addi	sp,sp,-16
    80003ee4:	00813423          	sd	s0,8(sp)
    80003ee8:	01010413          	addi	s0,sp,16
    80003eec:	00002717          	auipc	a4,0x2
    80003ef0:	dac72703          	lw	a4,-596(a4) # 80005c98 <panicked>
    80003ef4:	02071663          	bnez	a4,80003f20 <uartputc_sync+0x40>
    80003ef8:	00050793          	mv	a5,a0
    80003efc:	100006b7          	lui	a3,0x10000
    80003f00:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003f04:	02077713          	andi	a4,a4,32
    80003f08:	fe070ce3          	beqz	a4,80003f00 <uartputc_sync+0x20>
    80003f0c:	0ff7f793          	andi	a5,a5,255
    80003f10:	00f68023          	sb	a5,0(a3)
    80003f14:	00813403          	ld	s0,8(sp)
    80003f18:	01010113          	addi	sp,sp,16
    80003f1c:	00008067          	ret
    80003f20:	0000006f          	j	80003f20 <uartputc_sync+0x40>

0000000080003f24 <uartstart>:
    80003f24:	ff010113          	addi	sp,sp,-16
    80003f28:	00813423          	sd	s0,8(sp)
    80003f2c:	01010413          	addi	s0,sp,16
    80003f30:	00002617          	auipc	a2,0x2
    80003f34:	d7060613          	addi	a2,a2,-656 # 80005ca0 <uart_tx_r>
    80003f38:	00002517          	auipc	a0,0x2
    80003f3c:	d7050513          	addi	a0,a0,-656 # 80005ca8 <uart_tx_w>
    80003f40:	00063783          	ld	a5,0(a2)
    80003f44:	00053703          	ld	a4,0(a0)
    80003f48:	04f70263          	beq	a4,a5,80003f8c <uartstart+0x68>
    80003f4c:	100005b7          	lui	a1,0x10000
    80003f50:	00003817          	auipc	a6,0x3
    80003f54:	03080813          	addi	a6,a6,48 # 80006f80 <uart_tx_buf>
    80003f58:	01c0006f          	j	80003f74 <uartstart+0x50>
    80003f5c:	0006c703          	lbu	a4,0(a3)
    80003f60:	00f63023          	sd	a5,0(a2)
    80003f64:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003f68:	00063783          	ld	a5,0(a2)
    80003f6c:	00053703          	ld	a4,0(a0)
    80003f70:	00f70e63          	beq	a4,a5,80003f8c <uartstart+0x68>
    80003f74:	01f7f713          	andi	a4,a5,31
    80003f78:	00e806b3          	add	a3,a6,a4
    80003f7c:	0055c703          	lbu	a4,5(a1)
    80003f80:	00178793          	addi	a5,a5,1
    80003f84:	02077713          	andi	a4,a4,32
    80003f88:	fc071ae3          	bnez	a4,80003f5c <uartstart+0x38>
    80003f8c:	00813403          	ld	s0,8(sp)
    80003f90:	01010113          	addi	sp,sp,16
    80003f94:	00008067          	ret

0000000080003f98 <uartgetc>:
    80003f98:	ff010113          	addi	sp,sp,-16
    80003f9c:	00813423          	sd	s0,8(sp)
    80003fa0:	01010413          	addi	s0,sp,16
    80003fa4:	10000737          	lui	a4,0x10000
    80003fa8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80003fac:	0017f793          	andi	a5,a5,1
    80003fb0:	00078c63          	beqz	a5,80003fc8 <uartgetc+0x30>
    80003fb4:	00074503          	lbu	a0,0(a4)
    80003fb8:	0ff57513          	andi	a0,a0,255
    80003fbc:	00813403          	ld	s0,8(sp)
    80003fc0:	01010113          	addi	sp,sp,16
    80003fc4:	00008067          	ret
    80003fc8:	fff00513          	li	a0,-1
    80003fcc:	ff1ff06f          	j	80003fbc <uartgetc+0x24>

0000000080003fd0 <uartintr>:
    80003fd0:	100007b7          	lui	a5,0x10000
    80003fd4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003fd8:	0017f793          	andi	a5,a5,1
    80003fdc:	0a078463          	beqz	a5,80004084 <uartintr+0xb4>
    80003fe0:	fe010113          	addi	sp,sp,-32
    80003fe4:	00813823          	sd	s0,16(sp)
    80003fe8:	00913423          	sd	s1,8(sp)
    80003fec:	00113c23          	sd	ra,24(sp)
    80003ff0:	02010413          	addi	s0,sp,32
    80003ff4:	100004b7          	lui	s1,0x10000
    80003ff8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80003ffc:	0ff57513          	andi	a0,a0,255
    80004000:	fffff097          	auipc	ra,0xfffff
    80004004:	534080e7          	jalr	1332(ra) # 80003534 <consoleintr>
    80004008:	0054c783          	lbu	a5,5(s1)
    8000400c:	0017f793          	andi	a5,a5,1
    80004010:	fe0794e3          	bnez	a5,80003ff8 <uartintr+0x28>
    80004014:	00002617          	auipc	a2,0x2
    80004018:	c8c60613          	addi	a2,a2,-884 # 80005ca0 <uart_tx_r>
    8000401c:	00002517          	auipc	a0,0x2
    80004020:	c8c50513          	addi	a0,a0,-884 # 80005ca8 <uart_tx_w>
    80004024:	00063783          	ld	a5,0(a2)
    80004028:	00053703          	ld	a4,0(a0)
    8000402c:	04f70263          	beq	a4,a5,80004070 <uartintr+0xa0>
    80004030:	100005b7          	lui	a1,0x10000
    80004034:	00003817          	auipc	a6,0x3
    80004038:	f4c80813          	addi	a6,a6,-180 # 80006f80 <uart_tx_buf>
    8000403c:	01c0006f          	j	80004058 <uartintr+0x88>
    80004040:	0006c703          	lbu	a4,0(a3)
    80004044:	00f63023          	sd	a5,0(a2)
    80004048:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000404c:	00063783          	ld	a5,0(a2)
    80004050:	00053703          	ld	a4,0(a0)
    80004054:	00f70e63          	beq	a4,a5,80004070 <uartintr+0xa0>
    80004058:	01f7f713          	andi	a4,a5,31
    8000405c:	00e806b3          	add	a3,a6,a4
    80004060:	0055c703          	lbu	a4,5(a1)
    80004064:	00178793          	addi	a5,a5,1
    80004068:	02077713          	andi	a4,a4,32
    8000406c:	fc071ae3          	bnez	a4,80004040 <uartintr+0x70>
    80004070:	01813083          	ld	ra,24(sp)
    80004074:	01013403          	ld	s0,16(sp)
    80004078:	00813483          	ld	s1,8(sp)
    8000407c:	02010113          	addi	sp,sp,32
    80004080:	00008067          	ret
    80004084:	00002617          	auipc	a2,0x2
    80004088:	c1c60613          	addi	a2,a2,-996 # 80005ca0 <uart_tx_r>
    8000408c:	00002517          	auipc	a0,0x2
    80004090:	c1c50513          	addi	a0,a0,-996 # 80005ca8 <uart_tx_w>
    80004094:	00063783          	ld	a5,0(a2)
    80004098:	00053703          	ld	a4,0(a0)
    8000409c:	04f70263          	beq	a4,a5,800040e0 <uartintr+0x110>
    800040a0:	100005b7          	lui	a1,0x10000
    800040a4:	00003817          	auipc	a6,0x3
    800040a8:	edc80813          	addi	a6,a6,-292 # 80006f80 <uart_tx_buf>
    800040ac:	01c0006f          	j	800040c8 <uartintr+0xf8>
    800040b0:	0006c703          	lbu	a4,0(a3)
    800040b4:	00f63023          	sd	a5,0(a2)
    800040b8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800040bc:	00063783          	ld	a5,0(a2)
    800040c0:	00053703          	ld	a4,0(a0)
    800040c4:	02f70063          	beq	a4,a5,800040e4 <uartintr+0x114>
    800040c8:	01f7f713          	andi	a4,a5,31
    800040cc:	00e806b3          	add	a3,a6,a4
    800040d0:	0055c703          	lbu	a4,5(a1)
    800040d4:	00178793          	addi	a5,a5,1
    800040d8:	02077713          	andi	a4,a4,32
    800040dc:	fc071ae3          	bnez	a4,800040b0 <uartintr+0xe0>
    800040e0:	00008067          	ret
    800040e4:	00008067          	ret

00000000800040e8 <kinit>:
    800040e8:	fc010113          	addi	sp,sp,-64
    800040ec:	02913423          	sd	s1,40(sp)
    800040f0:	fffff7b7          	lui	a5,0xfffff
    800040f4:	00004497          	auipc	s1,0x4
    800040f8:	eab48493          	addi	s1,s1,-341 # 80007f9f <end+0xfff>
    800040fc:	02813823          	sd	s0,48(sp)
    80004100:	01313c23          	sd	s3,24(sp)
    80004104:	00f4f4b3          	and	s1,s1,a5
    80004108:	02113c23          	sd	ra,56(sp)
    8000410c:	03213023          	sd	s2,32(sp)
    80004110:	01413823          	sd	s4,16(sp)
    80004114:	01513423          	sd	s5,8(sp)
    80004118:	04010413          	addi	s0,sp,64
    8000411c:	000017b7          	lui	a5,0x1
    80004120:	01100993          	li	s3,17
    80004124:	00f487b3          	add	a5,s1,a5
    80004128:	01b99993          	slli	s3,s3,0x1b
    8000412c:	06f9e063          	bltu	s3,a5,8000418c <kinit+0xa4>
    80004130:	00003a97          	auipc	s5,0x3
    80004134:	e70a8a93          	addi	s5,s5,-400 # 80006fa0 <end>
    80004138:	0754ec63          	bltu	s1,s5,800041b0 <kinit+0xc8>
    8000413c:	0734fa63          	bgeu	s1,s3,800041b0 <kinit+0xc8>
    80004140:	00088a37          	lui	s4,0x88
    80004144:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80004148:	00002917          	auipc	s2,0x2
    8000414c:	b6890913          	addi	s2,s2,-1176 # 80005cb0 <kmem>
    80004150:	00ca1a13          	slli	s4,s4,0xc
    80004154:	0140006f          	j	80004168 <kinit+0x80>
    80004158:	000017b7          	lui	a5,0x1
    8000415c:	00f484b3          	add	s1,s1,a5
    80004160:	0554e863          	bltu	s1,s5,800041b0 <kinit+0xc8>
    80004164:	0534f663          	bgeu	s1,s3,800041b0 <kinit+0xc8>
    80004168:	00001637          	lui	a2,0x1
    8000416c:	00100593          	li	a1,1
    80004170:	00048513          	mv	a0,s1
    80004174:	00000097          	auipc	ra,0x0
    80004178:	5e4080e7          	jalr	1508(ra) # 80004758 <__memset>
    8000417c:	00093783          	ld	a5,0(s2)
    80004180:	00f4b023          	sd	a5,0(s1)
    80004184:	00993023          	sd	s1,0(s2)
    80004188:	fd4498e3          	bne	s1,s4,80004158 <kinit+0x70>
    8000418c:	03813083          	ld	ra,56(sp)
    80004190:	03013403          	ld	s0,48(sp)
    80004194:	02813483          	ld	s1,40(sp)
    80004198:	02013903          	ld	s2,32(sp)
    8000419c:	01813983          	ld	s3,24(sp)
    800041a0:	01013a03          	ld	s4,16(sp)
    800041a4:	00813a83          	ld	s5,8(sp)
    800041a8:	04010113          	addi	sp,sp,64
    800041ac:	00008067          	ret
    800041b0:	00001517          	auipc	a0,0x1
    800041b4:	0b050513          	addi	a0,a0,176 # 80005260 <digits+0x18>
    800041b8:	fffff097          	auipc	ra,0xfffff
    800041bc:	4b4080e7          	jalr	1204(ra) # 8000366c <panic>

00000000800041c0 <freerange>:
    800041c0:	fc010113          	addi	sp,sp,-64
    800041c4:	000017b7          	lui	a5,0x1
    800041c8:	02913423          	sd	s1,40(sp)
    800041cc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    800041d0:	009504b3          	add	s1,a0,s1
    800041d4:	fffff537          	lui	a0,0xfffff
    800041d8:	02813823          	sd	s0,48(sp)
    800041dc:	02113c23          	sd	ra,56(sp)
    800041e0:	03213023          	sd	s2,32(sp)
    800041e4:	01313c23          	sd	s3,24(sp)
    800041e8:	01413823          	sd	s4,16(sp)
    800041ec:	01513423          	sd	s5,8(sp)
    800041f0:	01613023          	sd	s6,0(sp)
    800041f4:	04010413          	addi	s0,sp,64
    800041f8:	00a4f4b3          	and	s1,s1,a0
    800041fc:	00f487b3          	add	a5,s1,a5
    80004200:	06f5e463          	bltu	a1,a5,80004268 <freerange+0xa8>
    80004204:	00003a97          	auipc	s5,0x3
    80004208:	d9ca8a93          	addi	s5,s5,-612 # 80006fa0 <end>
    8000420c:	0954e263          	bltu	s1,s5,80004290 <freerange+0xd0>
    80004210:	01100993          	li	s3,17
    80004214:	01b99993          	slli	s3,s3,0x1b
    80004218:	0734fc63          	bgeu	s1,s3,80004290 <freerange+0xd0>
    8000421c:	00058a13          	mv	s4,a1
    80004220:	00002917          	auipc	s2,0x2
    80004224:	a9090913          	addi	s2,s2,-1392 # 80005cb0 <kmem>
    80004228:	00002b37          	lui	s6,0x2
    8000422c:	0140006f          	j	80004240 <freerange+0x80>
    80004230:	000017b7          	lui	a5,0x1
    80004234:	00f484b3          	add	s1,s1,a5
    80004238:	0554ec63          	bltu	s1,s5,80004290 <freerange+0xd0>
    8000423c:	0534fa63          	bgeu	s1,s3,80004290 <freerange+0xd0>
    80004240:	00001637          	lui	a2,0x1
    80004244:	00100593          	li	a1,1
    80004248:	00048513          	mv	a0,s1
    8000424c:	00000097          	auipc	ra,0x0
    80004250:	50c080e7          	jalr	1292(ra) # 80004758 <__memset>
    80004254:	00093703          	ld	a4,0(s2)
    80004258:	016487b3          	add	a5,s1,s6
    8000425c:	00e4b023          	sd	a4,0(s1)
    80004260:	00993023          	sd	s1,0(s2)
    80004264:	fcfa76e3          	bgeu	s4,a5,80004230 <freerange+0x70>
    80004268:	03813083          	ld	ra,56(sp)
    8000426c:	03013403          	ld	s0,48(sp)
    80004270:	02813483          	ld	s1,40(sp)
    80004274:	02013903          	ld	s2,32(sp)
    80004278:	01813983          	ld	s3,24(sp)
    8000427c:	01013a03          	ld	s4,16(sp)
    80004280:	00813a83          	ld	s5,8(sp)
    80004284:	00013b03          	ld	s6,0(sp)
    80004288:	04010113          	addi	sp,sp,64
    8000428c:	00008067          	ret
    80004290:	00001517          	auipc	a0,0x1
    80004294:	fd050513          	addi	a0,a0,-48 # 80005260 <digits+0x18>
    80004298:	fffff097          	auipc	ra,0xfffff
    8000429c:	3d4080e7          	jalr	980(ra) # 8000366c <panic>

00000000800042a0 <kfree>:
    800042a0:	fe010113          	addi	sp,sp,-32
    800042a4:	00813823          	sd	s0,16(sp)
    800042a8:	00113c23          	sd	ra,24(sp)
    800042ac:	00913423          	sd	s1,8(sp)
    800042b0:	02010413          	addi	s0,sp,32
    800042b4:	03451793          	slli	a5,a0,0x34
    800042b8:	04079c63          	bnez	a5,80004310 <kfree+0x70>
    800042bc:	00003797          	auipc	a5,0x3
    800042c0:	ce478793          	addi	a5,a5,-796 # 80006fa0 <end>
    800042c4:	00050493          	mv	s1,a0
    800042c8:	04f56463          	bltu	a0,a5,80004310 <kfree+0x70>
    800042cc:	01100793          	li	a5,17
    800042d0:	01b79793          	slli	a5,a5,0x1b
    800042d4:	02f57e63          	bgeu	a0,a5,80004310 <kfree+0x70>
    800042d8:	00001637          	lui	a2,0x1
    800042dc:	00100593          	li	a1,1
    800042e0:	00000097          	auipc	ra,0x0
    800042e4:	478080e7          	jalr	1144(ra) # 80004758 <__memset>
    800042e8:	00002797          	auipc	a5,0x2
    800042ec:	9c878793          	addi	a5,a5,-1592 # 80005cb0 <kmem>
    800042f0:	0007b703          	ld	a4,0(a5)
    800042f4:	01813083          	ld	ra,24(sp)
    800042f8:	01013403          	ld	s0,16(sp)
    800042fc:	00e4b023          	sd	a4,0(s1)
    80004300:	0097b023          	sd	s1,0(a5)
    80004304:	00813483          	ld	s1,8(sp)
    80004308:	02010113          	addi	sp,sp,32
    8000430c:	00008067          	ret
    80004310:	00001517          	auipc	a0,0x1
    80004314:	f5050513          	addi	a0,a0,-176 # 80005260 <digits+0x18>
    80004318:	fffff097          	auipc	ra,0xfffff
    8000431c:	354080e7          	jalr	852(ra) # 8000366c <panic>

0000000080004320 <kalloc>:
    80004320:	fe010113          	addi	sp,sp,-32
    80004324:	00813823          	sd	s0,16(sp)
    80004328:	00913423          	sd	s1,8(sp)
    8000432c:	00113c23          	sd	ra,24(sp)
    80004330:	02010413          	addi	s0,sp,32
    80004334:	00002797          	auipc	a5,0x2
    80004338:	97c78793          	addi	a5,a5,-1668 # 80005cb0 <kmem>
    8000433c:	0007b483          	ld	s1,0(a5)
    80004340:	02048063          	beqz	s1,80004360 <kalloc+0x40>
    80004344:	0004b703          	ld	a4,0(s1)
    80004348:	00001637          	lui	a2,0x1
    8000434c:	00500593          	li	a1,5
    80004350:	00048513          	mv	a0,s1
    80004354:	00e7b023          	sd	a4,0(a5)
    80004358:	00000097          	auipc	ra,0x0
    8000435c:	400080e7          	jalr	1024(ra) # 80004758 <__memset>
    80004360:	01813083          	ld	ra,24(sp)
    80004364:	01013403          	ld	s0,16(sp)
    80004368:	00048513          	mv	a0,s1
    8000436c:	00813483          	ld	s1,8(sp)
    80004370:	02010113          	addi	sp,sp,32
    80004374:	00008067          	ret

0000000080004378 <initlock>:
    80004378:	ff010113          	addi	sp,sp,-16
    8000437c:	00813423          	sd	s0,8(sp)
    80004380:	01010413          	addi	s0,sp,16
    80004384:	00813403          	ld	s0,8(sp)
    80004388:	00b53423          	sd	a1,8(a0)
    8000438c:	00052023          	sw	zero,0(a0)
    80004390:	00053823          	sd	zero,16(a0)
    80004394:	01010113          	addi	sp,sp,16
    80004398:	00008067          	ret

000000008000439c <acquire>:
    8000439c:	fe010113          	addi	sp,sp,-32
    800043a0:	00813823          	sd	s0,16(sp)
    800043a4:	00913423          	sd	s1,8(sp)
    800043a8:	00113c23          	sd	ra,24(sp)
    800043ac:	01213023          	sd	s2,0(sp)
    800043b0:	02010413          	addi	s0,sp,32
    800043b4:	00050493          	mv	s1,a0
    800043b8:	10002973          	csrr	s2,sstatus
    800043bc:	100027f3          	csrr	a5,sstatus
    800043c0:	ffd7f793          	andi	a5,a5,-3
    800043c4:	10079073          	csrw	sstatus,a5
    800043c8:	fffff097          	auipc	ra,0xfffff
    800043cc:	8ec080e7          	jalr	-1812(ra) # 80002cb4 <mycpu>
    800043d0:	07852783          	lw	a5,120(a0)
    800043d4:	06078e63          	beqz	a5,80004450 <acquire+0xb4>
    800043d8:	fffff097          	auipc	ra,0xfffff
    800043dc:	8dc080e7          	jalr	-1828(ra) # 80002cb4 <mycpu>
    800043e0:	07852783          	lw	a5,120(a0)
    800043e4:	0004a703          	lw	a4,0(s1)
    800043e8:	0017879b          	addiw	a5,a5,1
    800043ec:	06f52c23          	sw	a5,120(a0)
    800043f0:	04071063          	bnez	a4,80004430 <acquire+0x94>
    800043f4:	00100713          	li	a4,1
    800043f8:	00070793          	mv	a5,a4
    800043fc:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80004400:	0007879b          	sext.w	a5,a5
    80004404:	fe079ae3          	bnez	a5,800043f8 <acquire+0x5c>
    80004408:	0ff0000f          	fence
    8000440c:	fffff097          	auipc	ra,0xfffff
    80004410:	8a8080e7          	jalr	-1880(ra) # 80002cb4 <mycpu>
    80004414:	01813083          	ld	ra,24(sp)
    80004418:	01013403          	ld	s0,16(sp)
    8000441c:	00a4b823          	sd	a0,16(s1)
    80004420:	00013903          	ld	s2,0(sp)
    80004424:	00813483          	ld	s1,8(sp)
    80004428:	02010113          	addi	sp,sp,32
    8000442c:	00008067          	ret
    80004430:	0104b903          	ld	s2,16(s1)
    80004434:	fffff097          	auipc	ra,0xfffff
    80004438:	880080e7          	jalr	-1920(ra) # 80002cb4 <mycpu>
    8000443c:	faa91ce3          	bne	s2,a0,800043f4 <acquire+0x58>
    80004440:	00001517          	auipc	a0,0x1
    80004444:	e2850513          	addi	a0,a0,-472 # 80005268 <digits+0x20>
    80004448:	fffff097          	auipc	ra,0xfffff
    8000444c:	224080e7          	jalr	548(ra) # 8000366c <panic>
    80004450:	00195913          	srli	s2,s2,0x1
    80004454:	fffff097          	auipc	ra,0xfffff
    80004458:	860080e7          	jalr	-1952(ra) # 80002cb4 <mycpu>
    8000445c:	00197913          	andi	s2,s2,1
    80004460:	07252e23          	sw	s2,124(a0)
    80004464:	f75ff06f          	j	800043d8 <acquire+0x3c>

0000000080004468 <release>:
    80004468:	fe010113          	addi	sp,sp,-32
    8000446c:	00813823          	sd	s0,16(sp)
    80004470:	00113c23          	sd	ra,24(sp)
    80004474:	00913423          	sd	s1,8(sp)
    80004478:	01213023          	sd	s2,0(sp)
    8000447c:	02010413          	addi	s0,sp,32
    80004480:	00052783          	lw	a5,0(a0)
    80004484:	00079a63          	bnez	a5,80004498 <release+0x30>
    80004488:	00001517          	auipc	a0,0x1
    8000448c:	de850513          	addi	a0,a0,-536 # 80005270 <digits+0x28>
    80004490:	fffff097          	auipc	ra,0xfffff
    80004494:	1dc080e7          	jalr	476(ra) # 8000366c <panic>
    80004498:	01053903          	ld	s2,16(a0)
    8000449c:	00050493          	mv	s1,a0
    800044a0:	fffff097          	auipc	ra,0xfffff
    800044a4:	814080e7          	jalr	-2028(ra) # 80002cb4 <mycpu>
    800044a8:	fea910e3          	bne	s2,a0,80004488 <release+0x20>
    800044ac:	0004b823          	sd	zero,16(s1)
    800044b0:	0ff0000f          	fence
    800044b4:	0f50000f          	fence	iorw,ow
    800044b8:	0804a02f          	amoswap.w	zero,zero,(s1)
    800044bc:	ffffe097          	auipc	ra,0xffffe
    800044c0:	7f8080e7          	jalr	2040(ra) # 80002cb4 <mycpu>
    800044c4:	100027f3          	csrr	a5,sstatus
    800044c8:	0027f793          	andi	a5,a5,2
    800044cc:	04079a63          	bnez	a5,80004520 <release+0xb8>
    800044d0:	07852783          	lw	a5,120(a0)
    800044d4:	02f05e63          	blez	a5,80004510 <release+0xa8>
    800044d8:	fff7871b          	addiw	a4,a5,-1
    800044dc:	06e52c23          	sw	a4,120(a0)
    800044e0:	00071c63          	bnez	a4,800044f8 <release+0x90>
    800044e4:	07c52783          	lw	a5,124(a0)
    800044e8:	00078863          	beqz	a5,800044f8 <release+0x90>
    800044ec:	100027f3          	csrr	a5,sstatus
    800044f0:	0027e793          	ori	a5,a5,2
    800044f4:	10079073          	csrw	sstatus,a5
    800044f8:	01813083          	ld	ra,24(sp)
    800044fc:	01013403          	ld	s0,16(sp)
    80004500:	00813483          	ld	s1,8(sp)
    80004504:	00013903          	ld	s2,0(sp)
    80004508:	02010113          	addi	sp,sp,32
    8000450c:	00008067          	ret
    80004510:	00001517          	auipc	a0,0x1
    80004514:	d8050513          	addi	a0,a0,-640 # 80005290 <digits+0x48>
    80004518:	fffff097          	auipc	ra,0xfffff
    8000451c:	154080e7          	jalr	340(ra) # 8000366c <panic>
    80004520:	00001517          	auipc	a0,0x1
    80004524:	d5850513          	addi	a0,a0,-680 # 80005278 <digits+0x30>
    80004528:	fffff097          	auipc	ra,0xfffff
    8000452c:	144080e7          	jalr	324(ra) # 8000366c <panic>

0000000080004530 <holding>:
    80004530:	00052783          	lw	a5,0(a0)
    80004534:	00079663          	bnez	a5,80004540 <holding+0x10>
    80004538:	00000513          	li	a0,0
    8000453c:	00008067          	ret
    80004540:	fe010113          	addi	sp,sp,-32
    80004544:	00813823          	sd	s0,16(sp)
    80004548:	00913423          	sd	s1,8(sp)
    8000454c:	00113c23          	sd	ra,24(sp)
    80004550:	02010413          	addi	s0,sp,32
    80004554:	01053483          	ld	s1,16(a0)
    80004558:	ffffe097          	auipc	ra,0xffffe
    8000455c:	75c080e7          	jalr	1884(ra) # 80002cb4 <mycpu>
    80004560:	01813083          	ld	ra,24(sp)
    80004564:	01013403          	ld	s0,16(sp)
    80004568:	40a48533          	sub	a0,s1,a0
    8000456c:	00153513          	seqz	a0,a0
    80004570:	00813483          	ld	s1,8(sp)
    80004574:	02010113          	addi	sp,sp,32
    80004578:	00008067          	ret

000000008000457c <push_off>:
    8000457c:	fe010113          	addi	sp,sp,-32
    80004580:	00813823          	sd	s0,16(sp)
    80004584:	00113c23          	sd	ra,24(sp)
    80004588:	00913423          	sd	s1,8(sp)
    8000458c:	02010413          	addi	s0,sp,32
    80004590:	100024f3          	csrr	s1,sstatus
    80004594:	100027f3          	csrr	a5,sstatus
    80004598:	ffd7f793          	andi	a5,a5,-3
    8000459c:	10079073          	csrw	sstatus,a5
    800045a0:	ffffe097          	auipc	ra,0xffffe
    800045a4:	714080e7          	jalr	1812(ra) # 80002cb4 <mycpu>
    800045a8:	07852783          	lw	a5,120(a0)
    800045ac:	02078663          	beqz	a5,800045d8 <push_off+0x5c>
    800045b0:	ffffe097          	auipc	ra,0xffffe
    800045b4:	704080e7          	jalr	1796(ra) # 80002cb4 <mycpu>
    800045b8:	07852783          	lw	a5,120(a0)
    800045bc:	01813083          	ld	ra,24(sp)
    800045c0:	01013403          	ld	s0,16(sp)
    800045c4:	0017879b          	addiw	a5,a5,1
    800045c8:	06f52c23          	sw	a5,120(a0)
    800045cc:	00813483          	ld	s1,8(sp)
    800045d0:	02010113          	addi	sp,sp,32
    800045d4:	00008067          	ret
    800045d8:	0014d493          	srli	s1,s1,0x1
    800045dc:	ffffe097          	auipc	ra,0xffffe
    800045e0:	6d8080e7          	jalr	1752(ra) # 80002cb4 <mycpu>
    800045e4:	0014f493          	andi	s1,s1,1
    800045e8:	06952e23          	sw	s1,124(a0)
    800045ec:	fc5ff06f          	j	800045b0 <push_off+0x34>

00000000800045f0 <pop_off>:
    800045f0:	ff010113          	addi	sp,sp,-16
    800045f4:	00813023          	sd	s0,0(sp)
    800045f8:	00113423          	sd	ra,8(sp)
    800045fc:	01010413          	addi	s0,sp,16
    80004600:	ffffe097          	auipc	ra,0xffffe
    80004604:	6b4080e7          	jalr	1716(ra) # 80002cb4 <mycpu>
    80004608:	100027f3          	csrr	a5,sstatus
    8000460c:	0027f793          	andi	a5,a5,2
    80004610:	04079663          	bnez	a5,8000465c <pop_off+0x6c>
    80004614:	07852783          	lw	a5,120(a0)
    80004618:	02f05a63          	blez	a5,8000464c <pop_off+0x5c>
    8000461c:	fff7871b          	addiw	a4,a5,-1
    80004620:	06e52c23          	sw	a4,120(a0)
    80004624:	00071c63          	bnez	a4,8000463c <pop_off+0x4c>
    80004628:	07c52783          	lw	a5,124(a0)
    8000462c:	00078863          	beqz	a5,8000463c <pop_off+0x4c>
    80004630:	100027f3          	csrr	a5,sstatus
    80004634:	0027e793          	ori	a5,a5,2
    80004638:	10079073          	csrw	sstatus,a5
    8000463c:	00813083          	ld	ra,8(sp)
    80004640:	00013403          	ld	s0,0(sp)
    80004644:	01010113          	addi	sp,sp,16
    80004648:	00008067          	ret
    8000464c:	00001517          	auipc	a0,0x1
    80004650:	c4450513          	addi	a0,a0,-956 # 80005290 <digits+0x48>
    80004654:	fffff097          	auipc	ra,0xfffff
    80004658:	018080e7          	jalr	24(ra) # 8000366c <panic>
    8000465c:	00001517          	auipc	a0,0x1
    80004660:	c1c50513          	addi	a0,a0,-996 # 80005278 <digits+0x30>
    80004664:	fffff097          	auipc	ra,0xfffff
    80004668:	008080e7          	jalr	8(ra) # 8000366c <panic>

000000008000466c <push_on>:
    8000466c:	fe010113          	addi	sp,sp,-32
    80004670:	00813823          	sd	s0,16(sp)
    80004674:	00113c23          	sd	ra,24(sp)
    80004678:	00913423          	sd	s1,8(sp)
    8000467c:	02010413          	addi	s0,sp,32
    80004680:	100024f3          	csrr	s1,sstatus
    80004684:	100027f3          	csrr	a5,sstatus
    80004688:	0027e793          	ori	a5,a5,2
    8000468c:	10079073          	csrw	sstatus,a5
    80004690:	ffffe097          	auipc	ra,0xffffe
    80004694:	624080e7          	jalr	1572(ra) # 80002cb4 <mycpu>
    80004698:	07852783          	lw	a5,120(a0)
    8000469c:	02078663          	beqz	a5,800046c8 <push_on+0x5c>
    800046a0:	ffffe097          	auipc	ra,0xffffe
    800046a4:	614080e7          	jalr	1556(ra) # 80002cb4 <mycpu>
    800046a8:	07852783          	lw	a5,120(a0)
    800046ac:	01813083          	ld	ra,24(sp)
    800046b0:	01013403          	ld	s0,16(sp)
    800046b4:	0017879b          	addiw	a5,a5,1
    800046b8:	06f52c23          	sw	a5,120(a0)
    800046bc:	00813483          	ld	s1,8(sp)
    800046c0:	02010113          	addi	sp,sp,32
    800046c4:	00008067          	ret
    800046c8:	0014d493          	srli	s1,s1,0x1
    800046cc:	ffffe097          	auipc	ra,0xffffe
    800046d0:	5e8080e7          	jalr	1512(ra) # 80002cb4 <mycpu>
    800046d4:	0014f493          	andi	s1,s1,1
    800046d8:	06952e23          	sw	s1,124(a0)
    800046dc:	fc5ff06f          	j	800046a0 <push_on+0x34>

00000000800046e0 <pop_on>:
    800046e0:	ff010113          	addi	sp,sp,-16
    800046e4:	00813023          	sd	s0,0(sp)
    800046e8:	00113423          	sd	ra,8(sp)
    800046ec:	01010413          	addi	s0,sp,16
    800046f0:	ffffe097          	auipc	ra,0xffffe
    800046f4:	5c4080e7          	jalr	1476(ra) # 80002cb4 <mycpu>
    800046f8:	100027f3          	csrr	a5,sstatus
    800046fc:	0027f793          	andi	a5,a5,2
    80004700:	04078463          	beqz	a5,80004748 <pop_on+0x68>
    80004704:	07852783          	lw	a5,120(a0)
    80004708:	02f05863          	blez	a5,80004738 <pop_on+0x58>
    8000470c:	fff7879b          	addiw	a5,a5,-1
    80004710:	06f52c23          	sw	a5,120(a0)
    80004714:	07853783          	ld	a5,120(a0)
    80004718:	00079863          	bnez	a5,80004728 <pop_on+0x48>
    8000471c:	100027f3          	csrr	a5,sstatus
    80004720:	ffd7f793          	andi	a5,a5,-3
    80004724:	10079073          	csrw	sstatus,a5
    80004728:	00813083          	ld	ra,8(sp)
    8000472c:	00013403          	ld	s0,0(sp)
    80004730:	01010113          	addi	sp,sp,16
    80004734:	00008067          	ret
    80004738:	00001517          	auipc	a0,0x1
    8000473c:	b8050513          	addi	a0,a0,-1152 # 800052b8 <digits+0x70>
    80004740:	fffff097          	auipc	ra,0xfffff
    80004744:	f2c080e7          	jalr	-212(ra) # 8000366c <panic>
    80004748:	00001517          	auipc	a0,0x1
    8000474c:	b5050513          	addi	a0,a0,-1200 # 80005298 <digits+0x50>
    80004750:	fffff097          	auipc	ra,0xfffff
    80004754:	f1c080e7          	jalr	-228(ra) # 8000366c <panic>

0000000080004758 <__memset>:
    80004758:	ff010113          	addi	sp,sp,-16
    8000475c:	00813423          	sd	s0,8(sp)
    80004760:	01010413          	addi	s0,sp,16
    80004764:	1a060e63          	beqz	a2,80004920 <__memset+0x1c8>
    80004768:	40a007b3          	neg	a5,a0
    8000476c:	0077f793          	andi	a5,a5,7
    80004770:	00778693          	addi	a3,a5,7
    80004774:	00b00813          	li	a6,11
    80004778:	0ff5f593          	andi	a1,a1,255
    8000477c:	fff6071b          	addiw	a4,a2,-1
    80004780:	1b06e663          	bltu	a3,a6,8000492c <__memset+0x1d4>
    80004784:	1cd76463          	bltu	a4,a3,8000494c <__memset+0x1f4>
    80004788:	1a078e63          	beqz	a5,80004944 <__memset+0x1ec>
    8000478c:	00b50023          	sb	a1,0(a0)
    80004790:	00100713          	li	a4,1
    80004794:	1ae78463          	beq	a5,a4,8000493c <__memset+0x1e4>
    80004798:	00b500a3          	sb	a1,1(a0)
    8000479c:	00200713          	li	a4,2
    800047a0:	1ae78a63          	beq	a5,a4,80004954 <__memset+0x1fc>
    800047a4:	00b50123          	sb	a1,2(a0)
    800047a8:	00300713          	li	a4,3
    800047ac:	18e78463          	beq	a5,a4,80004934 <__memset+0x1dc>
    800047b0:	00b501a3          	sb	a1,3(a0)
    800047b4:	00400713          	li	a4,4
    800047b8:	1ae78263          	beq	a5,a4,8000495c <__memset+0x204>
    800047bc:	00b50223          	sb	a1,4(a0)
    800047c0:	00500713          	li	a4,5
    800047c4:	1ae78063          	beq	a5,a4,80004964 <__memset+0x20c>
    800047c8:	00b502a3          	sb	a1,5(a0)
    800047cc:	00700713          	li	a4,7
    800047d0:	18e79e63          	bne	a5,a4,8000496c <__memset+0x214>
    800047d4:	00b50323          	sb	a1,6(a0)
    800047d8:	00700e93          	li	t4,7
    800047dc:	00859713          	slli	a4,a1,0x8
    800047e0:	00e5e733          	or	a4,a1,a4
    800047e4:	01059e13          	slli	t3,a1,0x10
    800047e8:	01c76e33          	or	t3,a4,t3
    800047ec:	01859313          	slli	t1,a1,0x18
    800047f0:	006e6333          	or	t1,t3,t1
    800047f4:	02059893          	slli	a7,a1,0x20
    800047f8:	40f60e3b          	subw	t3,a2,a5
    800047fc:	011368b3          	or	a7,t1,a7
    80004800:	02859813          	slli	a6,a1,0x28
    80004804:	0108e833          	or	a6,a7,a6
    80004808:	03059693          	slli	a3,a1,0x30
    8000480c:	003e589b          	srliw	a7,t3,0x3
    80004810:	00d866b3          	or	a3,a6,a3
    80004814:	03859713          	slli	a4,a1,0x38
    80004818:	00389813          	slli	a6,a7,0x3
    8000481c:	00f507b3          	add	a5,a0,a5
    80004820:	00e6e733          	or	a4,a3,a4
    80004824:	000e089b          	sext.w	a7,t3
    80004828:	00f806b3          	add	a3,a6,a5
    8000482c:	00e7b023          	sd	a4,0(a5)
    80004830:	00878793          	addi	a5,a5,8
    80004834:	fed79ce3          	bne	a5,a3,8000482c <__memset+0xd4>
    80004838:	ff8e7793          	andi	a5,t3,-8
    8000483c:	0007871b          	sext.w	a4,a5
    80004840:	01d787bb          	addw	a5,a5,t4
    80004844:	0ce88e63          	beq	a7,a4,80004920 <__memset+0x1c8>
    80004848:	00f50733          	add	a4,a0,a5
    8000484c:	00b70023          	sb	a1,0(a4)
    80004850:	0017871b          	addiw	a4,a5,1
    80004854:	0cc77663          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    80004858:	00e50733          	add	a4,a0,a4
    8000485c:	00b70023          	sb	a1,0(a4)
    80004860:	0027871b          	addiw	a4,a5,2
    80004864:	0ac77e63          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    80004868:	00e50733          	add	a4,a0,a4
    8000486c:	00b70023          	sb	a1,0(a4)
    80004870:	0037871b          	addiw	a4,a5,3
    80004874:	0ac77663          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    80004878:	00e50733          	add	a4,a0,a4
    8000487c:	00b70023          	sb	a1,0(a4)
    80004880:	0047871b          	addiw	a4,a5,4
    80004884:	08c77e63          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    80004888:	00e50733          	add	a4,a0,a4
    8000488c:	00b70023          	sb	a1,0(a4)
    80004890:	0057871b          	addiw	a4,a5,5
    80004894:	08c77663          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    80004898:	00e50733          	add	a4,a0,a4
    8000489c:	00b70023          	sb	a1,0(a4)
    800048a0:	0067871b          	addiw	a4,a5,6
    800048a4:	06c77e63          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    800048a8:	00e50733          	add	a4,a0,a4
    800048ac:	00b70023          	sb	a1,0(a4)
    800048b0:	0077871b          	addiw	a4,a5,7
    800048b4:	06c77663          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    800048b8:	00e50733          	add	a4,a0,a4
    800048bc:	00b70023          	sb	a1,0(a4)
    800048c0:	0087871b          	addiw	a4,a5,8
    800048c4:	04c77e63          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    800048c8:	00e50733          	add	a4,a0,a4
    800048cc:	00b70023          	sb	a1,0(a4)
    800048d0:	0097871b          	addiw	a4,a5,9
    800048d4:	04c77663          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    800048d8:	00e50733          	add	a4,a0,a4
    800048dc:	00b70023          	sb	a1,0(a4)
    800048e0:	00a7871b          	addiw	a4,a5,10
    800048e4:	02c77e63          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    800048e8:	00e50733          	add	a4,a0,a4
    800048ec:	00b70023          	sb	a1,0(a4)
    800048f0:	00b7871b          	addiw	a4,a5,11
    800048f4:	02c77663          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    800048f8:	00e50733          	add	a4,a0,a4
    800048fc:	00b70023          	sb	a1,0(a4)
    80004900:	00c7871b          	addiw	a4,a5,12
    80004904:	00c77e63          	bgeu	a4,a2,80004920 <__memset+0x1c8>
    80004908:	00e50733          	add	a4,a0,a4
    8000490c:	00b70023          	sb	a1,0(a4)
    80004910:	00d7879b          	addiw	a5,a5,13
    80004914:	00c7f663          	bgeu	a5,a2,80004920 <__memset+0x1c8>
    80004918:	00f507b3          	add	a5,a0,a5
    8000491c:	00b78023          	sb	a1,0(a5)
    80004920:	00813403          	ld	s0,8(sp)
    80004924:	01010113          	addi	sp,sp,16
    80004928:	00008067          	ret
    8000492c:	00b00693          	li	a3,11
    80004930:	e55ff06f          	j	80004784 <__memset+0x2c>
    80004934:	00300e93          	li	t4,3
    80004938:	ea5ff06f          	j	800047dc <__memset+0x84>
    8000493c:	00100e93          	li	t4,1
    80004940:	e9dff06f          	j	800047dc <__memset+0x84>
    80004944:	00000e93          	li	t4,0
    80004948:	e95ff06f          	j	800047dc <__memset+0x84>
    8000494c:	00000793          	li	a5,0
    80004950:	ef9ff06f          	j	80004848 <__memset+0xf0>
    80004954:	00200e93          	li	t4,2
    80004958:	e85ff06f          	j	800047dc <__memset+0x84>
    8000495c:	00400e93          	li	t4,4
    80004960:	e7dff06f          	j	800047dc <__memset+0x84>
    80004964:	00500e93          	li	t4,5
    80004968:	e75ff06f          	j	800047dc <__memset+0x84>
    8000496c:	00600e93          	li	t4,6
    80004970:	e6dff06f          	j	800047dc <__memset+0x84>

0000000080004974 <__memmove>:
    80004974:	ff010113          	addi	sp,sp,-16
    80004978:	00813423          	sd	s0,8(sp)
    8000497c:	01010413          	addi	s0,sp,16
    80004980:	0e060863          	beqz	a2,80004a70 <__memmove+0xfc>
    80004984:	fff6069b          	addiw	a3,a2,-1
    80004988:	0006881b          	sext.w	a6,a3
    8000498c:	0ea5e863          	bltu	a1,a0,80004a7c <__memmove+0x108>
    80004990:	00758713          	addi	a4,a1,7
    80004994:	00a5e7b3          	or	a5,a1,a0
    80004998:	40a70733          	sub	a4,a4,a0
    8000499c:	0077f793          	andi	a5,a5,7
    800049a0:	00f73713          	sltiu	a4,a4,15
    800049a4:	00174713          	xori	a4,a4,1
    800049a8:	0017b793          	seqz	a5,a5
    800049ac:	00e7f7b3          	and	a5,a5,a4
    800049b0:	10078863          	beqz	a5,80004ac0 <__memmove+0x14c>
    800049b4:	00900793          	li	a5,9
    800049b8:	1107f463          	bgeu	a5,a6,80004ac0 <__memmove+0x14c>
    800049bc:	0036581b          	srliw	a6,a2,0x3
    800049c0:	fff8081b          	addiw	a6,a6,-1
    800049c4:	02081813          	slli	a6,a6,0x20
    800049c8:	01d85893          	srli	a7,a6,0x1d
    800049cc:	00858813          	addi	a6,a1,8
    800049d0:	00058793          	mv	a5,a1
    800049d4:	00050713          	mv	a4,a0
    800049d8:	01088833          	add	a6,a7,a6
    800049dc:	0007b883          	ld	a7,0(a5)
    800049e0:	00878793          	addi	a5,a5,8
    800049e4:	00870713          	addi	a4,a4,8
    800049e8:	ff173c23          	sd	a7,-8(a4)
    800049ec:	ff0798e3          	bne	a5,a6,800049dc <__memmove+0x68>
    800049f0:	ff867713          	andi	a4,a2,-8
    800049f4:	02071793          	slli	a5,a4,0x20
    800049f8:	0207d793          	srli	a5,a5,0x20
    800049fc:	00f585b3          	add	a1,a1,a5
    80004a00:	40e686bb          	subw	a3,a3,a4
    80004a04:	00f507b3          	add	a5,a0,a5
    80004a08:	06e60463          	beq	a2,a4,80004a70 <__memmove+0xfc>
    80004a0c:	0005c703          	lbu	a4,0(a1)
    80004a10:	00e78023          	sb	a4,0(a5)
    80004a14:	04068e63          	beqz	a3,80004a70 <__memmove+0xfc>
    80004a18:	0015c603          	lbu	a2,1(a1)
    80004a1c:	00100713          	li	a4,1
    80004a20:	00c780a3          	sb	a2,1(a5)
    80004a24:	04e68663          	beq	a3,a4,80004a70 <__memmove+0xfc>
    80004a28:	0025c603          	lbu	a2,2(a1)
    80004a2c:	00200713          	li	a4,2
    80004a30:	00c78123          	sb	a2,2(a5)
    80004a34:	02e68e63          	beq	a3,a4,80004a70 <__memmove+0xfc>
    80004a38:	0035c603          	lbu	a2,3(a1)
    80004a3c:	00300713          	li	a4,3
    80004a40:	00c781a3          	sb	a2,3(a5)
    80004a44:	02e68663          	beq	a3,a4,80004a70 <__memmove+0xfc>
    80004a48:	0045c603          	lbu	a2,4(a1)
    80004a4c:	00400713          	li	a4,4
    80004a50:	00c78223          	sb	a2,4(a5)
    80004a54:	00e68e63          	beq	a3,a4,80004a70 <__memmove+0xfc>
    80004a58:	0055c603          	lbu	a2,5(a1)
    80004a5c:	00500713          	li	a4,5
    80004a60:	00c782a3          	sb	a2,5(a5)
    80004a64:	00e68663          	beq	a3,a4,80004a70 <__memmove+0xfc>
    80004a68:	0065c703          	lbu	a4,6(a1)
    80004a6c:	00e78323          	sb	a4,6(a5)
    80004a70:	00813403          	ld	s0,8(sp)
    80004a74:	01010113          	addi	sp,sp,16
    80004a78:	00008067          	ret
    80004a7c:	02061713          	slli	a4,a2,0x20
    80004a80:	02075713          	srli	a4,a4,0x20
    80004a84:	00e587b3          	add	a5,a1,a4
    80004a88:	f0f574e3          	bgeu	a0,a5,80004990 <__memmove+0x1c>
    80004a8c:	02069613          	slli	a2,a3,0x20
    80004a90:	02065613          	srli	a2,a2,0x20
    80004a94:	fff64613          	not	a2,a2
    80004a98:	00e50733          	add	a4,a0,a4
    80004a9c:	00c78633          	add	a2,a5,a2
    80004aa0:	fff7c683          	lbu	a3,-1(a5)
    80004aa4:	fff78793          	addi	a5,a5,-1
    80004aa8:	fff70713          	addi	a4,a4,-1
    80004aac:	00d70023          	sb	a3,0(a4)
    80004ab0:	fec798e3          	bne	a5,a2,80004aa0 <__memmove+0x12c>
    80004ab4:	00813403          	ld	s0,8(sp)
    80004ab8:	01010113          	addi	sp,sp,16
    80004abc:	00008067          	ret
    80004ac0:	02069713          	slli	a4,a3,0x20
    80004ac4:	02075713          	srli	a4,a4,0x20
    80004ac8:	00170713          	addi	a4,a4,1
    80004acc:	00e50733          	add	a4,a0,a4
    80004ad0:	00050793          	mv	a5,a0
    80004ad4:	0005c683          	lbu	a3,0(a1)
    80004ad8:	00178793          	addi	a5,a5,1
    80004adc:	00158593          	addi	a1,a1,1
    80004ae0:	fed78fa3          	sb	a3,-1(a5)
    80004ae4:	fee798e3          	bne	a5,a4,80004ad4 <__memmove+0x160>
    80004ae8:	f89ff06f          	j	80004a70 <__memmove+0xfc>

0000000080004aec <__putc>:
    80004aec:	fe010113          	addi	sp,sp,-32
    80004af0:	00813823          	sd	s0,16(sp)
    80004af4:	00113c23          	sd	ra,24(sp)
    80004af8:	02010413          	addi	s0,sp,32
    80004afc:	00050793          	mv	a5,a0
    80004b00:	fef40593          	addi	a1,s0,-17
    80004b04:	00100613          	li	a2,1
    80004b08:	00000513          	li	a0,0
    80004b0c:	fef407a3          	sb	a5,-17(s0)
    80004b10:	fffff097          	auipc	ra,0xfffff
    80004b14:	b3c080e7          	jalr	-1220(ra) # 8000364c <console_write>
    80004b18:	01813083          	ld	ra,24(sp)
    80004b1c:	01013403          	ld	s0,16(sp)
    80004b20:	02010113          	addi	sp,sp,32
    80004b24:	00008067          	ret

0000000080004b28 <__getc>:
    80004b28:	fe010113          	addi	sp,sp,-32
    80004b2c:	00813823          	sd	s0,16(sp)
    80004b30:	00113c23          	sd	ra,24(sp)
    80004b34:	02010413          	addi	s0,sp,32
    80004b38:	fe840593          	addi	a1,s0,-24
    80004b3c:	00100613          	li	a2,1
    80004b40:	00000513          	li	a0,0
    80004b44:	fffff097          	auipc	ra,0xfffff
    80004b48:	ae8080e7          	jalr	-1304(ra) # 8000362c <console_read>
    80004b4c:	fe844503          	lbu	a0,-24(s0)
    80004b50:	01813083          	ld	ra,24(sp)
    80004b54:	01013403          	ld	s0,16(sp)
    80004b58:	02010113          	addi	sp,sp,32
    80004b5c:	00008067          	ret

0000000080004b60 <console_handler>:
    80004b60:	fe010113          	addi	sp,sp,-32
    80004b64:	00813823          	sd	s0,16(sp)
    80004b68:	00113c23          	sd	ra,24(sp)
    80004b6c:	00913423          	sd	s1,8(sp)
    80004b70:	02010413          	addi	s0,sp,32
    80004b74:	14202773          	csrr	a4,scause
    80004b78:	100027f3          	csrr	a5,sstatus
    80004b7c:	0027f793          	andi	a5,a5,2
    80004b80:	06079e63          	bnez	a5,80004bfc <console_handler+0x9c>
    80004b84:	00074c63          	bltz	a4,80004b9c <console_handler+0x3c>
    80004b88:	01813083          	ld	ra,24(sp)
    80004b8c:	01013403          	ld	s0,16(sp)
    80004b90:	00813483          	ld	s1,8(sp)
    80004b94:	02010113          	addi	sp,sp,32
    80004b98:	00008067          	ret
    80004b9c:	0ff77713          	andi	a4,a4,255
    80004ba0:	00900793          	li	a5,9
    80004ba4:	fef712e3          	bne	a4,a5,80004b88 <console_handler+0x28>
    80004ba8:	ffffe097          	auipc	ra,0xffffe
    80004bac:	6dc080e7          	jalr	1756(ra) # 80003284 <plic_claim>
    80004bb0:	00a00793          	li	a5,10
    80004bb4:	00050493          	mv	s1,a0
    80004bb8:	02f50c63          	beq	a0,a5,80004bf0 <console_handler+0x90>
    80004bbc:	fc0506e3          	beqz	a0,80004b88 <console_handler+0x28>
    80004bc0:	00050593          	mv	a1,a0
    80004bc4:	00000517          	auipc	a0,0x0
    80004bc8:	5fc50513          	addi	a0,a0,1532 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80004bcc:	fffff097          	auipc	ra,0xfffff
    80004bd0:	afc080e7          	jalr	-1284(ra) # 800036c8 <__printf>
    80004bd4:	01013403          	ld	s0,16(sp)
    80004bd8:	01813083          	ld	ra,24(sp)
    80004bdc:	00048513          	mv	a0,s1
    80004be0:	00813483          	ld	s1,8(sp)
    80004be4:	02010113          	addi	sp,sp,32
    80004be8:	ffffe317          	auipc	t1,0xffffe
    80004bec:	6d430067          	jr	1748(t1) # 800032bc <plic_complete>
    80004bf0:	fffff097          	auipc	ra,0xfffff
    80004bf4:	3e0080e7          	jalr	992(ra) # 80003fd0 <uartintr>
    80004bf8:	fddff06f          	j	80004bd4 <console_handler+0x74>
    80004bfc:	00000517          	auipc	a0,0x0
    80004c00:	6c450513          	addi	a0,a0,1732 # 800052c0 <digits+0x78>
    80004c04:	fffff097          	auipc	ra,0xfffff
    80004c08:	a68080e7          	jalr	-1432(ra) # 8000366c <panic>
	...
